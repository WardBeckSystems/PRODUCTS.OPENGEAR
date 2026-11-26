/*******************************************************************************
 * FILENAME:
 *    portcli.c
 *
 * PROJECT:
 *    openGear CAN demo
 *
 * FILE DESCRIPTION:
 *    I/O Port access via command-line interface.
 *
 * REVISION HISTORY:
 *    Glenn Greig (18 August 2010)
 *        Created.
 *
 ******************************************************************************/
 
#ifndef __PORTCLI_H
#define __PORTCLI_H

/** read or write an I/O port */
void cliRWPort(int argc, char* argv[]);

/** read value and direction for all I/O ports */
void cliAllPorts(int argc, char* argv[]);

/** read or write an individual I/O pin */
void cliRWPin(int argc, char* argv[]);

#endif 
