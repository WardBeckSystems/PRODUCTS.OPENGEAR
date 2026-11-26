// Filename: calibrate.c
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
//      This controls calibration related parameters common to 


#include <stdio.h>
#include <stdlib.h>

#include "params/oids.h"

#include "common/errlog.h"

#include "platform/fpga_lib.h"
#include "platform/calibrate.h"

#include "framework/parman.h"

typedef struct
{ 
    uint16 action : 1;
    uint16 error  : 1;
    uint16        :14;
} Calibrate;

Calibrate   calibrate = { FALSE, FALSE };

void docalibrate(int argc, char* argv[])
{
   if ( argc == 1 )
        cprintf("\n\rusage:  cal  [off/on(0|1)] \n");
   else
   {
       setCalibrate(atoi(argv[1]));
       reportParamValue(OID_CALIBRATE);
   }
           
   cprintf("Calibration is %d \n", getCalibrate());
}
   
/*****************************************************************************
 * NAME:   nudgeCalibrationDelay
 *
 * SYNOPSYS:
 *    void nudgeCalibrationDelay (uint16 baseline )
 *
 * DESCRIPTION:
 *    This reads delay measure and verifies it against calibrated baseline
 *    for given input/output combination. Adjusts back to baseline.
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (09 Aug 2006)
 *       Created. 
 ****************************************************************************/
void nudgeCalibrationDelay(uint16 baseline) 
{
    uint16 measure = getFpgaVidoutDelayMeasure();
    
    // if in calibration mode, don't adjust dynamically fpga delay measure
    if ( calibrate.action )
        return;
                  
    // too far out for meaningful refinement at this time
    if ( abs( baseline - measure ) > 4 )
    {
        if ( !calibrate.error )
            errlog(LOG_INFO, "fpga delay delta too large: measured %d expected %d\n", measure, baseline);
        calibrate.error = TRUE;
        return;
    }

    if ( calibrate.error )
        errlog(LOG_INFO, "fpga delay delta acceptable: measured %d expected %d\n", measure, baseline);

    calibrate.error = FALSE;

    if ( baseline > measure )
    {
        errlog(LOG_INFO, "Increasing fpga video out delay\n");
        increaseFpgaVidoutDelay();
    }
    else if ( baseline < measure )
    {
        errlog(LOG_INFO, "Decreasing fpga video out delay\n");
        decreaseFpgaVidoutDelay();
    }
}

/*****************************************************************************
 * NAME: getCalibrate
 *
 * SYNOPSYS:
 *    int getCalibrate(void)
 *
 * DESCRIPTION:
 *    This function returns calibration parameter
 *
 * PARAMETERS:  none 
 *
 * OUTPUTS: int
 * FALSE - calibration off
 * TRUE  - calibration on
 *
 * REVISION HISTORY:
 *    Scot Browne (09 Aug 2006)
 *        Created.
 ****************************************************************************/ 
int getCalibrate(void)
{
    return calibrate.action;
}

/*****************************************************************************
 * NAME: setCalibrate
 *
 * SYNOPSYS:
 *    void setCalibrate( int selection )
 *
 * DESCRIPTION:
 *    This sets the calibration parameter
 *
 * PARAMETERS:   
 * FALSE - calibration off
 * TRUE  - calibration on
 *
 * OUTPUTS: none
 *
 * REVISION HISTORY:
 *    Scot Browne (09 Aug 2006)
 *        Created.
 ****************************************************************************/ 
void setCalibrate( int selection )
{
    calibrate.action = selection;
}



