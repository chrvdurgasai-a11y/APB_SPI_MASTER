module apb_spi_master_top(input pclk,PRESET_n,pwrite,psel,penable,miso,	
						  input[2:0]paddr,
						  input[7:0]pwdata,
						  output ss,sclk,spi_interupt_request,pready,pslverr,
						  output mosi,
						  output [7:0]prdata);
						  
	//apb_slave_interface internal wires
	wire mstr_w,lsbfe_w,cpol_w,cpha_w,send_data_w,spiswai_w;
	wire[2:0]spr_w,sppr_w;
	wire[1:0]spi_mode_w;
	wire[7:0]mosi_data_w;
	
	//shift_register_internal_wires
	wire ss_w,receive_data_w;
	wire mosi_send_sclk0_w,mosi_send_sclk_w,miso_receive_sclk0_w,miso_receive_sclk_w;
	wire[11:0]baudratedivisor_w;
	wire [7:0]data_mosi_w;
	
	//apb_slave_control_internal_wires
	wire tip_w;
	
	assign ss=ss_w;
	
	apb_slave dut(.pclk(pclk),.PRESET_n(PRESET_n),.pwrite_i(pwrite),.psel_i(psel),.paddr_i(paddr),.penable_i(penable),.pwdata_i(pwdata),
	              .miso_data_i(data_mosi_w),.receive_data_i(receive_data_w),.tip_i(tip_w),.ss_i(ss_w),.lsbfe_o(lsbfe_w),.mstr_o(mstr_w),
				  .cpol_o(cpol_w),.cpha_o(cpha_w),.send_data_o(send_data_w),.mosi_data_o(mosi_data_w),.pready_o(pready),.prdata_o(prdata),
				  .pslverr_o(pslverr),.spr_o(spr_w),.sppr_o(sppr_w),.spi_interrupt_request_o(spi_interupt_request),.spiswai_o(spiswai_w),
				  .spi_mode_o(spi_mode_w));
				  
	serial_clock_gen dutt(.pclk(pclk),.PRESET_n(PRESET_n),.cpol_i(cpol_w),.cpha_i(cpha_w),.spiswai_i(spiswai_w),.spi_mode_i(spi_mode_w),
	                      .ss_i(ss_w),.spr_i(spr_w),.sppr_i(sppr_w),.sclk_n(sclk),.mosi_send_sclk0_o(mosi_send_sclk0_w),
						  .mosi_send_sclk_o(mosi_send_sclk_w),.miso_receive_sclk_o(miso_receive_sclk_w),.miso_receive_sclk0_o(miso_receive_sclk0_w),
						  .baudratedivisor(baudratedivisor_w));
						  
	Shift_register duttt(.pclk(pclk),.PRESET_n(PRESET_n),.cpol_i(cpol_w),.cpha_i(cpha_w),.lsbfe_i(lsbfe_w),.mosi_send_sclk0(mosi_send_sclk0_w),
	                     .mosi_send_sclk(mosi_send_sclk_w),.miso_receive_sclk0(miso_receive_sclk0_w),.miso_receive_sclk(miso_receive_sclk_w),
						 .send_data_i(send_data_w),.receive_data_i(receive_data_w),.data_mosi_i(mosi_data_w),.miso_i(miso),.ss_i(ss_w),
						 .mosi_o(mosi),.data_miso_o(data_mosi_w));
						 
	apb_slave_control dutttt(.pclk(pclk),.PRESET_n(PRESET_n),.mstr_i(mstr_w),.spiswai_i(spiswai_w),.spi_mode_i(spi_mode_w),
	                         .baudratedivisor_i(baudratedivisor_w),.send_data_i(send_data_w),.receive_data_o(receive_data_w),.ss_o(ss_w),
							 .tip_o(tip_w));
endmodule