long altera_data[20];

long altera_data_out[20]={//first 7 registers
0x0,//			//High side of I2S
0x200000,//<<1,	 //Addr 0	CONTROL 0,Low side of I2S
0x0,			//High side of I2S
0x200104,	 		//Addr 1	CONTROL 1
0x0,			//High side of I2S
0x200280,	 //Addr 2	CONTROL 2
0x0,			//High side of I2S
0x200300,	 		//Addr 3	CONTROL 3
0x0,			//High side of I2S
0x200480,	 	//Addr 4	CONTROL 4	
0x0,			//High side of I2S
0x200584,	 	//Addr 5	SERIAL AUDIO FORMAT
0x0,			//High side of I2S
0x200610,	 //Addr 6	RX ERROR MASK	
0x0,			//High side of I2S
0x208aff,	 //Addr a	rx chan status enable auto inc
0x0,			//High side of I2S
0x210000,	 //read b and c	rx format and rx error
	};	
	
	/*
	-Shifting data on low cycle of I2S mode of serial port.
	-24 bits of data for address, map and data.
	not req'd 262 has left justified-00100000|register|data; must shift left 1 bit for as 8416 is not I2S
	therefore first bit (always 0) is last bit of high side.
	-00100000|rrrrrrrr|dddddddd data format write
	-00100001|rrrrrrrr|dddddddd data format read
		*/

long altera_data_in[20]={//first 7 registers
0x0,		//High side of I2S
0x0,	 	//Addr 0	CONTROL 0,Low side of I2S
0x0,		//High side of I2S
0x0,	 	//Addr 1	CONTROL 1
0x0,		//High side of I2S
0x0,	 	//Addr 2	CONTROL 2
0x0,		//High side of I2S
0x0,	 	//Addr 3	CONTROL 3
0x0,		//High side of I2S
0x0,	 	//Addr 4	CONTROL 4	
0x0,		//High side of I2S
0x0,	 	//Addr 5	SERIAL AUDIO FORMAT
0x0,		//High side of I2S
0x0,	 	//Addr 6	RX ERROR MASK	
0x0,		//High side of I2S
0x00,	 	//Addr 7	INTERRUPT MASK
0x0,
0x0

};		//no audio
	

