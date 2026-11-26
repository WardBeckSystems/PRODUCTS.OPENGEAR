//
//
//    audio FIFO 
//      
//     Written by: Thane Brown
//     Date      : Oct 27 2010
//

module audioFIFO
  (
   input wire        reset_n,
   input wire        pclk,
   
   input wire        write,
   input wire [23:0] writeData,
   
   input wire        read,
   output reg [23:0] readData
   );     

   wire [7:0] fillLevel;
   wire [7:0] readAddr;
   wire [7:0] writeAddr;
   wire       readLast;
   wire       writeLast;
   wire       reading;
   wire       writeing;
   
   reg [23:0] mem[7:0];
   
  // assign     reading  = (readLast  && read);
  // assign     writeing = (writeLast && write);
   
   always @(posedge pclk or negedge reset_n) begin   //
      if (reset_n == 0) begin
	 fillLevel[7:0]  <=  8'h01;
	 readAddr[7:0]   <=  8'h00;
	 writeAddr[7:0]  <=  8'h00;
	 readData[23:0]  <= 24'h0000000;
	 readLast   <=  1'b0;
	 writeLast  <=  1'b0;
	 reading    <=  1'b0;
	 writeing   <=  1'b0;	 
      end else begin
	 readLast       <= read;
	 writeLast      <= write;
	 if (read == 1'b1 && readLast == 1'b0) begin
	   reading <= 1'b1;
	 end else begin
	    reading <= 1'b0;
	 end
 	 if (write == 1'b0 && writeLast == 1'b1) begin
	    writeing <= 1'b01;
	 end else begin
	    writeing <= 1'b0;
	 end     
	 
	//if (fillLevel[7:0] > 8'h00) begin
        //   readData[23:0] <= mem[readAddr];
	// end else begin
	//    readData[23:0] <= 24'h1;
	// end
	// if ((read == 1'b1) && (readLast ==1'b0)) begin      // preform read address advance
	//    if (fillLevel[7:0] > 8'h00) begin  // only if not underflowing
	//       readAddr[7:0] <= readAddr[7:0] + 1'b1;
	//    end 
	// end
	//    
	// if ((write == 1'b0) && (writeLast == 1'b1)) begin // preform write
	//    mem[writeAddr] <= writeData;
	//    writeAddr[7:0] <= writeAddr[7:0] + 1'b1;
	// end
	 
//	 if (((read == 1'b1) && (readLast == 1'b0)) && ((write == 1'b0) && (writeLast == 1'b1))) begin   // read and write 
 	   // fillLevel <= fillLevel - 1'b1;
//	    readData[23:0] <= mem[readAddr];
//	    readAddr[7:0]  <= readAddr[7:0] + 1'b1;
	 //	    writeAddr[7:0] <= writeAddr[7:0] + 1'b1;
	 //	    mem[writeAddr] <= writeData;
	 //	 end else begin
	 if (reading == 1'b1) begin
	    fillLevel[7:0] <= fillLevel[7:0] - 1'b1;
	    readAddr[7:0]  <= readAddr[7:0] + 1'b1;
	    readData[23:0] <= mem[readAddr];
	 end
	 
	 
	 if (writeing == 1'b1) begin
	    fillLevel[7:0] <= fillLevel[7:0] + 1'b1;
	    mem[writeAddr] <= writeData;
	    writeAddr[7:0] <= writeAddr[7:0] + 1'b1;
	 end
      end // else: !if(reset_n == 0)
   end // always @ (posedge pclk or negedge reset_n)
endmodule 


