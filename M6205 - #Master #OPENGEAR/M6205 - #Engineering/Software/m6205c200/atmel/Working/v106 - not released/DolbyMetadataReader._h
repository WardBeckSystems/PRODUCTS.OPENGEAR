#ifndef __DOLBYMETADATAREADER_H
#define __DOLBYMETADATAREADER_H

#define RECEIVE_BUFFER1		 207
#define RECEIVE_BUFFER_SIZE1 RECEIVE_BUFFER1+1

#define RECEIVE_BUFFER2		 124
#define RECEIVE_BUFFER_SIZE2 RECEIVE_BUFFER2+1

#define DOLBYE_COMPLETE_METADATA_DATA_SEGMENT 			1
#define DOLBYE_ESSENTIAL_METADATA_DATA_SEGMENT 	 	 	2
#define DOLBY_DIGITAL_COMPLETE_PROGRAM_METADATA_XBSI	3
#define DOLBY_DIGITAL_ESSENTIAL_PROGRAM_METADATA_XBSI	4
#define DOLBY_DIGITAL_COMPLETE_PROGRAM_METADATA_BSI		5
#define DOLBY_DIGITAL_ESSENTIAL_PROGRAM_METADATA_BSI	6

#define METADATA_SEGMENTS								6

//#define UART0_READ_DOLBY

extern unsigned char METADATA1_data_buffer[RECEIVE_BUFFER_SIZE1];
extern unsigned char METADATA2_data_buffer[RECEIVE_BUFFER_SIZE2];
extern unsigned char frame_sync1_received, frame_sync2_received;
extern unsigned char frame_sync1, frame_sync2;
extern unsigned char buffer1_full, buffer2_full;
extern unsigned int  receive_in1;
extern unsigned int  receive_in2;

extern unsigned char revision_id;
extern unsigned char originator_id;
extern unsigned int originator_address;
extern unsigned int metadata_frame_count;
extern unsigned char data_segment_id[METADATA_SEGMENTS];
extern unsigned char data_segment_size;
extern unsigned long SMPTE_time_code_LSB, SMPTE_time_code_MSB;
extern unsigned char data_segment_unused_bits;
extern unsigned char data_segment_checksum;
extern unsigned int sample_offset;
		
typedef struct dolby_e_metadata_parameters {
		unsigned char program_config;
		unsigned char frame_rate;
#ifdef ALL_DATA
		unsigned int  pitch_shift;
		unsigned char SMPTE_byte0;
		unsigned char SMPTE_byte1;
		unsigned char SMPTE_byte2;
		unsigned char SMPTE_byte3;
		unsigned char SMPTE_byte4;
		unsigned char SMPTE_byte5;
		unsigned char SMPTE_byte6;
		unsigned char SMPTE_byte7;
#endif		
		unsigned char data_segment_unused_bits;
		unsigned char calculated_checksum;
		unsigned char data_segment_checksum;
		} ;

typedef struct dolby_ac3_metadata_parameters {
		unsigned char ac3_program_id;
		unsigned char ac3_datarate;
		unsigned char ac3_bsmod;
		unsigned char ac3_acmod;
		unsigned char ac3_cmixlev;
		unsigned char ac3_surmixlev;
		unsigned char ac3_dsurmod;
		unsigned char ac3_lfeon;
		unsigned char ac3_dialnorm;
		unsigned char ac3_langcode;
		unsigned char ac3_langcod;
		unsigned char ac3_audprodie;
		unsigned char ac3_mixlevel;
		unsigned char ac3_roomtyp;
		unsigned char ac3_copyrightb;
		unsigned char ac3_origbs;
#ifdef ALL_DATA
		unsigned char ac3_timecod1e;
  		unsigned int ac3_timecod1;
  		unsigned char ac3_timecod2e;
  		unsigned int ac3_timecod2;
#endif
  		unsigned char ac3_xbsi1e;
		unsigned char ac3_dmixmod;
		unsigned char ac3_ltrtcmixlev;
		unsigned char ac3_ltrtsurmixlev;
		unsigned char ac3_lorocmixlev;
		unsigned char ac3_lorosurmixlev;
#ifdef ALL_DATA
		unsigned char ac3_xbsi2e;
		unsigned char ac3_dsurexmod;
		unsigned char ac3_dheadphonmod;
		unsigned char ac3_adconvtyp;
		unsigned char ac3_hpfon;
		unsigned char ac3_xbsi2;
		unsigned char ac3_encinfo;
		unsigned char ac3_bwlpfon;
		unsigned char ac3_lfelpfon;
		unsigned char ac3_sur90on;
		unsigned char ac3_suratton;
		unsigned char ac3_rfpremphon;
#endif		
		unsigned char ac3_compre;
		unsigned char ac3_compr1;
		unsigned char ac3_compr2;
		unsigned char ac3_dynrnge;
		unsigned char ac3_dynrng1;
		unsigned char ac3_dynrng2;
		unsigned char ac3_dynrng3;
		unsigned char ac3_dynrng4;
		unsigned char ac3_dynrng5;
		unsigned char ac3_dynrng6;
		unsigned char ac3_dynrng7;
		unsigned char ac3_dynrng8;
		unsigned char ac3_addbsie;
				
		unsigned char data_segment_unused_bits;
		unsigned char calculated_checksum;
		unsigned char data_segment_checksum;
		} ;

typedef struct {
		unsigned b0 : 8, b1 : 8, b2 : 8, b3 : 8;
		} word_bytes;

extern struct word_bytes metadata1[METADATA_SEGMENTS];
extern struct dolby_e_metadata_parameters dolby_e_segments[METADATA_SEGMENTS];
extern struct dolby_ac3_metadata_parameters dolby_ac3_segments[METADATA_SEGMENTS];

extern unsigned char PROCESS_METADATA_FRAME(unsigned char *data_buffer, unsigned char buffer_status);
extern unsigned char Data_Segment_Checksum(unsigned char *data_buffer2);
extern void Sync_Segment(unsigned char *data_buffer3);

struct dolby_e_metadata_parameters Dolby_E_Complete_Metadata_Data_Segment(unsigned char *data_buffer1, struct dolby_e_metadata_parameters data_array);
struct dolby_e_metadata_parameters Dolby_E_Essential_Metadata_Data_Segment(unsigned char *data_buffer1, struct dolby_e_metadata_parameters data_array);
struct dolby_ac3_metadata_parameters Dolby_Digital_Complete_Program_Metadata_BSI(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array);
struct dolby_ac3_metadata_parameters Dolby_Digital_Complete_Program_Metadata_XBSI(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array);
struct dolby_ac3_metadata_parameters Dolby_Digital_Essential_Program_Metadata(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array);

#endif
