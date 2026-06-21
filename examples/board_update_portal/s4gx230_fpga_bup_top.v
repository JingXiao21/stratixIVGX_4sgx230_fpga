//
//  Nios2 Golden Hardware Reference Design top-level verilog module for 4SGX230 design variant.
//  

module s4gx230_fpga_bup_top
(
	  input            clkin_50,
	  input            clkin_100,
	  input            clkin_125,
	  input            reset_n,
	  
	  output           lcd_wen,
	  inout   [ 7:0]   lcd_data,
	  output           lcd_csn,
	  output           lcd_d_cn,  

	  output           enet_mdc,
	  inout            enet_mdio,
	  input            enet_rx_p,
	  output           enet_tx_p,
	  output           enet_resetn,
	  
	  input   [  2: 0] button_pio,
	  input   [  7: 0] dipsw_pio,
	  output  [ 15: 0] led_pio,
	  
	  output           flash_oen,
	  output           flash_cen,
	  output  [ 25: 0] fm_a,
	  inout   [ 31: 0] fm_d,
	  output           flash_wen,
	  
	  output           flash_advn,
	  output           flash_clk,
	  output           flash_resetn
  
);

//
// Common Flash interface assignments
//
assign  flash_resetn = 1'b1; // user_resetn;
assign  flash_advn  = 1'b0;
assign  flash_clk   = 1'b0;

//
// Ethernet interface assignments
//
wire            mdio_in;
wire            mdio_oen;
wire            mdio_out;

assign mdio_in = enet_mdio;
assign enet_mdio = mdio_oen == 0 ? mdio_out : 1'bz;

//
// Declare a localparam for the number of reset sources that exist in this design.
// This parameter will be used by the global_reset_generator module.
//
// Tie the reset sources from the system into the global_reset_generator module.
// The reset counter width of 16 should provide a 2^16 clock assertion of global reset
// which at 50MHz should be 1.31ms long.
//
    localparam RESET_SOURCES_COUNT = 2;

reg [(RESET_SOURCES_COUNT - 1):0]   resetn_sources;
wire            global_resetn;
wire            reset_phy_clk_n_from_the_ddr3_top;
wire            global_reset_n_to_the_ddr3_top;

assign global_reset_n_to_the_ddr3_top =  1'b1; // don't need another reset source here

always @ (*) begin
    resetn_sources[(RESET_SOURCES_COUNT - 1)]   <=  reset_n;
    resetn_sources[(RESET_SOURCES_COUNT - 2)]   <=  1'b1; // don't need another reset source here
end

global_reset_generator 
#(
    .RESET_SOURCES_WIDTH  (RESET_SOURCES_COUNT),
    .RESET_COUNTER_WIDTH  (16)
) global_reset_generator_inst
(
    .clk            (clkin_50),
    .resetn_sources (resetn_sources),
    .global_resetn  (global_resetn),
    .pll_resetn     (global_reset_n_to_the_ddr3_top)
);

assign enet_resetn = global_resetn;

  s4gx230_fpga_bup s4gx230_fpga_bup_inst
    (
      .clkin_50_clk_in_clk                     (clkin_50),
      .clkin_50_clk_in_reset_reset_n           (global_resetn),
      
      .LCD_E_from_the_lcd                      (lcd_csn),
      .LCD_RS_from_the_lcd                     (lcd_d_cn),
      .LCD_RW_from_the_lcd                     (lcd_wen),
      .LCD_data_to_and_from_the_lcd            (lcd_data),    
      
      .in_port_to_the_button_pio               (button_pio),
      .in_port_to_the_dipsw_pio                (dipsw_pio),
      .out_port_from_the_led_pio               (led_pio),
      
      .tb_fm_out_tb_flash_csn                  (flash_cen),		
      .tb_fm_out_tb_fm_address                 (fm_a),
      .tb_fm_out_tb_fm_data                    (fm_d),
      .tb_fm_out_tb_flash_oen                  (flash_oen),
      .tb_fm_out_tb_flash_wen                  (flash_wen),     
		
      .mdc_from_the_tse_mac                    (enet_mdc),
      .mdio_in_to_the_tse_mac                  (mdio_in),
      .mdio_oen_from_the_tse_mac               (mdio_oen),
      .mdio_out_from_the_tse_mac               (mdio_out),
      .ref_clk_to_the_tse_mac                  (clkin_125),
      .rxp_to_the_tse_mac                      (enet_rx_p),
      .txp_from_the_tse_mac                    (enet_tx_p)
      
    );


endmodule





