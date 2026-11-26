// Filename: intchoice.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:57 $                            
//                                                                          
// Description:
//      Integer choice constraint.

 
#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "params/intchoice.h"
#include "params/paramdef.h"

/**
 *  find index of value in an array of ints
 *  returns -1 if not found
 */
static int findIndexOf(int val, const NamedChoice *choices, int numChoice)
{
   int ix;
   for (ix = 0; ix < numChoice; ix++)
   {
      if (val == choices[ix].value)
         return ix;
   }
   return -1;
}

/**
 *  checks that value falls within the min/max range
 */
static boolean isValidForIntChoice(IntConstraint *this, int val)
{
   const NamedChoice *choices = (const NamedChoice*) this->cdata; 
   int found = findIndexOf(val, choices, this->length);
   return (found >= 0);
}

/**
 *  adjusts int by the specified value (keeping as valid choice)
 */
static int adjustIntForChoice(IntConstraint *this, int val, int delta)
{
   const NamedChoice *choices = (const NamedChoice*) this->cdata; 
   int numChoice = this->length;
   int found = findIndexOf(val, choices, numChoice);

   if (delta > 0)
      found++;
   else if (delta < 0)
      found--;

   // if we go past the end, wrap
   if (found >= numChoice)
      found = 0;

   if (found < 0)
      found = numChoice - 1;

   return choices[found].value;
}

/**
 *  writes the int to the buffer provided and returns the length
 */
static char* writeChoiceToString(IntConstraint *this, int val, char* buff)
{
   const NamedChoice *choices = (const NamedChoice*) this->cdata; 
   int numChoice = this->length;
   int found = findIndexOf(val, choices, numChoice);

   if (found < 0)
      csprintf(buff, "invalid", val);
   else
      csprintf(buff, "%S", choices[found].name);

   return buff;
}

/**
 *  writes the int to the buffer provided and returns the length
 */
static uint8 encodeIntChoice(IntConstraint *this, char* buff)
{
   const NamedChoice *choices = (const NamedChoice*) this->cdata; 
   int numChoice = this->length;
   int ix;
   int offset;

   buff[0] = CHOICE_CONSTRAINT;
   buff[1] = 0;
   buff[2] = numChoice;
   
   offset = 3;

   for (ix = 0; ix < numChoice; ix++)
   {
      const NamedChoice *choice = &choices[ix];
      int namelen = cstrlen(choice->name) + 1;
      writeUint(choice->value, &buff[offset]);
      offset += 2;
      buff[offset] = namelen;
      offset++;
      cstrcpy(&buff[offset], choice->name);
      offset += namelen;
   }
   
   // write in the total length excluding type and length
   buff[1] = offset - 2;
   return offset;
}

/**
 *  writes the int to the buffer provided and returns the length
 */
static uint8 encodeIntChoicePart(IntConstraint *this, uint16 *frag,
                                 char* buff, uint16 maxlen)
{
   const NamedChoice *choices = (const NamedChoice*) this->cdata; 
   int numChoice = this->length;
   int ix;
   int offset = 0;
   
   if (*frag == 0)
   {
      buff[0] = CHOICE_CONSTRAINT;
      buff[1] = 0;
      buff[2] = numChoice;
      offset += 3;
   }

   for (ix = *frag; ix < numChoice; ix++)
   {
      const NamedChoice *choice = &choices[ix];
      int namelen = cstrlen(choice->name) + 1;
      int choicelen = namelen + 3;
         
      // write the info if there is room
      if (offset + choicelen <= maxlen)
      {
         writeUint(choice->value, &buff[offset]);
         offset += 2;
         buff[offset] = namelen;
         offset++;
         cstrcpy(&buff[offset], choice->name);
         offset += namelen;
      }
      // otherwise end this part
      else
      {
         break;
      }
   }
   
   // on first fragment, write in the total length excluding type and length
   if (*frag == 0)
   {
      buff[1] = offset - 2;
   }
   
   // adjust the fragment value to indicate where we left off
   if (ix < numChoice)
      *frag = ix;
   else
      *frag = 0;
      
   return offset;
}

/**
 *  create an instance of this type for use by all instances of IntChoice.
 */
IntConstraintType intChoiceType =
{
   CHOICE_CONSTRAINT,      // what type of constraint is it
   isValidForIntChoice,    // test if value is OK
   writeChoiceToString,    // write formatted value as a string
   adjustIntForChoice,     // adjust value up or down
   encodeIntChoicePart,    // encode the constraint to a buffer
   encodeIntChoice         // encode the constraint to a buffer
};