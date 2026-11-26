// Filename: ui.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:01:00 $                            
//                                                                          
// Description:
//      This file contains the necessary functions to watch all tasks for vertical interrupt
//      handling 


#include "platform/ui.h"
#include "platform/s2p_lib.h"
#include "platform/osd_lib.h"

#include "common/adclib.h"
#include "common/checkarg.h"
#include <stdio.h>

/*** CONSTANT DEFINITIONS     ***/
#define BUTTON_MAX       2

// joystick buttons
#define ENTER_MSK            (0x10)
#define BUTTON_MSK           (0x1f)
#define BUTTON_DOWN          (0x17)
#define BUTTON_UP            (0x1b)
#define BUTTON_LEFT          (0x1d)
#define BUTTON_RIGHT         (0x1e)
#define BUTTON_ENTER         (0x0f)

#define BUTTON_UP_LEFT       (0x19)
#define BUTTON_UP_RIGHT      (0x1a)
#define BUTTON_DOWN_LEFT     (0x15)
#define BUTTON_DOWN_RIGHT    (0x16)

#define REVERSE_SWITCH_ISS_3F   (0x0306)   //above and including issue 3 rev F switch has reverse electronics

/*** TYPES DEFINITIONS        ***/
typedef struct 
{
    uint8   (*read)( void );        // read the switch                  
    void    (*func)( uint8 value ); // process the request              
    uint8   prev;                   // default position                 
    uint8   count;                  // debounce count                   
    uint8   last;                   // debounce finished at this point  
    uint8   off;                    // default position                 
    uint8   state;                  // debounce state   
    boolean reverse;                // board revision determines switch old/new switch function               
}ui_joyswitch;

typedef enum
{
     uioff,
     uidebounce,
     uiactive
} ui_state;
	     
/*** VARIABLE DECLARATIONS    ***/
uint8           uiid;                           // who does os think we are?
ui_joyswitch    joysw;

/*****************************************************************************
 * NAME:       readJoySwitch
 *
 * SYNOPSYS:
 *    void readJoySwitch (void)
 *
 * DESCRIPTION:
 *    This function gets value of joy switch
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Apr 25, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
uint8 readJoySwitch ( void ) 
{
    uint8   temp  = (s2p_Read() >> 8) & BUTTON_MSK;

        
    // check for ENTER 
    if ((temp & ENTER_MSK) == 0)
        return OSD_BUTTON_ENTER;

    if ( joysw.reverse )
    {
        switch(temp)
        {
            case BUTTON_UP:
            case BUTTON_UP_LEFT:
            case BUTTON_UP_RIGHT:
                    return OSD_BUTTON_DOWN;
               
            case BUTTON_DOWN:
            case BUTTON_DOWN_LEFT:
            case BUTTON_DOWN_RIGHT:
                    return OSD_BUTTON_UP;
               
            case BUTTON_RIGHT:
                    return OSD_BUTTON_LEFT;
               
            case BUTTON_LEFT:
                    return OSD_BUTTON_RIGHT;
         }
    }
    

    // otherwise parse for direction keys
    switch( temp )
    {
        case BUTTON_UP:
        case BUTTON_UP_LEFT:
        case BUTTON_UP_RIGHT:
                return OSD_BUTTON_UP;
           
        case BUTTON_DOWN:
        case BUTTON_DOWN_LEFT:
        case BUTTON_DOWN_RIGHT:
                return OSD_BUTTON_DOWN;
           
        case BUTTON_RIGHT:
                return OSD_BUTTON_RIGHT;
           
        case BUTTON_LEFT:
                return OSD_BUTTON_LEFT;
    
        // default is no press
        default:
            return OSD_BUTTON_NONE;
    }
} 

/*****************************************************************************
 * NAME:       ui_Init
 *
 * SYNOPSYS:
 *    void ui_Init (void)
 *
 * DESCRIPTION:
 *    This function will set up for vertical interrupt handling
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Jan 10, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void ui_Init( uint8 taskid ) 
{
   uint16  board = (getAdcBin(ADC_BOARDISSUE) << 8) + getAdcBin(ADC_BOARDREV);

   uiid = taskid;

         
   joysw.read       = readJoySwitch;           // read the switch
   joysw.func       = processButtonPress;      // process the request
   joysw.prev       = BUTTON_MSK;              // default position
   joysw.count      = 0;                       // debounce count
   joysw.last       = BUTTON_MAX;              // debounce finished at this point
   joysw.off        = BUTTON_MSK;              // default position
   joysw.state      = uioff;                   // debounce statte    
   joysw.reverse    = FALSE;                   // board revision determines switch old/new switch function

    // check board issue and rev to see if new switch (in reverse operation) applies
    if ( board >= REVERSE_SWITCH_ISS_3F )
        joysw.reverse = TRUE;
}

/*****************************************************************************
 * NAME:       ui_Task
 *
 * SYNOPSYS:
 *    void ui_Task (void)
 *
 * DESCRIPTION:
 *    This function will handle a ui task
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Mar 31, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void ui_Task( void ) 
{
     uint8 value = joysw.read();
    
     if ( value == joysw.prev )                        // keep counter for end of debounce decision
          joysw.count++;
     else
     {
          joysw.count = 1;                              // resetting state machine
          joysw.state = uioff;
     }
     
     switch( joysw.state )
     {
          case uioff:                                  // start debounce state machine
               joysw.state = uidebounce;

          case uidebounce:                             // has switch stabilized?
               if ( joysw.count < joysw.last  )        // no
                    break;
                    
               joysw.state  = uiactive;                // fully debounced, go process switch

          case uiactive:                               
                joysw.func( value );
                break; 
     } // switch
      
     joysw.prev = value;                              // record switch value for debounce checking
      
     // update the display whether or not a button was pressed
     updateDisplay();
}

void do_toggleswitch(int argc, char* argv[])
{
    flagUnusedArguments(argc, argv);

    if ( joysw.reverse  )
        joysw.reverse = FALSE;
    else
        joysw.reverse = TRUE;
}