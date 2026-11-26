// Filename: osd_lib.c
// Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
//                                                                          
// Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
//                                                                          
// This file is distributed under the terms of the License Agreement made   
// between Ross Video Limited and you, as licensee, (the "License"). Use of 
// this file by you constitutes your agreement to be bound by the License.  
// If you do not intend to be bound by the License, then you must immediately
// cease to use this file and delete all copies of it from your system and/or
// equipment. In the event of any conflict or inconsistency between the      
// License and the statements made herein, the provisions of the License shall
// govern.                                                                  
//                                                                          
// This file is owned and controlled by and the property of Ross Video Ltd. 
// and may be reproduced by you solely for design, simulation, implementation
// and creation of design files limited to openGear devices or technologies. 
// Any unauthorized use, including use with non-openGear devices or          
// technologies is expressly prohibited and immediately terminates your     
// license. You are prohibited from reverse engineering this file and from  
// modifying it in any way without the express prior written consent of     
// Ross Video Ltd, which may be withheld for any reason. Any reproduction by
// you of this file must acknowledge in writing that it is the property of  
// Ross Video Ltd and used under license.                                   
//                                                                          
// This file is provided without any express or implied warranties, including,
// but not limited to, the implied warranties of merchantability and fitness
// for a particular purpose. It is not intended for use in life support     
// appliances, devices, or systems. Use in such applications is expressly   
// prohibited.                                                              
//                                                                          
// Ross Video Inc. makes no guarantee or representations regarding the use  
// of, or the results of the use of, the software and documentation in terms 
// of correctness, accuracy, reliability, currency, or otherwise; and you   
// rely on the software, documentation and results solely at your own risk. 
//                                                                          
// "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
//                                                                          
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:59 $                            
//                                                                          
// Description:
//      This file contains the necessary functions to control all aspects of
//      the control of the head up display or on-screen display interface


#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "common/types.h"
#include "common/adclib.h"
#include "common/clock.h"
#include "common/product.h"
#include "common/timers.h"
#include "params/param.h"
#include "params/paramdef.h"
#include "framework/parman.h"

#include "platform/fpga_lib.h"
#include "platform/osd_lib.h"

/*** TYPES DEFINITIONS        ***/
typedef union
{
    uint16  array[4];
    struct
    {
        uint16  start0;          // start line of osd vertical  for field 0
        uint16  stop0;           // stop of vertical for field 0
        uint16  start1;          // start of vertical for field 1
        uint16  stop1;           // stop line of osd vertical for field 1
    } values;
} s_osdvert;

typedef enum
{
    drawitem,       drawstart = drawitem,
    drawmenu,
    drawstatus,
    drawhelp,
    drawtitle,
    drawborder,
    drawmax,        drawstop  = drawmax,
} drawState;

typedef enum
{
    focusmenu,
    focusitem,
    focusvalue,
    focusexit,
    focusmax
} osdFocus;

typedef enum               // horizontal width size of font
{
    hfeighth,              // one-eighth
    hfquarter,             // one-quarter
    hfhalf,                // one-half standard
    hfstd,                 // standard 10 pixels wide
    hfx2,                  // 2 times standard
    hfx4,                  // 4 times
    hfx8,                  // 8 times
    hfx16,
    hfontmax
} hfont;

typedef enum               // vertical height size of font
{
    vfeighth,              // one-eighth
    vfquarter,             // one-quarter
    vfhalf,                // one-half standard
    vfstd,                 // standard 10 pixels high
    vfx2,                  // 2 times standard
    vfx4,                  // 4 times
    vfx8,                  // 8 times
    vfx16,
    vfontmax
} vfont;

typedef struct
{
    ParamMenu   *submenu;       // ptr to initialize list of all submenus
    NamedOid    *statOids;      // list of status menu items
    uint8       menuCount;      // number of submenus in list
    uint8       statCount;      // number of status oids
    uint8       menu;           // currently selected submenu in display focus
    uint8       item;           // current item selected
    uint8       topmenu;        // menu number of line display as top menu
    uint8       topitem;        // item number of line displayed in as top item
    osdFocus    focus;          // menu, item, or value currently hilighted
} osdMenu;

/*** CONSTANT DEFINITIONS           ***/

#define OSDVISIBLE_TIMEOUT      (2000)          // display turns off after enter button held 2 seconds
#define OSDKEYPRESS_TIMEOUT     (200)           // slow down repeat rate on key press to five per second
#define DISPLAY_SIZE            0x80            // size of each window in fpga display ram
#define DISPLAY_LINES           (17)            // total number of display lines visible
#define MENU0_COLMAX            50              // max number of columns for this menu
#define MENU0_ROWMAX            11              // maximum number of rows in this edit menu
//#define OSD_ROWMAX              14               // lines on the display
#define COLOURREGMAX            4               // chroma and luma values necessary for fpga to display a colour
#define COLOUR_LIST             4               //
#define NTSC_WIDTH              (720)           // NTSC (525) is 720 pixels display width
#define NTSC_HEIGHT             (525)           // NTSC is 525 lines high

#define ITEMNAME_XOFFSET        (2)             // line location of osd item name list
#define ITEMNAME_YOFFSET        (14)            // column offset of item name
#define ITEMNAME_LENGTH         (20)            // col length of osd item name
#define ITEMVALUE_XOFFSET       (2)             // line location of osd item value list
#define ITEMVALUE_YOFFSET       (35)            // column offset of value name
#define ITEMVALUE_LENGTH        (14)            // col length of osd item value

#define HELP_XOFFSET            (11)
#define HELP_YOFFSET            (14)
#define HELP_LENGTH             (26)
#define MENUNAME_XOFFSET        (2)             // line location of osd sub menu list
#define MENUNAME_YOFFSET        (1)             // column offset of submenu names
#define MENUNAME_LENGTH         (10)            // col length of sub menu names
#define TITLENAME_OFFSET        (0)             // line location of osd menu title bar
#define PRODNAME_OFFSET         (1)             // column offset of product name in title bar
#define PRODNAME_LENGTH         (10)            // col length of product name
#define LOGICALNAME_OFFSET      (12)            // column offset of logical product name in title bar
#define LOGICALNAME_LENGTH      (29)            // col length of logical product name
#define SLOTNAME_OFFSET         (42)            // column offset of slot title
#define SLOTNAME_LENGTH         (4)             // col length of slot name
#define SLOTVALUE_OFFSET        (47)            // column offset of slot value in title bar
#define SLOTVALUE_LENGTH        (2)             // col length of slot value in title bar
#define TITLELINE_OFFSET        (1)             // line location of underline of osd menu title bar
#define STATUSLINE_OFFSET       (13)            // line location of seperator before status section of osd menu
#define SEPARATOR_OFFSET        (12)            // place separator on display screen
#define FLAG_OFFSET     (MENU0_COLMAX - 2)      // place to write lock/save flags

#define STATUS_WINDOW_TOP        14             // top line of status window
#define STATUS_WINDOW_LEFT        1             // leftmost column of status window
#define STATUS_WINDOW_LINES       2             // how many lines in status window
#define STATUS_WINDOW_COLUMNS     2             // how many columns in status window
#define STATUS_COUNT_MAX     (STATUS_WINDOW_LINES * STATUS_WINDOW_COLUMNS) // max to show

#define STATUS_LINE_LENGTH       24             // total length of status param name/value
#define STATUS_NAME_OFFSET        0             // position of param name in status field
#define STATUS_NAME_LENGTH        8             // length of param name in status field
#define STATUS_VALUE_OFFSET       9             // position of param value in status field
#define STATUS_VALUE_LENGTH      12             // length of param value in status field

const uint8 helpmenu[focusmax][2][HELP_LENGTH+1] =
{
    { "UP/DOWN - scroll menu     ", "FORWARD - select menu     " },
    { "UP/DOWN - scroll item     ", "IN - select item          " },
    { "UP/DOWN - change setting  ", "BACK - return to item view" },
    { "UP/DOWN - scroll menu     ", "FORWARD - turn off menu   " },
};

// vertical layout of the OSD
#define VSTART_525        100  // top line of display in 525
#define VSTART_625        115  // top line of display in 625
#define OSD_HEIGHT        134  // height of display

#define VSTOP_525        (VSTART_525 + OSD_HEIGHT)
#define VSTOP_625        (VSTART_625 + OSD_HEIGHT)

#define VOFF_525          263  // field offset for 525
#define VOFF_625          313  // field offset for 625

const uint16 osdvstart[vidmax] =
{
   VSTART_525,
   VSTART_625
};

const uint16 osdvoff[vidmax] =
{
   VOFF_525,
   VOFF_625
};

OsdState fpgaosdsminit =
{
     VSTART_525,                  // vstart0
     VSTOP_525,                   // vstop0
     VSTART_525 + VOFF_525,       // vstart1
     VSTOP_525 + VOFF_525,        // vstop1
     0x0200,                      // v frac
     0x0014,                      // v size
     0x0000,                      // v storage
     0x0000,                      // char_start
     0x0040,                      // char size
     0x0000,                      // char storage
     0x0000,                      // hfrac
     0x0010,                      // hsize
     0x006e,                      // h start
     0x0262,                      // h stop
};

OsdColor foregroundColor[osddisplaymax] =
{
    { 0x0200, 0x0280, 0x0200, 0x0280 },  // display col 0 - cb,luma1,cr,luma2
    { 0x00b0, 0x03a0, 0x0236, 0x03a0 },  // hilight col 1
    { 0x0350, 0x008b, 0x01ca, 0x008b },  // inverse col 2
    { 0x0040, 0x0108, 0x03a0, 0x0108 },  // border  col 3
};

OsdColor backgroundColor[osddisplaymax] =
{
    { 0x0200, 0x0040, 0x0200, 0x0040 },  // display col 0 - cb,luma1,cr,luma2
    { 0x0200, 0x0040, 0x0200, 0x0040 },  // hilight col 1
    { 0x0200, 0x0380, 0x0200, 0x0380 },  // inverse col 2
    { 0x0200, 0x0040, 0x0200, 0x0040 },  // border  col 3
};

const uint16 fontheightinit[ vfontmax ] =
{   0x0080, 0x0040, 0x0020, 0x0010, 0x0008, 0x0004, 0x0002, 0x0001 };

const uint16 fontwidthinit[ hfontmax ] =
{   0x0080, 0x0040, 0x0020, 0x0010, 0x0008, 0x0004, 0x0002, 0x0001 };



/*** FUNCTION PROTOTYPES      ***/
void        processOSDUp( void );
void        processOSDDown( void );
void        processOSDRight( void );
void        processOSDLeft( void );
void        processOSDEnter( void );
void        writeOSDString ( uint8 x, uint8 y, uint8 attr, uint8 len, uint8 *string );
void        cwriteOSDString ( uint8 x, uint8 y, uint8 attr, uint8 len, const uint8 *string );
void        fillOSD ( uint8 x, uint8 y, uint8 attr, uint8 len, uint8 fillchar );
void        setOSDWindowSize ( uint8 width, uint8 height );
void        setOSDFontSize ( hfont width, vfont height );
void        setOSDColour ( osddisplay_id displayid, uint8 colourid );
void        drawOSDMenuItem ( uint8 line, uint16 oid, boolean selected );
void        drawOSDMenuName ( uint8 line, uint8 ixmenu, boolean selected );
void        drawOSDTitleBar ( void );
void        drawOSDMenuList( void );
void        drawOSDItemList( void );
void        drawOSDStatus( void );
void        drawOSDHelp( void );
void        drawOSDBorders( void );
void        drawOSDFlags(void);
void        drawOSDMenu ( void );
void        flagOSDTimeout( void );

/*** VARIABLE DECLARATIONS    ***/
uint16      ballistics;               // accelerate processing effects of a push on a button

osdMenu     osdmenu;                  // location of submenus and selected data
uint8       osdid;
OneShot     osdentermsg;
uint8       osdtimeout;
uint8       drawstate = 0;

boolean     osdNeedsUpdate = FALSE;    // has something changed since last draw
boolean     statusNeedsUpdate = FALSE; // has something changed since last draw

/*****************************************************************************
 * NAME:       InitOSDMenu
 *
 * SYNOPSYS:
 *    void InitOSD ( void )
 *
 * DESCRIPTION:
 *    This function will remember menu specific details for on screen display
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Mar 15, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void InitOSDMenu(ParamMenu *menus,   uint8 osdsize,
                 NamedOid *statOids, uint8 statCount)
{
    osdmenu.submenu   = menus;
    osdmenu.menuCount = osdsize;
    osdmenu.statOids  = statOids;

    if (statCount <= STATUS_COUNT_MAX)
        osdmenu.statCount = statCount;
    else
        osdmenu.statCount = STATUS_COUNT_MAX;
}

/*****************************************************************************
 * NAME:       InitOSDMonitor
 *
 * SYNOPSYS:
 *    void InitOSD (boolean visible)
 *
 * DESCRIPTION:
 *    This function will initialize overhead screen display thru fpga
 *
 * PARAMETERS:
 *    boolean visible - whether display should be set visible after init
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Mar 15, 2005, Scot Browne, function created.
 *      (NOT INSPECTED)
 *    Glenn Greig (11 Dec 2007)
 *        Added startup visibility argument.
 ****************************************************************************/
void initOSDMonitor (boolean visible)
{
    uint8 itemp;

    resetOsd();   // configure FPGA to start on screen display state machine

    initOsdStateMachine(&fpgaosdsminit);

    setOSDFontSize( hfstd, vfhalf );  // character font size selection

    setOSDColour( osddisplay, 0 );    // standard display font colour
    setOSDColour( osdhilite, 1 );     // hilighted display font colour
    setOSDColour( osdinverse, 2 );    // inverse video display font colour
    setOSDColour( osdborder, 3 );     // alarm display font colour

    // blank the dummy line at the top
    fillFpgaDisplay( 31, 0, osddisplay, MENU0_COLMAX, ' ' );

    // blank all display lines
    for ( itemp = 0; itemp < DISPLAY_LINES; itemp++ )
        fillOSD( itemp, 0, osddisplay, MENU0_COLMAX,  ' ');

    drawOSDMenu();
    setOSDVisible(visible);
    if (getBoardIssue() >= 5)
       setDRAMSize();

} // InitOSDMonitor

/*****************************************************************************
 * NAME:       runOSDMonitorFormat
 *
 * SYNOPSYS:
 *    void runOSDMonitorFormat ( videoList vid )
 *
 * DESCRIPTION:
 *    This function will set vertical start/stop for field 0 and 1 of monitor for
 *    OSD viewing according to format
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Mar 15, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void runOsdMonitorFormat ( videoList vid )
{
    setOsdDisplayHeight(osdvstart[vid], OSD_HEIGHT, osdvoff[vid]);
}

/*****************************************************************************
 * NAME:       InitOSDTask
 *
 * SYNOPSYS:
 *    void initOsdTask ( uint8 taskid )
 *
 * DESCRIPTION:
 *    This function will initialize set up configure osd screen format and set up task
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Oct 14, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void initOsdTask ( uint8 taskid )
{
    osdid = taskid;
} // initOSDMenu

/*****************************************************************************
 * NAME:   osdTask
 *
 * SYNOPSYS:
 *    void osdTask ( void )
 *
 * DESCRIPTION:
 *    This task repaints on screen display one part at a time in state machine
 *    since it takes about 31 ms to do it at one time otherwise
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Oct 14, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void osdTask ( void )
{
//clock_t time;
//getSystemTime( &time);
    switch( drawstate )
    {
        case drawtitle:
            drawOSDTitleBar( );
            drawstate++;
            osSignal( osdid );                          // rekick task to finish
            break;
        case drawhelp:
            drawOSDHelp( );
            drawstate++;
            osSignal( osdid );                          // rekick task to finish
            break;
        case drawborder:
            drawOSDBorders();
            drawstate++;
            osSignal( osdid );                          // rekick task to finish
            break;
        case drawmenu:
            drawOSDMenuList( );                         // paint the display menu
            drawstate++;
            osSignal( osdid );                          // rekick task to finish
            break;
        case drawitem:
            drawOSDItemList( );
            drawstate++;
            osSignal( osdid );                          // rekick task to finish
            break;
        case drawstatus:
            drawOSDStatus( );
            drawstate++;
            osSignal( osdid );                          // rekick task to finish
            break;
        case drawstop:
            drawstate = drawstart;
            break;
        default:
            drawstate = drawstart;
            osSignal( osdid );                          // rekick task to finish
            break;
    }
//getElapsedTime(&time, &time);
//cprintf("%x=%ld %ld\n",drawstate,time.seconds, time.micros);
}

/*****************************************************************************
 * NAME:       flagOSDTimeout
 *
 * SYNOPSYS:
 *    void flagOSDTimeout (void)
 *
 * DESCRIPTION:
 *    This function asserts timeout flag so osd processing can continue
 *    Called by oneShotTimer upon recognizing timeout
 *
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Sep 2, 2005, Scot Browne, function.
 *    (NOT INSPECTED)
 ****************************************************************************/
void flagOSDTimeout( void )
{
    osdtimeout = TRUE;
} // flagOSDTimeout

/*****************************************************************************
 * NAME:  getButtonChange
 *
 * SYNOPSYS:
 *    uint16 getButtonChange(uint16 count)
 *
 * DESCRIPTION:
 *    This function implements the buttons ballistics.  It returns
 *    the change value (delta) based on how long the button has been held
 *    (i.e. number of consecutive readings on the same value)
 *
 * PARAMETERS:
 *    count - number of consecutive buttons readings with the same value
 *
 * OUTPUTS:
 *    the corresponding delta
 *
 * REVISION HISTORY:
 *    Glenn Greig (12 Apr 2006)
 *       Created.
 ****************************************************************************/
uint16 getButtonChange(uint16 count)
{
    if (count < 20)
        return (1 + (count - 1) / 2);
    else
        return 10 + 2 * (count - 20);
}

/*****************************************************************************
 * NAME:       processOSDUp
 *
 * SYNOPSYS:
 *    void processOSDUp (void)
 *
 * DESCRIPTION:
 *    This function will
 *
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    may 29, 2005, Scot Browne, function.
 *    (NOT INSPECTED)
 ****************************************************************************/
void processOSDUp( void )
{
    int change;                       // value of parameter to change
    ObjectID oid;
    Param *param;

    switch( osdmenu.focus )             // 3 state machine choice based on hilighted focus
    {
        case focusmenu:                 // top level already
            osdmenu.item  = 0;
            osdmenu.topitem  = 0;
            if ( osdmenu.menu > 0 )     // not at the end of menu list
                osdmenu.menu--;         // next menu is focus

            if ( osdmenu.menu < osdmenu.topmenu )
                osdmenu.topmenu--;
            break;

        case focusitem:                 // item level
            if ( osdmenu.item > 0 )    // not oat the end of item list
                osdmenu.item--;         // next item is in focus

            if ( osdmenu.item < osdmenu.topitem )
                osdmenu.topitem--;
            break;

        case focusvalue:                // change the value
            oid = osdmenu.submenu[osdmenu.menu].items[osdmenu.item];
            change = getButtonChange(ballistics);
            setParamValueRel(oid, change, PARAMSRC_LOCAL);
            break;
    } // switch

} // processOSDUp

/*****************************************************************************
 * NAME:       processOSDDown
 *
 * SYNOPSYS:
 *    void processOSDDown (void)
 *
 * DESCRIPTION:
 *    This function will
 *
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    may 29, 2005, Scot Browne, function.
 *    (NOT INSPECTED)
 ****************************************************************************/
void processOSDDown( void )
{
    int change;
    ObjectID oid;
    Param *param;

    switch( osdmenu.focus )             // 3 state machine choice based on hilighted focus
    {
        case focusmenu:                 // top level already
            osdmenu.item  = 0;
            osdmenu.topitem  = 0;
            if ( osdmenu.menu < osdmenu.menuCount )  // not at the end of menu list
                osdmenu.menu++;         // next menu is focus (max = EXIT)

            if ( osdmenu.menu >= ( osdmenu.topmenu+MENU0_ROWMAX) )
                osdmenu.topmenu++;
            break;

        case focusitem:                 // item level
            if ( osdmenu.item < (osdmenu.submenu[osdmenu.menu].numItems-1) )    // not at the end of item list
                osdmenu.item++;         // next item is in focus

            if ( osdmenu.item >= ( osdmenu.topitem+MENU0_ROWMAX-2) )
                osdmenu.topitem++;
            break;

        case focusvalue:                // change the value
            oid = osdmenu.submenu[osdmenu.menu].items[osdmenu.item];
            change = getButtonChange(ballistics);
            setParamValueRel(oid, -change, PARAMSRC_LOCAL);
            break;
    } // switch

} // processOSDDown

/*****************************************************************************
 * NAME:       processOSDRight
 *
 * SYNOPSYS:
 *    void processOSDRight (void)
 *
 * DESCRIPTION:
 *    This function will change display when a right button click occurs
 *    It has two purposes 1) move to a submenu (if display is at root level)
 *                        2) edit existing value otherwise
 *    Editing existing values is comprised of displaying new values according
 *    to the parameters listed. This may use ballistics to move rapidly through
 *    the values under circumstances where a large multitude of choices is available
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    may 29, 2005, Scot Browne, function.
 *    (NOT INSPECTED)
 ****************************************************************************/
void processOSDRight( void )
{
    switch( osdmenu.focus )             // 3 state machine choice based on hilighted focus
    {
        case focusmenu:                 // top level already
            if ( osdmenu.menu == osdmenu.menuCount )     // focus is exit and is selected
            {
                    setOSDVisible( FALSE );
                    return;
            }

            osdmenu.focus = focusitem;
            break;

        case focusitem:                 // item level
            break;

        case focusvalue:                // do nothing
            break;
    } // switch

} // processOSDRight

/*****************************************************************************
 * NAME:       processOSDLeft
 *
 * SYNOPSYS:
 *    void processOSDLeft (void)
 *
 * DESCRIPTION:
 *    This function will
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    may 29, 2005, Scot Browne, function.
 *    (NOT INSPECTED)
 ****************************************************************************/
void processOSDLeft( void )
{
    switch( osdmenu.focus )             // 3 state machine choice based on hilighted focus
    {
        case focusmenu:                 // top level already. do nothing
            break;

        case focusitem:                 // item level. change focus to sub menu level
            osdmenu.focus = focusmenu;
            break;

        case focusvalue:                // go back to item level
            osdmenu.focus = focusitem;
            break;
    } // switch

} // processOSDLeft

/*****************************************************************************
 * NAME:       processOSDEnter
 *
 * SYNOPSYS:
 *    void processOSDEnter (void)
 *
 * DESCRIPTION:
 *    This function will change display context or area when pressed
 *    It works like a tab function switching between title bars and item lists
 *    it causes that new area to be hilighted indicating that you are now working in that area
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    may 29, 2005, Scot Browne, function.
 *    (NOT INSPECTED)
 ****************************************************************************/
void processOSDEnter( void )
{
    ObjectID oid;
    Param *param;

    switch( osdmenu.focus )             // 3 state machine choice based on hilighted focus
    {
        case focusmenu:                 // top level already. do nothing
            break;

        case focusitem:                 // item level. change focus to edit values
            oid = osdmenu.submenu[osdmenu.menu].items[osdmenu.item];
            param = getParamByOid( oid );

            // change focus only if the parameter is editable
            if (isParamEditable(param))
               osdmenu.focus = focusvalue;

            break;

        case focusvalue:                // confirm edit change and move up to item level focus
            osdmenu.focus = focusitem;
            break;
    }

} // processOSDEnter

/*****************************************************************************
 * NAME:       processButtonPress
 *
 * SYNOPSYS:
 *    void processButtonPress (void)
 *
 * DESCRIPTION:
 *    This function determines which button direction occurred and calls appropriate handler
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    may 29, 2005, Scot Browne, function.
 *    (NOT INSPECTED)
 ****************************************************************************/
void processButtonPress ( uint8 button )
{
    static uint8 lastbutton = OSD_BUTTON_NONE;           // default to unpressed button

    if ( lastbutton == button )                         // button is held, debounce it.
    {
        if ( !osdtimeout )                              // debounce not finished
            return;
        else
            ballistics++;                               // debounce finish, accelerate effect on button push
    }
    else
        ballistics = 1;                                 // reset ballistics for change in button

    switch( button )
    {
        case OSD_BUTTON_UP :
            if ( !isOSDVisible() )                     // act only if osd enabled to avoid invisible actions
                break;

            osdtimeout = FALSE;
            startOneShot(&osdentermsg, flagOSDTimeout, OSDKEYPRESS_TIMEOUT);    // start debouncing
            processOSDUp();
            osSignal( osdid );                          // repaint screen since button action
            break;

        case OSD_BUTTON_DOWN :
            if ( !isOSDVisible() )                     // act only if osd enabled to avoid invisible actions
                break;

            osdtimeout = FALSE;
            startOneShot(&osdentermsg, flagOSDTimeout, OSDKEYPRESS_TIMEOUT);
            processOSDDown();
            osSignal( osdid );                          // repaint screen since button action
             break;

        case OSD_BUTTON_RIGHT :
            if ( !isOSDVisible() )                     // act only if osd enabled to avoid invisible actions
                break;

            osdtimeout = FALSE;
            startOneShot(&osdentermsg, flagOSDTimeout, OSDKEYPRESS_TIMEOUT);
            processOSDRight();
            osSignal( osdid );                          // repaint screen since button action
            break;

        case OSD_BUTTON_LEFT  :
            if ( !isOSDVisible() )                     // act only if osd enabled to avoid invisible actions
                break;

            osdtimeout = FALSE;
            startOneShot(&osdentermsg, flagOSDTimeout, OSDKEYPRESS_TIMEOUT);
            processOSDLeft();
            osSignal( osdid );                          // repaint screen since button action
            break;

        case OSD_BUTTON_ENTER :
            if ( lastbutton != OSD_BUTTON_ENTER )       //don't repeatedly call. must press switch repeatedly to toggle
            {
                osdtimeout = FALSE;
                startOneShot(&osdentermsg, flagOSDTimeout, OSDVISIBLE_TIMEOUT);
                setOSDVisible( TRUE );              //Enter button also used to turn on display
                processOSDEnter();
                osSignal( osdid );                          // repaint screen since button action

            }

            if ( osdtimeout )             // button held long enough to timeout
                setOSDVisible( FALSE );

            break;
    }
    lastbutton = button;                    // record
} // processButtonPress


/*****************************************************************************
 * NAME:       cwriteOSDString
 *
 * SYNOPSYS:
 *    void cwriteOSDString ( uint8 x, uint y, uint attr, uint len, const uint *string )
 *
 * DESCRIPTION:
 *    This is for flash/rom held strings
 *    This function places string into appropriate menu location with colour attribute selected
 *    FPGA DISPLAY RAM address are int: LSB contains char, MSB contains attribute
 *    hence: fpga (char ) address but be increment by index * 2
 * PARAMETERS:
 *  x = row
 *  y = column
 *  attr = fpga colour selection
 *  len  = of char to write at starting position
 *  string = ptr to chars to write
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Mar 15, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void cwriteOSDString ( uint8 x, uint8 y, uint8 attr, uint8 len, const uint8 *string )
{
    unsigned int    index;

    if ( attr > 3 )
        return;
    if ( x >= DISPLAY_LINES )
        return;
    if ( y > MENU0_COLMAX )
        return;

    cwriteFpgaDisplay( x, y, attr, len, string );

} // cwriteOSDString

/*****************************************************************************
 * NAME:       writeOSDString
 *
 * SYNOPSYS:
 *    void writeOSDString ( uint8 char x, uint8 y, uint8 attr, uint8 len, uint8 *string )
 *
 * DESCRIPTION:
 *    This function places string into appropriate menu location with colour attribute selected
 *    FPGA DISPLAY RAM address are int: LSB contains char, MSB contains attribute
 *    hence: fpga (char ) address but be increment by index * 2
 * PARAMETERS:
 *  x = row
 *  y = column
 *  attr = fpga colour selection
 *  len  = of char to write at starting position
 *  string = ptr to chars to write
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Mar 15, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void writeOSDString ( uint8 x, uint8 y, uint8 attr, uint8 len, uint8 *string )
{
    unsigned int    index;

    if ( attr > 3 )
        return;
    if ( x >= DISPLAY_LINES )
        return;
    if ( y > MENU0_COLMAX )
        return;

    writeFpgaDisplay( x, y, attr, len, string );
} // writeOSDString

/*****************************************************************************
 * NAME:       fillOSD
 *
 * SYNOPSYS:
 *    void fillOSD ( uint8 x, uint8 y, uint8 attr, uint8 len, uint8 fillchar )
 *
 * DESCRIPTION:
 *    This function places many char to fill into appropriate menu location with colour attribute selected
 *    FPGA DISPLAY RAM address are int: LSB contains char, MSB contains attribute
 *    hence: fpga (char ) address but be increment by index * 2
 * PARAMETERS:
 *  x = row
 *  y = column
 *  attr = fpga colour selection
 *  len  = of char to write at starting position
 *  string = ptr to chars to write
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Mar 15, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void fillOSD ( uint8 x, uint8 y, uint8 attr, uint8 len, uint8 fillchar )
{
    unsigned int    index;

    if ( attr > 3 )
        return;
    if ( x >= DISPLAY_LINES )
        return;
    if ( y > MENU0_COLMAX )
        return;

    fillFpgaDisplay( x, y, attr, len, fillchar );
} // fillOSD

/*****************************************************************************
 * NAME:       setOSDFontSize
 *
 * SYNOPSYS:
 *    void setOSDFontSize ( uint8 width, uint8 height )
 *
 * DESCRIPTION:
 *    This function sets the character size to be presented in the heads up display
 *    The parameters are expressed in pixel size (horizontal and vertical ) and
 *    translated for expression through fpga registers
 *    FPGA default is 16vertical by 10 horizontal pixels
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    May 25, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void setOSDFontSize ( hfont width, vfont height )
{
    uint16 value;

    if ( width >= hfontmax )
        return;
    if ( height >= vfontmax )
        return;

    setOsdFontHeight(fontheightinit[height], 0x0080);
    setOsdFontWidth(fontwidthinit[width],   0x0000);
}

/*****************************************************************************
 * NAME:       setOSDColour
 *
 * SYNOPSYS:
 *    void setOSDColour ( osddisplay_id displayid, uint8 colourid )
 *
 * DESCRIPTION:
 *    This function sets a osd display colour type to a selected colour
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    May 25, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void setOSDColour ( osddisplay_id displayid, uint8 colourid )
{
    uint8 ix;

    if ( displayid >= osddisplaymax )                       // valid display type?
        return;
    if ( colourid >= COLOUR_LIST )                          // valid colour selection from list?
        return;

    setOsdForegroundColor(displayid, &foregroundColor[colourid]);
    setOsdBackgroundColor(displayid, &backgroundColor[colourid]);
}

/*****************************************************************************
 * NAME:       drawOSDMenuItem
 *
 * SYNOPSYS:
 *    boolean drawOSDMenuItem ( uint8 line, uint16 oid, boolean selected )
 *
 * DESCRIPTION:
 *    This function draws the requested display item and its current value
 *    according to the intended display line. Hilighting is done if selected indicates
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    May 26, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void drawOSDMenuItem ( uint8 line, uint16 oid, boolean selected )
{
    char  osdbuff[32];
    uint8           len;
    osddisplay_id   attr   = osddisplay;
    const uint8     *name  = NULL;
    Param *param;

    fillOSD( (line+ITEMNAME_XOFFSET), (ITEMNAME_YOFFSET), osddisplay, ITEMNAME_LENGTH, ' ');      // erase name field
    fillOSD( (line+ITEMVALUE_XOFFSET), (ITEMVALUE_YOFFSET), osddisplay, ITEMVALUE_LENGTH, ' ');      // erase VALUE field

    param = getParamByOid( oid );

    if ( param == NULL )                                    // invalid oid, skip line
        return;

    name = param->name;
    len = cstrlen( name );                                  // how much to write for item name?

    if ( len > ITEMNAME_LENGTH )
        len = ITEMNAME_LENGTH;


    if ( selected )                     // hilite parameter item
    {
        if ( osdmenu.focus == focusitem )
            attr = osdinverse;
        else
            attr = osdhilite;
    }



    cwriteOSDString( (line+ITEMNAME_XOFFSET), (ITEMNAME_YOFFSET), attr, len, name) ;

    getParamString( param, osdbuff );
    len = strlen( osdbuff );                                  // how much to write for item value

    if ( len > ITEMVALUE_LENGTH )                           // will it fit in display field
        len = ITEMVALUE_LENGTH;

    // highlight the field appropriately
    if (selected && (osdmenu.focus == focusvalue))
        attr = osdinverse;
    else if (isParamEditable(param))
        attr = osdhilite;
    else
        attr = osddisplay;

    writeOSDString( (line+ITEMVALUE_XOFFSET), (ITEMVALUE_YOFFSET), attr, len, osdbuff ) ;
}

/*****************************************************************************
 * NAME:       drawOSDStatusItem
 *
 * SYNOPSYS:
 *    boolean drawOSDStatusItem (uint8 line, uint8 col, uint16 oid)
 *
 * DESCRIPTION:
 *    This function draws the requested display item and its current value
 *    at the specified line and column.
 *    Intended for writing in the status window
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (Mar 29 2006)
 *       Created (adapted from drawOSDMenuItem).
 ****************************************************************************/
void drawOSDStatusItem (uint8 line, uint8 col, NamedOid *item)
{
    char  osdbuff[32];
    uint8           len;
    osddisplay_id   attr   = osddisplay;
    const uint8     *name  = NULL;
    Param *param;

    // erase the entire line
    fillOSD(line, col + STATUS_NAME_OFFSET, attr, STATUS_LINE_LENGTH, ' ');

    if (item == NULL)
        return;

    // look up the parameter
    param = getParamByOid(item->oid);

    // return if invalid
    if (param == NULL)
        return;

    // write the name
    name = item->name;
    len = cstrlen(name);

    if (len > STATUS_NAME_LENGTH)
        len = STATUS_NAME_LENGTH;

    cwriteOSDString(line, col + STATUS_NAME_OFFSET, attr, len, name);

    // write the value
    getParamString(param, osdbuff);
    len = strlen(osdbuff);

    if (len > STATUS_VALUE_LENGTH)
        len = STATUS_VALUE_LENGTH;

    writeOSDString(line, col + STATUS_VALUE_OFFSET, attr, len, osdbuff ) ;
}

/*****************************************************************************
 * NAME:       drawOSDMenuName
 *
 * SYNOPSYS:
 *    void drawOSDMenuName ( uint8 line, uint8 index, boolean selected )
 *
 * DESCRIPTION:
 *    This function draws the requested display name
 *    according to the intended display line. Hilighting is done if selected indicates
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    May 26, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void drawOSDMenuName ( uint8 line, uint8 ixmenu, boolean selected )
{
    uint8           len;
    osddisplay_id   attr    = osddisplay;

    if ( selected )                     // hilite submenu title
    {
        if ( osdmenu.focus == focusmenu )
            attr = osdinverse;
        else
            attr = osdhilite;
    }

    len = cstrlen( osdmenu.submenu[ ixmenu ].name );    // how much to write for item name?

    if ( len > MENUNAME_LENGTH )                            // will it fit in display field?
        len = MENUNAME_LENGTH;

    fillOSD( (line+MENUNAME_XOFFSET), (MENUNAME_YOFFSET), osddisplay, MENUNAME_LENGTH, ' ');
    cwriteOSDString( (line+MENUNAME_XOFFSET), (MENUNAME_YOFFSET), attr, len, osdmenu.submenu[ixmenu].name) ;

}

/*****************************************************************************
 * NAME:       drawOSDTitleBar
 *
 * SYNOPSYS:
 *    void drawOSDTitleBar ( vo8d )
 *
 * DESCRIPTION:
 *    This function draws the title of the osd menu including slot id, logical name, etc.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    May 26, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void drawOSDTitleBar ( void )
{
    char name[32];      // pointer to card descriptor
    uint8 slot[8];      // place to format slot ID
    uint8 len;          // string length variable

    fillOSD( TITLENAME_OFFSET, PRODNAME_OFFSET, osddisplay, PRODNAME_LENGTH, ' ');      // blank out field
    getProductName(name);

    len = strlen( name );
    if ( len > PRODNAME_LENGTH )
        len = PRODNAME_LENGTH;

    writeOSDString( TITLENAME_OFFSET, PRODNAME_OFFSET, osddisplay, len, name );

    fillOSD( TITLENAME_OFFSET, LOGICALNAME_OFFSET, osddisplay, LOGICALNAME_LENGTH, ' ');      // blank out field
    getCardDescriptor(name);

    len = strlen( name );
    if ( len > LOGICALNAME_LENGTH )
        len = LOGICALNAME_LENGTH;

    writeOSDString( TITLENAME_OFFSET, LOGICALNAME_OFFSET, osddisplay, len, name );

    fillOSD( TITLENAME_OFFSET, SLOTNAME_OFFSET, osddisplay, SLOTNAME_LENGTH, ' ');      // blank out field
    cwriteOSDString( TITLENAME_OFFSET, SLOTNAME_OFFSET, osddisplay, SLOTNAME_LENGTH, "Slot" );

    fillOSD( TITLENAME_OFFSET, SLOTVALUE_OFFSET, osddisplay, SLOTVALUE_LENGTH, ' ');      // blank out field
    csprintf(slot, "%d", getSlotID());

    len = strlen(slot);
    if ( len > SLOTVALUE_LENGTH )
        len = SLOTVALUE_LENGTH;

    writeOSDString( TITLENAME_OFFSET, SLOTVALUE_OFFSET, osddisplay, len, slot );
}

/*****************************************************************************
 * NAME:       drawOSDMenuList
 *
 * SYNOPSYS:
 *    void drawOSDMenuList ( void )
 *
 * DESCRIPTION:
 *    This function draws the all the submenu name
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    May 26, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void drawOSDMenuList ( void )
{
    uint8   menu = osdmenu.topmenu;               // record top/start of sub menu list on display
    uint8   line;
    uint8   selected;

    for( line = 0; line < MENU0_ROWMAX; line++, menu++ )
    {
        if ( osdmenu.menu == menu )               // the listed menu is currently to be hilited
            selected = TRUE;
        else
            selected = FALSE;

        if ( menu < osdmenu.menuCount )                 // if not at end of menu list, draw name
        {
            drawOSDMenuName( line, menu, selected );
            continue;                              // do next display line
        }
        if ( menu == osdmenu.menuCount )                 // if end of sub menu list, draw "exit"
        {
            if ( selected )
                cwriteOSDString( (line+MENUNAME_XOFFSET), (MENUNAME_YOFFSET), osdinverse, MENUNAME_LENGTH, "EXIT      ") ;
            else
                cwriteOSDString( (line+MENUNAME_XOFFSET), (MENUNAME_YOFFSET), osddisplay, MENUNAME_LENGTH, "EXIT      ") ;
            continue;                              // do next display line
        }

        fillOSD( (line+MENUNAME_XOFFSET), (MENUNAME_YOFFSET), osddisplay, MENUNAME_LENGTH, ' ');
    } // for
} // drawOSDMenuList

/*****************************************************************************
 * NAME:       drawOSDItemList
 *
 * SYNOPSYS:
 *    void drawOSDItemList ( void )
 *
 * DESCRIPTION:
 *    This function draws the list of all items within a particular menu
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    May 26, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void drawOSDItemList ( void )
{
    uint8   item = osdmenu.topitem;               // record top/start of item list on display
    uint8   line;
    uint8   selected;

    if ( osdmenu.menu >= osdmenu.menuCount )           // must be at exit...display blanks
    {
        for( line = 0; line < (MENU0_ROWMAX-2); line++, item++ )
        {
            fillOSD( (line+ITEMNAME_XOFFSET), (ITEMNAME_YOFFSET), osddisplay, ITEMNAME_LENGTH, ' ');
            fillOSD( (line+ITEMVALUE_XOFFSET), (ITEMVALUE_YOFFSET), osddisplay, ITEMVALUE_LENGTH, ' ');
        }
        return;
    }

    for( line = 0; line < (MENU0_ROWMAX-2); line++, item++ )
    {

        selected = FALSE;
        if( osdmenu.focus != focusmenu )
            if ( osdmenu.item == item )               // the listed item is currently to be hilited
                selected = TRUE;

        if ( item < osdmenu.submenu[osdmenu.menu].numItems )                 // if not at end of item list, draw name
        {
            drawOSDMenuItem( line, osdmenu.submenu[osdmenu.menu].items[item], selected );
            continue;                              // do next display line
        }

        fillOSD( (line+ITEMNAME_XOFFSET), (ITEMNAME_YOFFSET), osddisplay, ITEMNAME_LENGTH, ' ');
        fillOSD( (line+ITEMVALUE_XOFFSET), (ITEMVALUE_YOFFSET), osddisplay, ITEMVALUE_LENGTH, ' ');

    } // for
} // drawOSDItemList

/*****************************************************************************
 * NAME:   isCurrentItemEditable
 *
 * SYNOPSYS:
 *    boolean isCurrentItemEditable(void)
 *
 * DESCRIPTION:
 *    This returns TRUE if the currently selected item is editable.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (11 Apr 2006)
 *       Created.
 ****************************************************************************/
boolean isCurrentItemEditable(void)
{
    if (osdmenu.menu < osdmenu.menuCount)
    {
       ParamMenu *submenu = &osdmenu.submenu[osdmenu.menu];
       if (osdmenu.item < submenu->numItems)
       {
          Param *param = getParamByOid(submenu->items[osdmenu.item]);
          return isParamEditable(param);
       }
    }
    return FALSE;
}

/*****************************************************************************
 * NAME:       drawOSDStatus
 *
 * SYNOPSYS:
 *    void drawOSDStatus ( void )
 *
 * DESCRIPTION:
 *    This function draws the list of all items within a particular menu
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    May 26, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void drawOSDStatus (void)
{
    NamedOid *items = osdmenu.statOids;
    if (items != NULL)
    {
        uint8 numItems = osdmenu.statCount;
        uint8 ix;

        // draw items across, then down
        for (ix = 0; ix < numItems; ix++)
        {
            uint8 line = STATUS_WINDOW_TOP + ix / STATUS_WINDOW_COLUMNS;
            uint8 col  = STATUS_LINE_LENGTH * (ix % STATUS_WINDOW_COLUMNS);
            drawOSDStatusItem(line, STATUS_WINDOW_LEFT + col, &items[ix]);
        }
    }
    statusNeedsUpdate = FALSE;
}

/*****************************************************************************
 * NAME:       drawOSDHelp
 *
 * SYNOPSYS:
 *    void drawOSDHelp ( void )
 *
 * DESCRIPTION:
 *    This function draws the help instructions on the menu.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    May 26, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void drawOSDHelp ( void )
{
    if ( osdmenu.menu == osdmenu.menuCount )           // if end of sub menu list, draw "exit"
    {
        cwriteOSDString( (HELP_XOFFSET), (HELP_YOFFSET), osdhilite, HELP_LENGTH, helpmenu[focusexit][0]) ;
        cwriteOSDString( (HELP_XOFFSET+1), (HELP_YOFFSET), osdhilite, HELP_LENGTH, helpmenu[focusexit][1]) ;
        return;
    }

    cwriteOSDString( (HELP_XOFFSET), (HELP_YOFFSET), osdhilite, HELP_LENGTH, helpmenu[osdmenu.focus][0]) ;
    cwriteOSDString( (HELP_XOFFSET+1), (HELP_YOFFSET), osdhilite, HELP_LENGTH, helpmenu[osdmenu.focus][1]) ;

    // hide second help line if current item is not editable
    if (osdmenu.focus == focusitem && !isCurrentItemEditable())
    {
        fillOSD(HELP_XOFFSET+1, HELP_YOFFSET, osdhilite, HELP_LENGTH, ' ');
    }


}

/*****************************************************************************
 * NAME:       drawOSDBorders
 *
 * SYNOPSYS:
 *    void drawOSDBorders ( void )
 *
 * DESCRIPTION:
 *    This function draws the separator borders on the menu.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (12 Apr 2006)
 *       Created.
 ****************************************************************************/
void drawOSDBorders ( void )
{
    uint8 ix;

    fillOSD(TITLELINE_OFFSET, 0, osdborder, MENU0_COLMAX, '-' );
    fillOSD(STATUSLINE_OFFSET, 0, osdborder, MENU0_COLMAX, '-' );

    for (ix = (TITLELINE_OFFSET+1); ix < (MENU0_ROWMAX+TITLELINE_OFFSET+1); ix++ )
        fillOSD(ix, SEPARATOR_OFFSET, osdborder, 1, '|');

    drawOSDFlags();
}

/*****************************************************************************
 * NAME:       drawOSDFlags
 *
 * SYNOPSYS:
 *    void drawOSDFlags(void)
 *
 * DESCRIPTION:
 *    This function draws various flags to indicate if settings are locked,
 *    or if there is a save pending.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (06 Apr 2006)
 *       Created.
 ****************************************************************************/
void drawOSDFlags(void)
{
    if (isSavePending())
        cwriteOSDString(STATUSLINE_OFFSET, FLAG_OFFSET, osdhilite, 1, "*");

    else
        cwriteOSDString(STATUSLINE_OFFSET, FLAG_OFFSET, osdborder, 1, "-");
}

/*****************************************************************************
 * NAME:       drawOSDMenu
 *
 * SYNOPSYS:
 *    void drawOSDMenu ( void )
 *
 * DESCRIPTION:
 *    This function draws the entire total OSD menu tracking scrolling features.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    May 26, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void drawOSDMenu ( void )
{
    drawstate = drawstart;          // reset state machine to repaint entire display
    osSignal( osdid );      // kick the task to paint

    osdNeedsUpdate = FALSE;
}

/*****************************************************************************
 * NAME:       updateDisplay
 *
 * SYNOPSYS:
 *    void updateDisplay(void)
 *
 * DESCRIPTION:
 *    This function redraws the entire OSD menu if needed
 *    (i.e. if the update flag is set).
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (26 May 2005)
 *       Created.
 *    Glenn Greig (02 Apr 2006)
 *       Added branch to update status window separately.
 ****************************************************************************/
void updateDisplay(void)
{
   if (osdNeedsUpdate)
      drawOSDMenu();

   // status is drawn as part of the entire menu
   // but may also need updating on its own (hence "else if")
   else
   {
      if (statusNeedsUpdate)
         drawOSDStatus();

      drawOSDFlags();
   }
}

/*****************************************************************************
 * NAME:  isOidOnScreen
 *
 * SYNOPSYS:
 *    boolean isOidOnScreen(ObjectID oid)
 *
 * DESCRIPTION:
 *    Determines if the given OID is currently being displayed.
 *
 * PARAMETERS:
 *    oid - the object id to check for
 *
 * OUTPUTS:
 *    returns TRUE if the oid is being displayed, FALSE otherwise
 *
 * REVISION HISTORY:
 *    Glenn Greig (26 Sept 2005)
 *       Created.
 ****************************************************************************/
static boolean isOidOnScreen(ObjectID oid)
{
    // if there is a valid menu up, see if oid is on screen
    if (osdmenu.menu < osdmenu.menuCount)
    {
        const ObjectID *items = osdmenu.submenu[osdmenu.menu].items;
        uint8 top  = osdmenu.topitem;          // top item on display
        uint8 end  = top + (MENU0_ROWMAX - 2); // end counter for search
        uint8 numItems = osdmenu.submenu[osdmenu.menu].numItems;
        uint8 line;

        if (end > numItems)
            end = numItems;

        // see if the oid is being displayed
        for(line = top; line < end; line++)
        {
            if (oid == items[line])
                return TRUE;
        }
    }

    return FALSE;
}

/*****************************************************************************
 * NAME:  isOidInStatusWindow
 *
 * SYNOPSYS:
 *    boolean isOidInStatusWindow(ObjectID oid)
 *
 * DESCRIPTION:
 *    Determines if the given OID is being displayed in the status window.
 *
 * PARAMETERS:
 *    oid - the object id to check for
 *
 * OUTPUTS:
 *    returns TRUE if the oid is being displayed, FALSE otherwise
 *
 * REVISION HISTORY:
 *    Glenn Greig (03 Apr 2006)
 *       Created.
 ****************************************************************************/
static boolean isOidInStatusWindow(ObjectID oid)
{
    // see if oid is being displayed in the status window
    if (osdmenu.statOids != NULL)
    {
        NamedOid *statOids = osdmenu.statOids;
        uint8 ix;
        for (ix = 0; ix < osdmenu.statCount; ix++)
        {
            if (oid == statOids[ix].oid)
                return TRUE;
        }
    }
    return FALSE;
}

/*****************************************************************************
 * NAME:  reportToOsd
 *
 * SYNOPSYS:
 *    void reportToOsd(Param* param, uint8 source)
 *
 * DESCRIPTION:
 *    Notifies the OSD that a parameter has changed.
 *    Currently, we just set a flag to indicate the display needs updating.
 *
 * PARAMETERS:
 *    Param  - pointer to the parameter that has changed
 *    source - who sent this message
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (26 Sept 2005)
 *       Created.
 ****************************************************************************/
void reportToOsd(Param* param, uint8 source)
{
   if (source != PARAMSRC_LOCAL && param != NULL && isOidOnScreen(param->oid))
      osdNeedsUpdate = TRUE;
   if (param != NULL && isOidInStatusWindow(param->oid))
      statusNeedsUpdate = TRUE;
}
