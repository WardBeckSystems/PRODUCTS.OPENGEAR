// Filename: strutil.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:48 $                            
//                                                                          
// Description:
//      Defines a set of string utilities.
//      Useful for command interface, etc.


#include <ctype.h>

#include "common/strutil.h"

#define CH_QUOTE  '\"'
#define CH_RETURN '\n'

/** remove white space from the start and end of a string */
/*Ali-Rem Start char* strtrim(char* source)
{
  char* src = source;
  char* dest = source;

  // find the first non-space character
  while (isspace(*src))
    src++;

  // and shift the string to the left
  while (*src)
    *dest++ = *src++;

  *dest = 0;

  // zero out trailing spaces
  while (--dest >= source && isspace(*dest))
    *dest = 0;

  return source;
} //Ali-Rem End */

/**
 * parse a string into an array of tokens
 * returns the number of tokens found
 */
int strparse(char* source, char** tokens, int maxTokens)
{
  char* p = source;
  int numTokens = 0;

  if (!source || !tokens)
    return 0;

  while (*p != 0 && *p != CH_RETURN && numTokens < maxTokens)
  {
    // skip leading white space
    while (*p != 0 && isspace(*p))
      p++;

    // keep a quoted passage together
    if (*p == CH_QUOTE)
    {
      p++;

      // start of token
      if (*p)
      {
        tokens[numTokens] = p;
        numTokens++;
      }

      // find end of token
      while (*p != 0 && *p != CH_QUOTE && *p != CH_RETURN)
        p++;
    }

    // unquoted tokens are separated on white space
    else
    {
      // start of token
      if (*p)
      {
        tokens[numTokens] = p;
        numTokens++;
      }

      // find end of token
      while (*p != 0 && !isspace(*p))
        p++;
    }

    // zero-terminate the token
    if (*p)
    {
      *p = 0;
      p++;
    }
  }
  return numTokens;
}

/** reverse the logic on strcmp to make a match true */
/*Ali-Rem start int strequal(char* str1, char* str2)
{
  return !strcmp(str1, str2);
} //Ali-Rem End */

