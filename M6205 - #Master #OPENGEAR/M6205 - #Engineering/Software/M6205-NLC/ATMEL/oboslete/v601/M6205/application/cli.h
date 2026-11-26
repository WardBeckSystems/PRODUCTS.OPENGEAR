/*******************************************************************************
 * FILENAME:
 *    cli.h
 *
 * PROJECT:
 *    openGear CAN demo
 *
 * FILE DESCRIPTION:
 *    Command-line interface.
 *
 * REVISION HISTORY:
 *    Glenn Greig (18 August 2010)
 *        Created.
 *
 ******************************************************************************/
 
#ifndef __CLI_H
#define __CLI_H

/** initialize the command line interface */
void  initCli(void);

/** Display the product name, software version and date stamp */
void showVersion(int argc, char* argv[]);

#endif
