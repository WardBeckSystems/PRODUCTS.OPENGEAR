#line 55 "C:\iccv7avr\include\macros.h"
void _StackCheck(void);
void _StackOverflowed(char);

#line 8 "H:\ICCAVRLibrary\eeprom.h"
extern void EEPROM_initialization(void);
extern void SAVE_DATA(unsigned char address1, unsigned char data1);
extern unsigned char READ_BOARD_ISSUE(unsigned char address);

#line 52 "H:\ICCAVRLibrary\altera.h"
extern unsigned char read_data(void); 
extern unsigned char read_data1(void); 
extern unsigned char read_data2(void); 
extern void write_data(unsigned char data_out);
extern void ALTERA_RESET(unsigned int delay);
extern void ALTERA_read_write(void);
extern void ALTERA_SORT(void);
extern unsigned char ALTERA_BUFFER_out[80], ALTERA_BUFFER_in[80];

extern unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
extern unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
extern unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;

#line 10 "H:\ICCAVRLibrary\sharc.h"
extern unsigned char clocks_stable;
extern unsigned char dsp_sync_detected;
extern unsigned char dsp_sync_detector_disable;

extern void init_SHARC(void);
extern void SHARC_RESET(unsigned int delay);
extern void DSP_SYNC_DETECTOR(void);

#line 4 "H:\ICCAVRLibrary\spi.h"
extern void spi_init(void);

#line 15 "H:\ICCAVRLibrary\uart0.h"
extern unsigned char uart_rx_data0, uart_tx_data0;
extern unsigned char uart_sort_data0, uart_new_data_sorted0;
extern unsigned char uart_rx_buffer0[255+1];
extern unsigned char uart_rx_index0, uart_tx_index0;
extern unsigned char uart_received0;

extern void uart0_init(void);
extern void UART0_disable(void);
extern void UART0_enable(void);
extern unsigned char UART0_receive(void);
extern void UART0_RX_RESET(void);
extern void UART0_transmit(unsigned char data);

#line 63 "H:\ICCAVRLibrary\gennum.h"
extern unsigned char lock59, sd_hd, sdi_format;
extern unsigned int gs1531_video_standard;
extern unsigned char gs1559_video_standard;
extern unsigned char gs1559_interlace_progressive;
extern unsigned char gs1559_locked;

extern void READ_GS1560_STATUS(void);
extern void PROCESS_SDI_LOCK_STATUS(void);
extern void PROCESS_HD_SD_CONTROL(void);
extern void READ_GS1559_STATUS(void);
extern void PROCESS_SDI_LOCK_STATUS(void);
extern void PROCESS_HD_SD_CONTROL(void);
extern void GS1531_WRITE(unsigned int address, unsigned int data);
extern void GS1559_WRITE(unsigned int address, unsigned int data);
extern unsigned char GS1559_READ(unsigned int address);
extern unsigned char GS1531_READ(unsigned int address);
extern void GS1531_READ_REGISTER(void);
extern void GS1559_READ_REGISTER(void);
extern void GS1559_WRITE_REGISTER(void);

extern unsigned char CD;

#line 143 "H:\ICCAVRLibrary\common.h"
extern void wait(int time);
extern unsigned char INVERT_DATA(unsigned char data);
extern unsigned char MIRROR(unsigned char data);

#line 57 "H:\ICCAVRLibrary\AlteraActiveSerialDriver\as.h"
void asProgram( const char alteraConfigData[]);
void asMain(void);
void asInit(void);

void asProgramStart(void);
void asBulkErase( void );
void asProg( char alteraConfigData[], int pageCount, int bytesPerPage );
void asProgramDone(void);
void asProgramByteMsb( int one_byte );
void asProgramByteLsb( int one_byte );
void asReadByteMsb( int *one_byte );
void asReadByteLsb( int *one_byte );
void asLsbToMsb( int *in_byte, int *out_byte);
void sendConfigData(long int file_size );
void asPageProgramStart(void);
unsigned char asVerify(char alteraConfigData[], int pageNumber, int pageSize );


#line 20 "H:\ICCAVRLibrary\AT90CAN128Driver\AT90CAN128Driver.h"
void atmelWrite(volatile unsigned char *port, int pin, int data );
int atmelReadPin(volatile unsigned char *port, int pin);
void atmelIOPortInit(volatile unsigned char *setPort, int setPin, volatile unsigned char *setDDR, int setDirection, int setPullDirection);

#line 38 "H:\ICCAVRLibrary\AlteraActiveSerialDriver\as.c"
void asMain()
{






 asInit();
 asProgramStart();
 asBulkErase();
 asPageProgramStart();











































}











void asPageProgramStart()
{

 atmelWrite( &NCSPORT, NCSPIN, 0 );
 asProgramByteMsb( 0x06 );
 atmelWrite( &NCSPORT, NCSPIN, 1 );

}













































void asInit()
{

 atmelIOPortInit(&DCLKPORT, DCLKPIN, &DCLKDDR, 1, 0);
 atmelIOPortInit(&NCONFIGPORT, NCONFIGPIN, &NCONFIGDDR, 1, 0);
 atmelIOPortInit(&CONFDONEPORT, CONFDONEPIN, &CONFDONEDDR, 0, 1);
 atmelIOPortInit(&NSTATUSPORT, NSTATUSPIN,&NSTATUSDDR, 0, 1);
 atmelIOPortInit(&NCSPORT, NCSPIN, &NCSDDR, 1, 0);
 atmelIOPortInit(&NCEPORT, NCEPIN, &NCEDDR, 1, 0);
 atmelIOPortInit(&ASDIPORT, ASDIPIN, &ASDIDDR, 1, 0);
 atmelIOPortInit(&DATAOUTPORT, DATAOUTPIN, &DATAOUTDDR, 0, 0);




}











void asProgramStart(void)
{

 atmelWrite( &NCONFIGPORT, NCONFIGPIN, 0 );


 atmelWrite( &NCEPORT, NCEPIN, 1 );


 atmelWrite( &NCSPORT, NCSPIN, 1 );
}











void asProgramDone(void)
{


 atmelIOPortInit(&NCSPORT, NCSPIN, &NCSDDR, 0, 1);


 atmelIOPortInit(&DCLKPORT, DCLKPIN, &DCLKDDR, 0, 1);
 atmelIOPortInit(&ASDIPORT, ASDIPIN, &ASDIDDR, 0, 1);


 atmelWrite( &NCEPORT, NCEPIN, 0 );





 atmelIOPortInit(&NCONFIGPORT, NCONFIGPIN, &NCONFIGDDR, 0, 1);



}
















void asProg( char alteraConfigData[], int pageCount, int bytesPerPage )
{
 int page = 0;
 int one_byte = 0;
 long int EPCS_Address =0;
 int StatusReg =0;
 int i,j; 
 int status = 0;
 int bal_byte = 0;
 int byte_per_page = 256;
 int bit=0;
 long int arrayCounter = 0;

 atmelWrite( &NCSPORT, NCSPIN, 1 ); 
 atmelWrite( &NCSPORT, NCSPIN, 0 );
 asProgramByteMsb( 0x06 );
 atmelWrite( &NCSPORT, NCSPIN, 1 );
 atmelWrite( &NCSPORT, NCSPIN, 0 );


 asProgramByteMsb( 0x02 ); 
 EPCS_Address = ((long int)pageCount)*256;
 asProgramByteMsb( ((EPCS_Address & 0xFF0000)>>16));
 asProgramByteMsb( ((EPCS_Address & 0x00FF00)>>8) );
 asProgramByteMsb( EPCS_Address & 0xFF);


 for(j=0; j<bytesPerPage; j++)
 {

 asm("wdr");

 bit = alteraConfigData[j];
 bit = bit & 0x1;


 DCLKPORT &= ~DCLKPIN;

 if (bit == 1)
 {
 ASDIPORT |= ASDIPIN;
 }
 else
 {
 ASDIPORT &= ~ASDIPIN;
 }
 DCLKPORT |= DCLKPIN;


 bit = alteraConfigData[j] >> 1;
 bit = bit & 0x1;


 DCLKPORT &= ~DCLKPIN;

 if (bit == 1)
 {
 ASDIPORT |= ASDIPIN;
 }
 else
 {
 ASDIPORT &= ~ASDIPIN;
 }
 DCLKPORT |= DCLKPIN;


 bit = alteraConfigData[j] >> 2;
 bit = bit & 0x1;


 DCLKPORT &= ~DCLKPIN;

 if (bit == 1)
 {
 ASDIPORT |= ASDIPIN;
 }
 else
 {
 ASDIPORT &= ~ASDIPIN;
 }
 DCLKPORT |= DCLKPIN;


 bit = alteraConfigData[j] >> 3;
 bit = bit & 0x1;


 DCLKPORT &= ~DCLKPIN;

 if (bit == 1)
 {
 ASDIPORT |= ASDIPIN;
 }
 else
 {
 ASDIPORT &= ~ASDIPIN;
 }
 DCLKPORT |= DCLKPIN;


 bit = alteraConfigData[j] >> 4;
 bit = bit & 0x1;


 DCLKPORT &= ~DCLKPIN;

 if (bit == 1)
 {
 ASDIPORT |= ASDIPIN;
 }
 else
 {
 ASDIPORT &= ~ASDIPIN;
 }
 DCLKPORT |= DCLKPIN;


 bit = alteraConfigData[j] >> 5;
 bit = bit & 0x1;


 DCLKPORT &= ~DCLKPIN;

 if (bit == 1)
 {
 ASDIPORT |= ASDIPIN;
 }
 else
 {
 ASDIPORT &= ~ASDIPIN;
 }
 DCLKPORT |= DCLKPIN;


 bit = alteraConfigData[j] >> 6;
 bit = bit & 0x1;


 DCLKPORT &= ~DCLKPIN;

 if (bit == 1)
 {
 ASDIPORT |= ASDIPIN;
 }
 else
 {
 ASDIPORT &= ~ASDIPIN;
 }
 DCLKPORT |= DCLKPIN;


 bit = alteraConfigData[j] >> 7;
 bit = bit & 0x1;


 DCLKPORT &= ~DCLKPIN;
 if (bit == 1)
 {
 ASDIPORT |= ASDIPIN;
 }
 else
 {
 ASDIPORT &= ~ASDIPIN;
 }
 DCLKPORT |= DCLKPIN; 


 }


 atmelWrite( &NCSPORT, NCSPIN, 1 );
 atmelWrite( &NCSPORT, NCSPIN, 0 );
 asProgramByteMsb( 0x05 ); 
 asReadByteMsb(&StatusReg);

 while((StatusReg & 0x01))
 {
 asm("wdr");
 asReadByteMsb(&StatusReg);
 }
 atmelWrite( &NCSPORT, NCSPIN, 1 );

}











void asBulkErase(void)
{
 int status =0;
 int StatusReg =0;


 atmelWrite(&NCSPORT, NCSPIN, 0); 
 asProgramByteMsb( 0x06 );
 atmelWrite( &NCSPORT, NCSPIN, 1 );
 atmelWrite( &NCSPORT, NCSPIN, 0 );
 asProgramByteMsb( 0xC7 );
 atmelWrite( &NCSPORT, NCSPIN, 1 );
 atmelWrite( &NCSPORT, NCSPIN, 0 );

 asProgramByteMsb( 0x05 );


 asReadByteMsb(&StatusReg);
 while((StatusReg & 0x01))
 {
 asm("wdr");
 asReadByteMsb(&StatusReg);
 }


 atmelWrite( &NCSPORT, NCSPIN, 1 );




}

















unsigned char asVerify(char alteraConfigData[], int pageNumber, int pageSize )
{

 int status=1;
 int i;
 char stored_byte[256] ={0};
 int one_byte = 0;
 long int EPCS_Address = 0;

 atmelWrite( &NCSPORT, NCSPIN, 0 ); 


 EPCS_Address = ((long int)pageNumber)*256;
 asProgramByteMsb( 0x03 );
 asProgramByteMsb( ((EPCS_Address & 0xFF0000)>>16));
 asProgramByteMsb( ((EPCS_Address & 0x00FF00)>>8) );
 asProgramByteMsb( EPCS_Address & 0xFF);



 for(i=0; i<pageSize; i++)
 {

 asReadByteLsb(&one_byte);
 stored_byte[i]=one_byte;

 if(one_byte != alteraConfigData[i])
 {
 status = 0;
 break;
 }
 asm("wdr");
 }

 atmelWrite( &NCSPORT, NCSPIN, 1 );


 return status;
}














void asProgramByteLsb( int one_byte )
{
 int bit = 0;
 int i = 0;
 int status = 0;


 for ( i = 0; i < 8; i++ )
 {
 bit = one_byte >> i;
 bit = bit & 0x1;


 atmelWrite( &DCLKPORT, DCLKPIN, 0 );
 atmelWrite( &ASDIPORT, ASDIPIN, bit );
 atmelWrite( &DCLKPORT, DCLKPIN, 1 );
 }
}














void asProgramByteMsb( int one_byte )
{
 int status = 0;
 int data_byte = 0;


 asLsbToMsb(&one_byte, &data_byte);


 asProgramByteLsb(data_byte); 
}














void asReadByteLsb( int *one_byte )
{
 int bit = 0;
 int mask = 0x01;
 int i;
 int status = 0;

 *one_byte = 0;


 for ( i = 0; i < 8; i++ )
 {

 atmelWrite( &DCLKPORT, DCLKPIN, 0 );
 atmelWrite( &DCLKPORT, DCLKPIN, 1 );
 bit = atmelReadPin( &DATAOUTPORT, DATAOUTPIN);

 if (bit!=0) 
 *one_byte |= (mask << i); 
 }
}














void asReadByteMsb( int *one_byte )
{
 int status = 0;
 int data_byte = 0;

 asReadByteLsb(&data_byte);


 asLsbToMsb(&data_byte, one_byte);
}














void asLsbToMsb( int *in_byte, int *out_byte)
{
 int mask;
 int i;
 int temp;

 *out_byte = 0x00;


 for ( i = 0; i < 8; i++ )
 { 
 temp = *in_byte >> i;
 mask = 0x80 >> i;

 if(temp & 0x01) 
 {
 *out_byte |= mask;
 }

 }
}


