// (C) 2001-2012 Altera Corporation. All rights reserved.
// Your use of Altera Corporation's design tools, logic functions and other 
// software and tools, and its AMPP partner logic functions, and any output 
// files any of the foregoing (including device programming or simulation 
// files), and any associated documentation or information are expressly subject 
// to the terms and conditions of the Altera Program License Subscription 
// Agreement, Altera MegaCore Function License Agreement, or other applicable 
// license agreement, including, without limitation, that your use is for the 
// sole purpose of programming logic devices manufactured by Altera and sold by 
// Altera or its authorized distributors.  Please refer to the applicable 
// agreement for further details.


// $Id: //acds/rel/11.1sp2/ip/merlin/altera_tristate_conduit_bridge/altera_tristate_conduit_bridge.sv.terp#1 $
// $Revision: #1 $
// $Date: 2011/11/10 $
// $Author: max $

//Defined Terp Parameters


			    

`timescale 1 ns / 1 ns
  				      
module s4gx230_fpga_bup_tb_fm (
     input  logic clk
    ,input  logic reset
    ,input  logic request
    ,output logic grant
    ,input  logic[ 0 :0 ] tcs_tb_flash_oen
    ,output  wire [ 0 :0 ] tb_flash_oen
    ,input  logic[ 25 :0 ] tcs_tb_fm_address
    ,output  wire [ 25 :0 ] tb_fm_address
    ,input  logic[ 0 :0 ] tcs_tb_maxII_oen
    ,output  wire [ 0 :0 ] tb_maxII_oen
    ,input  logic[ 3 :0 ] tcs_tb_maxII_ben
    ,output  wire [ 3 :0 ] tb_maxII_ben
    ,input  logic[ 0 :0 ] tcs_tb_flash_csn
    ,output  wire [ 0 :0 ] tb_flash_csn
    ,input  logic[ 0 :0 ] tcs_tb_flash_wen
    ,output  wire [ 0 :0 ] tb_flash_wen
    ,input  logic[ 0 :0 ] tcs_tb_maxII_csn
    ,output  wire [ 0 :0 ] tb_maxII_csn
    ,output logic[ 31 :0 ] tcs_tb_fm_data_in
    ,input  logic[ 31 :0 ] tcs_tb_fm_data
    ,input  logic tcs_tb_fm_data_outen
    ,inout  wire [ 31 :0 ]  tb_fm_data
    ,input  logic[ 0 :0 ] tcs_tb_maxII_wen
    ,output  wire [ 0 :0 ] tb_maxII_wen
		     
   );
   reg grant_reg;
   assign grant = grant_reg;
   
   always@(posedge clk) begin
      if(reset)
	grant_reg <= 0;
      else
	grant_reg <= request;      
   end
   


 // ** Output Pin tb_flash_oen 
 
    reg                       tb_flash_oenen_reg;     
  
    always@(posedge clk) begin
	 if( reset ) begin
	   tb_flash_oenen_reg <= 'b0;
	 end
	 else begin
	   tb_flash_oenen_reg <= 'b1;
	 end
     end		     
   
 
    reg [ 0 : 0 ] tb_flash_oen_reg;   

     always@(posedge clk) begin
	 tb_flash_oen_reg   <= tcs_tb_flash_oen[ 0 : 0 ];
      end
          
 
    assign 	tb_flash_oen[ 0 : 0 ] = tb_flash_oenen_reg ? tb_flash_oen_reg : 'z ;
        


 // ** Output Pin tb_fm_address 
 
    reg                       tb_fm_addressen_reg;     
  
    always@(posedge clk) begin
	 if( reset ) begin
	   tb_fm_addressen_reg <= 'b0;
	 end
	 else begin
	   tb_fm_addressen_reg <= 'b1;
	 end
     end		     
   
 
    reg [ 25 : 0 ] tb_fm_address_reg;   

     always@(posedge clk) begin
	 tb_fm_address_reg   <= tcs_tb_fm_address[ 25 : 0 ];
      end
          
 
    assign 	tb_fm_address[ 25 : 0 ] = tb_fm_addressen_reg ? tb_fm_address_reg : 'z ;
        


 // ** Output Pin tb_maxII_oen 
 
    reg                       tb_maxII_oenen_reg;     
  
    always@(posedge clk) begin
	 if( reset ) begin
	   tb_maxII_oenen_reg <= 'b0;
	 end
	 else begin
	   tb_maxII_oenen_reg <= 'b1;
	 end
     end		     
   
 
    reg [ 0 : 0 ] tb_maxII_oen_reg;   

     always@(posedge clk) begin
	 tb_maxII_oen_reg   <= tcs_tb_maxII_oen[ 0 : 0 ];
      end
          
 
    assign 	tb_maxII_oen[ 0 : 0 ] = tb_maxII_oenen_reg ? tb_maxII_oen_reg : 'z ;
        


 // ** Output Pin tb_maxII_ben 
 
    reg                       tb_maxII_benen_reg;     
  
    always@(posedge clk) begin
	 if( reset ) begin
	   tb_maxII_benen_reg <= 'b0;
	 end
	 else begin
	   tb_maxII_benen_reg <= 'b1;
	 end
     end		     
   
 
    reg [ 3 : 0 ] tb_maxII_ben_reg;   

     always@(posedge clk) begin
	 tb_maxII_ben_reg   <= tcs_tb_maxII_ben[ 3 : 0 ];
      end
          
 
    assign 	tb_maxII_ben[ 3 : 0 ] = tb_maxII_benen_reg ? tb_maxII_ben_reg : 'z ;
        


 // ** Output Pin tb_flash_csn 
 
    reg                       tb_flash_csnen_reg;     
  
    always@(posedge clk) begin
	 if( reset ) begin
	   tb_flash_csnen_reg <= 'b0;
	 end
	 else begin
	   tb_flash_csnen_reg <= 'b1;
	 end
     end		     
   
 
    reg [ 0 : 0 ] tb_flash_csn_reg;   

     always@(posedge clk) begin
	 tb_flash_csn_reg   <= tcs_tb_flash_csn[ 0 : 0 ];
      end
          
 
    assign 	tb_flash_csn[ 0 : 0 ] = tb_flash_csnen_reg ? tb_flash_csn_reg : 'z ;
        


 // ** Output Pin tb_flash_wen 
 
    reg                       tb_flash_wenen_reg;     
  
    always@(posedge clk) begin
	 if( reset ) begin
	   tb_flash_wenen_reg <= 'b0;
	 end
	 else begin
	   tb_flash_wenen_reg <= 'b1;
	 end
     end		     
   
 
    reg [ 0 : 0 ] tb_flash_wen_reg;   

     always@(posedge clk) begin
	 tb_flash_wen_reg   <= tcs_tb_flash_wen[ 0 : 0 ];
      end
          
 
    assign 	tb_flash_wen[ 0 : 0 ] = tb_flash_wenen_reg ? tb_flash_wen_reg : 'z ;
        


 // ** Output Pin tb_maxII_csn 
 
    reg                       tb_maxII_csnen_reg;     
  
    always@(posedge clk) begin
	 if( reset ) begin
	   tb_maxII_csnen_reg <= 'b0;
	 end
	 else begin
	   tb_maxII_csnen_reg <= 'b1;
	 end
     end		     
   
 
    reg [ 0 : 0 ] tb_maxII_csn_reg;   

     always@(posedge clk) begin
	 tb_maxII_csn_reg   <= tcs_tb_maxII_csn[ 0 : 0 ];
      end
          
 
    assign 	tb_maxII_csn[ 0 : 0 ] = tb_maxII_csnen_reg ? tb_maxII_csn_reg : 'z ;
        


 // ** Bidirectional Pin tb_fm_data 
   
    reg                       tb_fm_data_outen_reg;
  
    always@(posedge clk) begin
	 tb_fm_data_outen_reg <= tcs_tb_fm_data_outen;
     end
  
  
    reg [ 31 : 0 ] tb_fm_data_reg;   

     always@(posedge clk) begin
	 tb_fm_data_reg   <= tcs_tb_fm_data[ 31 : 0 ];
      end
         
  
    assign 	tb_fm_data[ 31 : 0 ] = tb_fm_data_outen_reg ? tb_fm_data_reg : 'z ;
       
  
    reg [ 31 : 0 ] 	tb_fm_data_in_reg;
								    
    always@(posedge clk) begin
	 tb_fm_data_in_reg <= tb_fm_data[ 31 : 0 ];
    end
    
  
    assign      tcs_tb_fm_data_in[ 31 : 0 ] = tb_fm_data_in_reg[ 31 : 0 ];
        


 // ** Output Pin tb_maxII_wen 
 
    reg                       tb_maxII_wenen_reg;     
  
    always@(posedge clk) begin
	 if( reset ) begin
	   tb_maxII_wenen_reg <= 'b0;
	 end
	 else begin
	   tb_maxII_wenen_reg <= 'b1;
	 end
     end		     
   
 
    reg [ 0 : 0 ] tb_maxII_wen_reg;   

     always@(posedge clk) begin
	 tb_maxII_wen_reg   <= tcs_tb_maxII_wen[ 0 : 0 ];
      end
          
 
    assign 	tb_maxII_wen[ 0 : 0 ] = tb_maxII_wenen_reg ? tb_maxII_wen_reg : 'z ;
        

endmodule


