// Filename: probe.c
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
//      This file contains the necessary functions to monitor all aspects of the 
//      platform card components


#include <ioCAN128v.h>
#include <macros.h>

#ifdef  __PROBE_INCLUDE_

#include <stdio.h>
#include <stdlib.h>

#include "platform/fpga_lib.h"
#include "platform/probe.h"
#include "platform/gs1560a.h"
#include "platform/gs1532.h"
#include "platform/s2p_lib.h"

#include "common/errlog.h"
#include "common/hexio.h"
#include "common/gearos.h"
#include "common/timers.h"

#include "params/oids.h"
#include "framework/parman.h"

/*** CONSTANT DEFINITIONS     ***/
#define PROBETIMOUT_VIDSTD      10                  // milliseconds to signal task

/*** TYPES DEFINITIONS        ***/
typedef union
{
    uint16  value;
    struct
    {
        uint16  vidstd      : 1;        // b[2]
        uint16  lock        : 1;        // b[0]
        uint16  errors      : 1;        // b[1]
        uint16  cdequalize  : 1;        // b[3]
        uint16              :12;        // reserved
    } field;
} componentprobe;

/*** VARIABLE DECLARATIONS    ***/   
uint8   probeid;                      // task id
OneShot deserialmsg;
OneShot serialmsg;
boolean handleprobeints = FALSE;

s_testpoint fpgaProbeList[TESTNAMEMAX]   = { 0, 0, 0, 0, 0, 0 };
s_testpoint fpgaProbeEvents[TESTNAMEMAX] = { 0, 0, 0, 0, 0, 0 };

componentprobe deserialProbe = {0};
componentprobe deserialEvent = {0};
componentprobe serialProbe   = {0};
componentprobe serialEvent   = {0};
                    
/*** FUNCTION PROTOTYPES      ***/
/* DEBUG only - reports chaning formats and raster info */
boolean probeGS1532VidStd ( void );
/* DEBUG only - reports chaning formats and raster info */
boolean probeGS1560aVidStd ( void );
boolean probeCarrierDetect ( void );
boolean probeGS1560aErrors ( void );
boolean probeGS1560Lock( void );
/* DEBUG only - verify platform card checksums and look for format fluctuations for video integrity **/
boolean probeFpgaPoints ( testname name );

void notifyGS1560aVidStd( void );
void notifyGS1532VidStd( void );

void reportGS1560aProbe( uint8 chan );
void reportGS1532Probe ( uint8 chan );
void reportFpgaProbe ( testname name ); 

void handleDeserialProbeInterrupts( void );  
void handleFpgaProbeInterrupts( testname name );  

/*** FUNCTIONS ***/
void setfpgaprobes(int argc, char* argv[])
{
   int value;
   
   if (argc < 2)
   {
        cprintf("\n\rusage:  fp testpoint(0-5) [mask(0x7ff)] \n");
   }   

   switch( atoi(argv[1]) )
   {
      case TESTPOINT0:
        if (argc > 2 )
        {
            setFpgaProbe0(parseHex(argv[2]));
            reportParamValue(OID_FPGAPROBE0);
        }
        value = getFpgaProbe0();
        break;
      case TESTPOINT1:
        if (argc > 2 )
        {
            setFpgaProbe1(parseHex(argv[2]));
            reportParamValue(OID_FPGAPROBE1);
        }
        value = getFpgaProbe1();
        break;
      case TESTPOINT2:
        if (argc > 2 )
        {
            setFpgaProbe2(parseHex(argv[2]));
            reportParamValue(OID_FPGAPROBE2);
        }
        value = getFpgaProbe2();
        break;
      case TESTPOINT3:
        if (argc > 2 )
        {
            setFpgaProbe3(parseHex(argv[2]));
            reportParamValue(OID_FPGAPROBE3);
        }
        value = getFpgaProbe3();
        break;
      case TESTPOINT4:
        if (argc > 2 )
        {
            setFpgaProbe4(parseHex(argv[2]));
            reportParamValue(OID_FPGAPROBE4);
        }
        value = getFpgaProbe4();
        break;
      case TESTPOINT5:
        if (argc > 2 )
        {
            setFpgaProbe5(parseHex(argv[2]));
            reportParamValue(OID_FPGAPROBE5);
        }
        value = getFpgaProbe5();
        break;
   }
   
   cprintf("fpga probe is 0x%3x\n", value);
}

void reportfpgaprobes(int argc, char* argv[])
{
   int value;
   
   if (argc == 1)
   {
        cprintf("\n\rusage:  fp testpoint(0-5) \n");
        return;
   }   

   reportFpgaProbe( atoi(argv[1]) );
}

void setdeserialprobe(int argc, char* argv[])
{
   if ( argc == 1 )
        cprintf("\n\rusage:  desp  [cd | errors | lock | vidstd (0xf)] \n");
   else
   {
       setGS1560aProbe0(parseHex(argv[1]));
       reportParamValue(OID_GS1560APROBE0);
   }
   
   cprintf("deserializer probe is 0x%x\n", getGS1560aProbe0());
}

void reportdeserialprobe(int argc, char* argv[])
{
   if ( argc == 1 )
        cprintf("\n\rusage:  rdes  [device(0|1)] \n");
   else
   {
       reportGS1560aProbe(atoi(argv[1]));
   }
}


void setserialprobe(int argc, char* argv[])
{
   if ( argc == 1 )
        cprintf("\n\rusage:  serp  [off/on(0|1)] \n");
   else
   {
       setGS1532Probe0(parseHex(argv[1]));
       reportParamValue(OID_GS1532PROBE0);
   }
   
   cprintf("serializer probe is 0x%x\n", getGS1532Probe0());
}

void reportserialprobe(int argc, char* argv[])
{
   if ( argc == 1 )
        cprintf("\n\rusage:  rser  [device(0|1)] \n");
   else
   {
       reportGS1532Probe(atoi(argv[1]));
   }
}

void do_desreset(int argc, char* argv[])
{
   if (argc < 2)
   {
        cprintf("\n\rusage:  desrst [device(0|1)]\n");
   }
    
   switch( atoi(argv[1]) )
   {
        case 0:
           s2p_Set( s2pdes0, 0 );
           s2p_Set( s2pdes0, 1 );
           break;
        case 1:
           s2p_Set( s2pdes1, 0 );
           s2p_Set( s2pdes1, 1 );
           break;   
    }
}

void do_serreset(int argc, char* argv[])
{
   if (argc < 2)
   {
        cprintf("\n\rusage:  serrst [device(0|1)]\n");
   }
    
   switch( atoi(argv[1]) )
   {
        case 0:
           s2p_Set( s2pser0, 0 );
           s2p_Set( s2pser0, 1 );
           break;
        case 1:
           s2p_Set( s2pser1, 0 );
           s2p_Set( s2pser1, 1 );
           break;   
    }
}


void do_destoggle(int argc, char* argv[])
{
   if (argc < 2)
   {
        cprintf("\n\rusage:  dest [device(0|1)]\n");
        return;
   }
    
   flipDeserializerReset( atoi(argv[1]) );   
}

void do_sertoggle(int argc, char* argv[])
{
   if (argc < 2)
   {
        cprintf("\n\rusage:  sert [device(0|1)]\n");
        return;
   }
    
   flipSerializerReset( atoi(argv[1]) );   
}

void do_cgreset(int argc, char* argv[])
{
   if (argc < 2)
   {
        cprintf("\n\rusage:  cgrst [device(0|1)]\n");
   }
    
   switch( atoi(argv[1]) )
   {
        case 0:
           s2p_Set( s2pc0rst, 0 );
           s2p_Set( s2pc0rst, 1 );
           break;
        case 1:
           s2p_Set( s2pc1rst, 0 );
           s2p_Set( s2pc1rst, 1 );
           break;   
    }
}

/*****************************************************************************
 * NAME:       probeGS1560aLock
 *
 * SYNOPSYS:
 *    boolean probeGS1560aLock ( void )
 *
 * DESCRIPTION:
 *    This function will report on changing lock data
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Jul 14, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
boolean probeGS1560aLock ( void )
{
    s_interrupt fpgaint;
    
    if ( !deserialEvent.field.lock)  
        return( FALSE ); 
        
     fpgaint = readFpgaInterruptSignal();
    
    if ( fpgaint.source.des0lock )
        errlog(LOG_DEBUG, "Des0 pin Locked\n");
    else
        errlog(LOG_DEBUG, "Des0 pin Unlocked\n");

    deserialEvent.field.lock = FALSE;
    return( TRUE );
}

/*****************************************************************************
 * NAME:       probeGS1560aVidStd
 *
 * SYNOPSYS:
 *    boolean probeGS1560aVidStd ( void )
 *
 * DESCRIPTION:
 *    This function will report on changing format reg and give raster info
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Jul 14, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
boolean probeGS1560aVidStd ( void )
{
    static  uint16      dessav;
            uint16      data;
            
    if ( !deserialEvent.field.vidstd )  
        return( FALSE ); 
        
    // self sustaining thread for reporting this event
    deserialEvent.field.vidstd = FALSE;
    startOneShot(&deserialmsg, notifyGS1560aVidStd, PROBETIMOUT_VIDSTD);

    gs1560a_Read( 0, DES_VIDEO_STANDARD, &data);
    
    if ( data == dessav )  
        return(FALSE);
         
    dessav = data;

    errlog(LOG_DEBUG, "Des0 VidStd(04) 0x%4x \n", data );
    gs1560a_Read( 0, DES_RASTER_STUCTURE1, &data);
    errlog(LOG_DEBUG, "     WPAL(0E)   %6d\n", data);
    gs1560a_Read( 0, DES_RASTER_STUCTURE2, &data);
    errlog(LOG_DEBUG, "     WPTL(0F)   %6d\n", data);
    gs1560a_Read( 0, DES_RASTER_STUCTURE3, &data);
    errlog(LOG_DEBUG, "     TLPF(10)   %6d\n", data);
    gs1560a_Read( 0, DES_RASTER_STUCTURE4, &data);
    errlog(LOG_DEBUG, "     ALPF(11)   %6d\n", data);  
    
    return( TRUE );
}
/*****************************************************************************
 * NAME:       probeCarrierDetect
 *
 * SYNOPSYS:
 *    boolean probeCarrierDetect ( void )
 *
 * DESCRIPTION:
 *    This function will report on changing format reg and give raster info
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Jul 14, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
boolean probeCarrierDetect ( void )
{
    if ( !deserialEvent.field.cdequalize )  
        return( FALSE ); 
        
    deserialEvent.field.cdequalize = FALSE;
    errlog(LOG_DEBUG, "Carrier Detect event\n");   
    
    return(TRUE);
}

/*****************************************************************************
 * NAME:       reportGS1560aProbe
 *
 * SYNOPSYS:
 *    void reportGS1560aProbe ( void )
 *
 * DESCRIPTION:
 *    This function will report on format reg and give raster info
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Jul 14, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void reportGS1560aProbe ( uint8 chan )
{
    uint16      data;
    s_interrupt fpgaint = readFpgaInterruptSignal();
    
    if ( fpgaint.source.des0lock )
        errlog(LOG_DEBUG, "Des0 pin Locked\n");
    else
        errlog(LOG_DEBUG, "Des0 pin Unlocked\n");
        

    gs1560a_Read( chan, DES_VIDEO_STANDARD, &data);

    errlog(LOG_DEBUG, "Des0 VidStd(04) 0x%4x \n", data );
    gs1560a_Read( chan, DES_RASTER_STUCTURE1, &data);
    errlog(LOG_DEBUG, "     WPAL(0E)   %6d\n", data);
    gs1560a_Read( chan, DES_RASTER_STUCTURE2, &data);
    errlog(LOG_DEBUG, "     WPTL(0F)   %6d\n", data);
    gs1560a_Read( chan, DES_RASTER_STUCTURE3, &data);
    errlog(LOG_DEBUG, "     TLPF(10)   %6d\n", data);
    gs1560a_Read( chan, DES_RASTER_STUCTURE4, &data);
    errlog(LOG_DEBUG, "     ALPF(11)   %6d\n", data);    
}

/*****************************************************************************
 * NAME:       probeGS1560aErrors 
 *
 * SYNOPSYS:
 *    boolean probeGS1560aErrors ( void )
 *
 * DESCRIPTION:
 *    This function will report on changing format reg and give raster info
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Jul 14, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
boolean probeGS1560aErrors ( void )
{
    uint16      data;
                    
    if ( !deserialEvent.field.errors )
        return( FALSE );

    deserialEvent.field.errors = FALSE;

    gs1560a_Read( 0, DES_ERROR_STATUS, &data);
    errlog(LOG_DEBUG, "Des0 Errors(01) 0x%4x\n", data);    
    
    return( TRUE );
}


/*****************************************************************************
 * NAME:       probeGS1532VidStd
 *
 * SYNOPSYS:
 *    boolean probeGS1532VidStd ( void )
 *
 * DESCRIPTION:
 *    This function will report on changing format reg and give raster info
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Jul 14, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
boolean probeGS1532VidStd ( void )
{
    static  uint16      sersav;  
            uint16      data;
            
    if ( !serialEvent.field.vidstd )  
        return( FALSE ); 

    // self sustaining thread for reporting this event
    serialEvent.field.vidstd = FALSE;
    startOneShot(&serialmsg, notifyGS1532VidStd, PROBETIMOUT_VIDSTD);

    gs1532_Read( 0, SER_VIDEO_STANDARD, &data);
    
    if ( data == sersav )  
        return(FALSE);

    sersav = data;
    reportGS1532Probe(0);
    
    return( TRUE );
}

/*****************************************************************************
 * NAME:       reportGS1532Probe
 *
 * SYNOPSYS:
 *    void reportGS1532Probe ( void )
 *
 * DESCRIPTION:
 *    This function will report on format reg and give raster info
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Jul 14, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void reportGS1532Probe ( uint8 chan )
{
    uint16      data;
           
    gs1532_Read( chan, SER_VIDEO_STANDARD, &data);
    
    errlog(LOG_DEBUG, "Ser0 VidStd(04) 0x%4x \n", data );
    gs1532_Read( chan, SER_RASTER_STUCTURE1, &data);
    errlog(LOG_DEBUG, "     WPAL(0E)   %6d\n", data);
    gs1532_Read( chan, SER_RASTER_STUCTURE2, &data);
    errlog(LOG_DEBUG, "     WPTL(0F)   %6d\n", data);
    gs1532_Read( chan, SER_RASTER_STUCTURE3, &data);
    errlog(LOG_DEBUG, "     TLPF(10)   %6d\n", data);
    gs1532_Read( chan, SER_RASTER_STUCTURE4, &data);
    errlog(LOG_DEBUG, "     ALPF(11)   %6d\n", data);
}


/*****************************************************************************
 * NAME:      probeFpgaPoints
 *
 * SYNOPSYS:
 *    boolean probeFpgaPoints ( testname name )
 *
 * DESCRIPTION:
 *    This function will report on changing format reg and give raster info
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 * boolean - true if changes were found, false otherwise
 *
 * REVISION HISTORY:
 *    Jul 28, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
boolean probeFpgaPoints ( testname name )
{
    s_testpoint changes;
    uint16      data;
    const char *namestr;
    
        
    if ( name >= TESTNAMEMAX )
        return(FALSE);

    // nothing to report yet
    if ( !fpgaProbeEvents[name].type.settings )           
        return( FALSE );
        
    // find out which points are ready to be reported. sensitive to incoming interrupts. 
    // reset interrupt events ... ready for more
    CLI();
    changes.type.settings = fpgaProbeEvents[name].type.settings;
    fpgaProbeEvents[name].type.settings = 0;
    SEI();
                
    namestr = getTestPointName(name);
  
    if ( changes.fpga.vertical  )  
    {  
        data = getTestPointValue(name, TESTFIELD_VTOTAL);               
        errlog(LOG_DEBUG, "%S: V Total  %6d \n", namestr, data );
    }                                             
    if ( changes.fpga.horizontal  )  
    {  
        data = getTestPointValue(name, TESTFIELD_HTOTAL);               
        errlog(LOG_DEBUG, "%S: H Total  %6d \n", namestr, data );
    }                  
    if ( changes.fpga.f1start  )  
    {  
        data = getTestPointValue(name, TESTFIELD_F1START);               
        errlog(LOG_DEBUG, "%S: F1 Start %6d \n", namestr, data );
    }                  
    if ( changes.fpga.f2start  )  
    {  
        data = getTestPointValue(name, TESTFIELD_F2START);              
        errlog(LOG_DEBUG, "%S: F2 Start %6d \n", namestr, data );
    }                  
    if ( changes.fpga.f1vsav  )  
    {  
        data = getTestPointValue(name, TESTFIELD_F1VSAV);               
        errlog(LOG_DEBUG, "%S: F1 V SAV %6d \n", namestr, data );
    }                  
    if ( changes.fpga.f1veav  )  
    {  
        data = getTestPointValue(name, TESTFIELD_F1VEAV);               
        errlog(LOG_DEBUG, "%S: F1 V EAV %6d \n", namestr, data );
    }                  
    if ( changes.fpga.f2vsav  )  
    {  
        data = getTestPointValue(name, TESTFIELD_F2VSAV);               
        errlog(LOG_DEBUG, "%S: F2 V SAV %6d \n", namestr, data );
    }                  
    if ( changes.fpga.f2veav  )  
    {  
        data = getTestPointValue(name, TESTFIELD_F2VEAV);               
        errlog(LOG_DEBUG, "%S: F2 V EAV %6d \n", namestr, data );
    }                  
    if ( changes.fpga.hsav  )  
    {  
        data = getTestPointValue(name, TESTFIELD_HSAV);               
        errlog(LOG_DEBUG, "%S: H SAV    %6d \n", namestr, data );
    }                  
    if ( changes.fpga.heav  )  
    {  
        data = getTestPointValue(name, TESTFIELD_HEAV);               
        errlog(LOG_DEBUG, "%S: H EAV    %6d \n", namestr, data );
    }                  
    if ( changes.fpga.checksum  )  
    {  
        data = getTestPointValue(name, TESTFIELD_CHECKSUM);               
        errlog(LOG_DEBUG, "%S: Checksum 0x%4x \n", namestr, data );
    }  
    
    return( TRUE );                      
}

/*****************************************************************************
 * NAME:      reportFpgaProbe
 *
 * SYNOPSYS:
 *    void reportFpgaProbe ( testname name )
 *
 * DESCRIPTION:
 *    This function will report on  test probes  in fpga by testpoint name
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Jul 28, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void reportFpgaProbe ( testname name )
{
    uint16      data;
    const char *namestr;
    
    if ( name >= TESTNAMEMAX )
        return;

    namestr = getTestPointName(name);
  
    data = getTestPointValue(name, TESTFIELD_VTOTAL);               
    errlog(LOG_DEBUG, "%S: V Total  %6d \n", namestr, data );
    
    data = getTestPointValue(name, TESTFIELD_HTOTAL);               
    errlog(LOG_DEBUG, "%S: H Total  %6d \n", namestr, data );
    
    data = getTestPointValue(name, TESTFIELD_F1START);               
    errlog(LOG_DEBUG, "%S: F1 Start %6d \n", namestr, data );
    
    data = getTestPointValue(name, TESTFIELD_F2START);              
    errlog(LOG_DEBUG, "%S: F2 Start %6d \n", namestr, data );
    
    data = getTestPointValue(name, TESTFIELD_F1VSAV);               
    errlog(LOG_DEBUG, "%S: F1 V SAV %6d \n", namestr, data );
    
    data = getTestPointValue(name, TESTFIELD_F1VEAV);               
    errlog(LOG_DEBUG, "%S: F1 V EAV %6d \n", namestr, data );
    
    data = getTestPointValue(name, TESTFIELD_F2VSAV);               
    errlog(LOG_DEBUG, "%S: F2 V SAV %6d \n", namestr, data );
    
    data = getTestPointValue(name, TESTFIELD_F2VEAV);               
    errlog(LOG_DEBUG, "%S: F2 V EAV %6d \n", namestr, data );
    
    data = getTestPointValue(name, TESTFIELD_HSAV);               
    errlog(LOG_DEBUG, "%S: H SAV    %6d \n", namestr, data );
    
    data = getTestPointValue(name, TESTFIELD_HEAV);               
    errlog(LOG_DEBUG, "%S: H EAV    %6d \n", namestr, data );
    
    data = getTestPointValue(name, TESTFIELD_CHECKSUM);               
    errlog(LOG_DEBUG, "%S: Checksum 0x%4x \n", namestr, data );               
}


/*****************************************************************************
 * NAME:       setFpgaProbe
 *
 * SYNOPSYS:
 *    void setFpgaProbe ( int selection )
 *
 * DESCRIPTION:
 *    This function will turn on monitoring for the selected point in the fpga
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 * 
 *
 * REVISION HISTORY:
 *    Jul 31, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void setFpgaProbe0 ( int selection )
{   
    fpgaProbeList[0].type.settings = selection;            // save list of settings and name
    // only setup of probe interrupts is module notified that all areas are ready
    if ( handleprobeints )
        handleFpgaProbeInterrupts( 0 );
}
void setFpgaProbe1 ( int selection )
{   
    fpgaProbeList[1].type.settings = selection;            // save list of settings and name
    // only setup of probe interrupts is module notified that all areas are ready
    if ( handleprobeints )
        handleFpgaProbeInterrupts( 1 );
}
void setFpgaProbe2 ( int selection )
{   
    fpgaProbeList[2].type.settings = selection;            // save list of settings and name
    // only setup of probe interrupts is module notified that all areas are ready
    if ( handleprobeints )
        handleFpgaProbeInterrupts( 2 );
}
void setFpgaProbe3 ( int selection )
{   
    fpgaProbeList[3].type.settings = selection;            // save list of settings and name
    // only setup of probe interrupts is module notified that all areas are ready
    if ( handleprobeints )
        handleFpgaProbeInterrupts( 3 );
}
void setFpgaProbe4 ( int selection )
{   
    fpgaProbeList[4].type.settings = selection;            // save list of settings and name
    // only setup of probe interrupts is module notified that all areas are ready
    if ( handleprobeints )
        handleFpgaProbeInterrupts( 4 );
}
void setFpgaProbe5 ( int selection )
{   
    fpgaProbeList[5].type.settings = selection;            // save list of settings and name
    // only setup of probe interrupts is module notified that all areas are ready
    if ( handleprobeints )
        handleFpgaProbeInterrupts( 5 );
}

/*****************************************************************************
 * NAME:      getFpgaProbe
 *
 * SYNOPSYS:
 *    int getFpgaProbe ( void )
 *
 * DESCRIPTION:
 *    This function will return monitoring points for the selected point in the fpga
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 * 
 *
 * REVISION HISTORY:
 *    Jul 31, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
int getFpgaProbe0 ( void )
{
    return (fpgaProbeList[0].type.settings);            // save list of settings and name
}
int getFpgaProbe1 ( void )
{
    return (fpgaProbeList[1].type.settings);            // save list of settings and name
}
int getFpgaProbe2 ( void )
{
    return (fpgaProbeList[2].type.settings);            // save list of settings and name
}
int getFpgaProbe3 ( void )
{
    return (fpgaProbeList[3].type.settings);            // save list of settings and name
}
int getFpgaProbe4 ( void )
{
    return (fpgaProbeList[4].type.settings);            // save list of settings and name
}
int getFpgaProbe5 ( void )
{
    return (fpgaProbeList[5].type.settings);            // save list of settings and name
}

/*****************************************************************************
 * NAME:       notifyFpgaProbeEvent
 *
 * SYNOPSYS:
 *    void notifyFpgaProbeEvent ( void )
 *
 * DESCRIPTION:
 *    This function will allow probe to know that interrupt event should be reported
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 * 
 *
 * REVISION HISTORY:
 *    Jul 31, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void notifyFpgaProbeEvent( testname name, s_testpoint reg )
{   
    if ( name >= TESTNAMEMAX )
        return;
        
    // record only those events that are allowed to be reported
    fpgaProbeEvents[name].type.settings |= fpgaProbeList[name].type.settings & reg.type.settings;        
    
    // signal task to report only if there are legitimate events
    if ( fpgaProbeEvents[name].type.settings )
        osSignal(probeid);
}

/*****************************************************************************
 * NAME:       setGS1560aProbe0
 *
 * SYNOPSYS:
 *    void setGS1560aProbe0 ( int selection )
 *
 * DESCRIPTION:
 *    This function will turn on monitoring for the selected point in the fpga
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 * 
 *
 * REVISION HISTORY:
 *    Jul 31, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void setGS1560aProbe0 ( int selection )
{       
    deserialProbe.value = (uint16) selection;                                          // assign the fields to be probed.

    if ( deserialProbe.field.vidstd )
        startOneShot(&deserialmsg, notifyGS1560aVidStd, PROBETIMOUT_VIDSTD);    // signal task to probe on timeout       

    // only setup of probe interrupts is module notified that all areas are ready
    if ( handleprobeints )
        handleDeserialProbeInterrupts( );
}
/*****************************************************************************
 * NAME:      int getGS1560aProbe0 
 *
 * SYNOPSYS:
 *    int int getGS1560aProbe0 ( void ) 
 *
 * DESCRIPTION:
 *    This function will return monitoring points for the selected point in the fpga
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 * 
 *
 * REVISION HISTORY:
 *    Jul 31, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
int getGS1560aProbe0 ( void )
{
   return( deserialProbe.value );
}

/*****************************************************************************
 * NAME:       notifyGS1560aLockEvent
 *
 * SYNOPSYS:
 *    void notifyGS1560aLockEvent ( void )
 *
 * DESCRIPTION:
 *    This function will allow probe to know that lock event should be reported
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 * 
 *
 * REVISION HISTORY:
 *    Jul 31, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void notifyGS1560aLockEvent ( void )
{   
    if ( !deserialProbe.field.lock )
        return;
        
    deserialEvent.field.lock = TRUE;            
    osSignal(probeid);
}
/*****************************************************************************
 * NAME:       notifyGS1560aErrorsEvent
 *
 * SYNOPSYS:
 *    void notifyGS1560aErrorsEvent ( void )
 *
 * DESCRIPTION:
 *    This function will allow probe to know that lock event should be reported
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 * 
 *
 * REVISION HISTORY:
 *    Jul 31, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void notifyGS1560aErrorsEvent ( void )
{   
    if ( !deserialProbe.field.errors )
        return;
        
    deserialEvent.field.errors = TRUE;
    osSignal(probeid);  
}
/*****************************************************************************
 * NAME:       notifyGS1560aVidStd
 *
 * SYNOPSYS:
 *    void notifyGS1560aVidStd ( void )
 *
 * DESCRIPTION:
 *    This function will allow probe to know that lock event should be reported
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 * 
 *
 * REVISION HISTORY:
 *    Jul 31, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void notifyGS1560aVidStd ( void )
{   
    if ( !deserialProbe.field.vidstd )
        return;
        
    deserialEvent.field.vidstd = TRUE;
    osSignal(probeid);  
}

/*****************************************************************************
 * NAME:       notifyCdEqualizeEvent
 *
 * SYNOPSYS:
 *    void notifyCdEqualizeEvent ( void )
 *
 * DESCRIPTION:
 *    This function will allow probe to know that carrier detect change found
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 * 
 *
 * REVISION HISTORY:
 *    Jul 31, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void notifyCdEqualizeEvent( void )
{
    if ( !deserialProbe.field.cdequalize )
        return;
        
    deserialEvent.field.cdequalize = TRUE;
    osSignal(probeid);  
}

/*****************************************************************************
 * NAME:       setGS1532Probe0
 *
 * SYNOPSYS:
 *    void setGS1532Probe0 ( int selection )
 *
 * DESCRIPTION:
 *    This function will turn on monitoring for the selected point in the fpga
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 * 
 *
 * REVISION HISTORY:
 *    Jul 31, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void setGS1532Probe0 ( int selection )
{   
    serialProbe.value = (uint16) selection;            // save list of settings

    if ( serialProbe.field.vidstd )
        startOneShot(&serialmsg, notifyGS1532VidStd, PROBETIMOUT_VIDSTD);
}


/*****************************************************************************
 * NAME:      int getGS1532Probe0 
 *
 * SYNOPSYS:
 *    int int getGS1532Probe0 ( void ) 
 *
 * DESCRIPTION:
 *    This function will return monitoring points for the selected point in the fpga
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 * 
 *
 * REVISION HISTORY:
 *    Jul 31, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
int getGS1532Probe0 ( void )
{
    return( serialProbe.value );
}
/*****************************************************************************
 * NAME:       notifyGS1532VidStd
 *
 * SYNOPSYS:
 *    void notifyGS1532VidStd ( void )
 *
 * DESCRIPTION:
 *    This function will allow probe to know that lock event should be reported
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 * 
 *
 * REVISION HISTORY:
 *    Jul 31, 2006, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void notifyGS1532VidStd ( void )
{   
    if ( !serialProbe.field.vidstd )
        return;
        
    serialEvent.field.vidstd = TRUE;
    osSignal(probeid);  
}


/*****************************************************************************
 * NAME:       initProbe
 *
 * SYNOPSYS:
 *    void initProbe( uint8 taskid ) 
 *
 * DESCRIPTION:
 *    This function will set up for test point monitoring
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Aug 25, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void initProbe( uint8 taskid ) 
{
   probeid = taskid;
}

/*****************************************************************************
 * NAME:       probeTask
 *
 * SYNOPSYS:
 *    void probeTask( void ) 
 *
 * DESCRIPTION:
 *    This function is the task running test point monitoring
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Aug 25, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void probeTask( void ) 
{
    testname    name;

    // normally, let task handler do watchdog kick when idling
    // however, this task handles potentially fatal interrupts related to error probes that may be in runaway mode
    WDR();
   
    // continue only if there is a request to actually monitor deserializer test points
    // re-enable legit interrupts that were off while we processed previous interrupt
    if ( deserialProbe.value )
    {       
        probeGS1560aErrors();
        probeGS1560aLock();
        probeGS1560aVidStd();
        probeCarrierDetect();
    
        handleDeserialProbeInterrupts();
    }         

    // continue only if there is a request to actually monitor serializer test points
    if ( serialProbe.value )
    {       
        probeGS1532VidStd(); 
    }
     
    // continue only if there is a request to actually monitor fpga test points and fields
    // re-enable legit interrupts that were off while we processed previous interrupt
    for( name = 0; name < TESTNAMEMAX; name++ )
        if ( fpgaProbeList[name].type.settings )
        {
            probeFpgaPoints( name );    
            handleFpgaProbeInterrupts( name );
        }   
}
  
/*****************************************************************************
 * NAME:       handleDeserialProbeInterrupt
 *
 * SYNOPSYS:
 *    void void handleDeserialProbeInterrupts( void )  
 *
 * DESCRIPTION:
 *    This function enables or disables interrupts from for each probe point
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Aug 25, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void handleDeserialProbeInterrupts( void )  
{
    s_interrupt      enable;

    // if probe is enabled and there are no outstanding events to process, re-enable interrupt
    if ( deserialProbe.field.errors ^ deserialEvent.field.errors )
        enable.source.deserrors  = TRUE;
    if ( deserialProbe.field.cdequalize ^ deserialEvent.field.cdequalize )
        enable.source.cdequalize = TRUE;
    if ( deserialProbe.field.lock ^ deserialEvent.field.lock )
        enable.source.des0lock   = TRUE;

    enableFpgaInterrupt( enable );
}

/*****************************************************************************
 * NAME:       handleFpgaProbeInterrupt
 *
 * SYNOPSYS:
 *    void  handleFpgaProbeInterrupt( void )  
 *
 * DESCRIPTION:
 *    This function enables or disables interrupts from for each probe point
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Aug 25, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void handleFpgaProbeInterrupts( testname name )
{ 
    s_testpoint mask;
    
    mask.type.settings = (fpgaProbeList[name].type.settings ^ fpgaProbeEvents[name].type.settings);

    enableTestPointInterrupt(name, mask );
}

/*****************************************************************************
 * NAME:       enableProbeInterrupts
 *
 * SYNOPSYS:
 *    void enableProbeInterrupts( void )  
 *
 * DESCRIPTION:
 *    This function enables or disables interrupts from for each probe point
 *    but should only be called when fpga is ready
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Aug 25, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void enableProbeInterrupts( void )  
{
    testname    name;
    
    if (!isFpgaReady())
        return;
        
    handleprobeints = TRUE;
    
    handleDeserialProbeInterrupts(  );

    for( name = 0; name < TESTNAMEMAX; name++ )
        handleFpgaProbeInterrupts( name );
}
  
#endif   // #ifdef  __PROBE_INCLUDE_