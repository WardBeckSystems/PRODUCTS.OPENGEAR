// Filename: platform.c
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
#include <stdio.h>
#include <stdlib.h>

#include "platform/platform.h"
#include "platform/gs1560a.h"
#include "platform/gs1532.h"
#include "platform/s2p_lib.h"

#include "common/errlog.h"
#include "common/hexio.h"
#include "params/oids.h"
#include "framework/parman.h"

/*** CONSTANT DEFINITIONS     ***/

/*** TYPES DEFINITIONS        ***/
typedef struct
{
    uint16  deserial    : 1;        // b[0]
    uint16  serial      : 1;        // b[1]
    uint16              :14;        // reserved
} componentprobe;

/*** VARIABLE DECLARATIONS    ***/   
s_testpoint fpgaProbeList[TESTNAMEMAX] = 
{ 0, 0, 0, 0, 0, 0 };

componentprobe componentProbe = { FALSE, FALSE };
                    
/*** FUNCTION PROTOTYPES      ***/
void reportGS1560aProbe( uint8 chan );
void reportGS1532Probe ( uint8 chan );
void reportFpgaProbe ( testname name );   

/*** FUNCTIONS ***/
void setfpgaprobes(int argc, char* argv[])
{
   int value;
   
   if (argc < 2)
   {
        errlog(LOG_DEBUG, "\n\rusage:  fp testpoint [mask(0xfff)] \n");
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
   
   errlog(LOG_DEBUG, "probe is %x\n", value);
}

void reportfpgaprobes(int argc, char* argv[])
{
   int value;
   
   if (argc == 1)
   {
        errlog(LOG_DEBUG, "\n\rusage:  fp testpoint(0-5) \n");
        return;
   }   

   reportFpgaProbe( atoi(argv[1]) );
}

void setdeserialprobe(int argc, char* argv[])
{
   if ( argc == 1 )
        errlog(LOG_DEBUG, "\n\rusage:  desp  [off/on(0|1)] \n");
   else
   {
       setGS1560aProbe0(atoi(argv[1]));
       reportParamValue(OID_GS1560APROBE0);
   }
   
   errlog(LOG_DEBUG, "deserializer probe is %d\n", getGS1560aProbe0());
}

void reportdeserialprobe(int argc, char* argv[])
{
   if ( argc == 1 )
        errlog(LOG_DEBUG, "\n\rusage:  desr  [device(0|1)] \n");
   else
   {
       reportGS1560aProbe(atoi(argv[1]));
   }
}


void setserialprobe(int argc, char* argv[])
{
   if ( argc == 1 )
        errlog(LOG_DEBUG, "\n\rusage:  serp  [off/on(0|1)] \n");
   else
   {
       setGS1532Probe0(atoi(argv[1]));
       reportParamValue(OID_GS1532PROBE0);
   }
   
   errlog(LOG_DEBUG, "serializer probe is %d\n", getGS1532Probe0());
}

void reportserialprobe(int argc, char* argv[])
{
   if ( argc == 1 )
        errlog(LOG_DEBUG, "\n\rusage:  serr  [device(0|1)] \n");
   else
   {
       reportGS1532Probe(atoi(argv[1]));
   }
}

void do_desreset(int argc, char* argv[])
{
   if (argc < 2)
   {
        errlog(LOG_DEBUG, "\n\rusage:  desrst [device(0|1)]\n");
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
        errlog(LOG_DEBUG, "\n\rusage:  serrst [device(0|1)]\n");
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


void do_cgreset(int argc, char* argv[])
{
   if (argc < 2)
   {
        errlog(LOG_DEBUG, "\n\rusage:  cgrst [device(0|1)]\n");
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
 * NAME:       verifyGS1560aProbe
 *
 * SYNOPSYS:
 *    boolean verifyGS1560aProbe ( void )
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
boolean verifyGS1560aProbe ( void )
{
    static  uint16      dessav;
            uint16      data;
            s_interrupt fpgaint;
            
    if ( !componentProbe.deserial )
        return( FALSE );

    fpgaint.value = readFpgaInterruptFlags();
    gs1560a_Read( 0, DES_VIDEO_STANDARD, &data);
    
    if ( fpgaint.source.cg0lock  || (data != dessav))   
    {
        dessav = data;
        fpgaint.value = 0;
        fpgaint.source.cg0lock = TRUE;
        ackFpgaInterrupt( fpgaint.value );

        reportGS1560aProbe(0);
    }
    
    return( TRUE );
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
    
    if ( fpgaint.source.cg0lock )
        errlog(LOG_DEBUG, "Deser0 pin Locked\n");
    else
        errlog(LOG_DEBUG, "Deser0 pin Unlocked\n");
        

    gs1560a_Read( chan, DES_VIDEO_STANDARD, &data);

    errlog(LOG_DEBUG, "     VidStd(04) 0x%4x \n", data );
    gs1532_Read( chan, DES_RASTER_STUCTURE1, &data);
    errlog(LOG_DEBUG, "     WPAL(0E)   %6d\n", data);
    gs1532_Read( chan, DES_RASTER_STUCTURE2, &data);
    errlog(LOG_DEBUG, "     WPTL(0F)   %6d\n", data);
    gs1532_Read( chan, DES_RASTER_STUCTURE3, &data);
    errlog(LOG_DEBUG, "     TLPF(10)   %6d\n", data);
    gs1532_Read( chan, DES_RASTER_STUCTURE4, &data);
    errlog(LOG_DEBUG, "     ALPF(11)   %6d\n", data);    
}

/*****************************************************************************
 * NAME:       verifyGS1532Probe
 *
 * SYNOPSYS:
 *    boolean verifyGS1532Probe ( void )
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
boolean verifyGS1532Probe ( void )
{
    static  uint16      sersav;  
            uint16      data;
            
    if ( !componentProbe.serial )
        return( FALSE );

    gs1532_Read( 0, SER_VIDEO_STANDARD, &data);
    
    if ( data != sersav )
    { 
        sersav = data;

        reportGS1532Probe(0);

    }    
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
 * NAME:      verifyFpgaProbe
 *
 * SYNOPSYS:
 *    boolean verifyFpgaProbe ( testname name )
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
boolean verifyFpgaProbe ( testname name )
{
    s_testpoint changes;
    uint16      data;
    const char *namestr;
    
    // continue only if there is a request to actually monitor this point and it's fields.
    if ( !fpgaProbeList[name].type.settings )
        return(FALSE);
        
    changes = getTestPointInterruptStatus(name);
    
    // get next if nothing to report yet
    if ( !changes.value )           
        return( FALSE );
        
    namestr = getTestPointName(name);
  
    if ( fpgaProbeList[name].fpga.vertical && changes.fpga.vertical  )  
    {  
        data = getTestPointValue(name, TESTFIELD_VTOTAL);               
        errlog(LOG_DEBUG, "%S: V Total  %6d \n", namestr, data );
    }                                             
    if ( fpgaProbeList[name].fpga.horizontal && changes.fpga.horizontal  )  
    {  
        data = getTestPointValue(name, TESTFIELD_HTOTAL);               
        errlog(LOG_DEBUG, "%S: H Total  %6d \n", namestr, data );
    }                  
    if ( fpgaProbeList[name].fpga.f1start && changes.fpga.f1start  )  
    {  
        data = getTestPointValue(name, TESTFIELD_F1START);               
        errlog(LOG_DEBUG, "%S: F1 Start %6d \n", namestr, data );
    }                  
    if ( fpgaProbeList[name].fpga.f2start && changes.fpga.f2start  )  
    {  
        data = getTestPointValue(name, TESTFIELD_F2START);              
        errlog(LOG_DEBUG, "%S: F2 Start %6d \n", namestr, data );
    }                  
    if ( fpgaProbeList[name].fpga.f1vsav && changes.fpga.f1vsav  )  
    {  
        data = getTestPointValue(name, TESTFIELD_F1VSAV);               
        errlog(LOG_DEBUG, "%S: F1 V SAV %6d \n", namestr, data );
    }                  
    if ( fpgaProbeList[name].fpga.f1veav && changes.fpga.f1veav  )  
    {  
        data = getTestPointValue(name, TESTFIELD_F1VEAV);               
        errlog(LOG_DEBUG, "%S: F1 V EAV %6d \n", namestr, data );
    }                  
    if ( fpgaProbeList[name].fpga.f2vsav && changes.fpga.f2vsav  )  
    {  
        data = getTestPointValue(name, TESTFIELD_F2VSAV);               
        errlog(LOG_DEBUG, "%S: F2 V SAV %6d \n", namestr, data );
    }                  
    if ( fpgaProbeList[name].fpga.f2veav && changes.fpga.f2veav  )  
    {  
        data = getTestPointValue(name, TESTFIELD_F2VEAV);               
        errlog(LOG_DEBUG, "%S: F2 V EAV %6d \n", namestr, data );
    }                  
    if ( fpgaProbeList[name].fpga.hsav && changes.fpga.hsav  )  
    {  
        data = getTestPointValue(name, TESTFIELD_HSAV);               
        errlog(LOG_DEBUG, "%S: H SAV    %6d \n", namestr, data );
    }                  
    if ( fpgaProbeList[name].fpga.heav && changes.fpga.heav  )  
    {  
        data = getTestPointValue(name, TESTFIELD_HEAV);               
        errlog(LOG_DEBUG, "%S: H EAV    %6d \n", namestr, data );
    }                  
    if ( fpgaProbeList[name].fpga.checksum && changes.fpga.checksum  )  
    {  
        data = getTestPointValue(name, TESTFIELD_CHECKSUM);               
        errlog(LOG_DEBUG, "%S: Checksum 0x%4x \n", namestr, data );
    }  
    
    clearTestPointInterruptStatus( name, changes );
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
}
void setFpgaProbe1 ( int selection )
{   
    fpgaProbeList[1].type.settings = selection;            // save list of settings and name
}
void setFpgaProbe2 ( int selection )
{   
    fpgaProbeList[2].type.settings = selection;            // save list of settings and name
}
void setFpgaProbe3 ( int selection )
{   
    fpgaProbeList[3].type.settings = selection;            // save list of settings and name
}
void setFpgaProbe4 ( int selection )
{   
    fpgaProbeList[4].type.settings = selection;            // save list of settings and name
}
void setFpgaProbe5 ( int selection )
{   
    fpgaProbeList[5].type.settings = selection;            // save list of settings and name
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
    if ( selection )
        componentProbe.deserial = TRUE;            // save list of settings
    else
        componentProbe.deserial = FALSE;       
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
    if ( componentProbe.deserial )
        return( TRUE );
    else
        return( FALSE );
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
    if ( selection )
        componentProbe.serial = TRUE;            // save list of settings
    else
        componentProbe.serial = FALSE;       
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
    if ( componentProbe.serial )
        return( TRUE );
    else
        return( FALSE );
}


