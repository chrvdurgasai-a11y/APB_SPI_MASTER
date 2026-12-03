module serial_clock_gen_tb();
	reg pclk,PRESET_n,spiswai_i,cpol_i,cpha_i,ss_i;
	reg [2:0]spi_mode_i,sppr_i,spr_i;
	wire sclk_n; 
	wire miso_receive_sclk,miso_receive_sclk0;
	wire mosi_send_sclk,mosi_send_sclk0;
	wire [11:0] baudratedivisor;
	
	serial_clock_gen dut(
		pclk,PRESET_n,spiswai_i,cpol_i,cpha_i,ss_i,
		spi_mode_i,sppr_i,spr_i,
		sclk_n,
		miso_receive_sclk,miso_receive_sclk0,
		mosi_send_sclk,mosi_send_sclk0,
		baudratedivisor);
		
	initial
		begin
			pclk=1;
			#10;
			pclk=~pclk;
			#10;
		end
	
	task initilise;
		begin
			spiswai_i=1'b0;
			cpha_i=0;
			cpol_i=0;
			ss_i=1;
			sppr_i=3'b000;
			spr_i=3'b000;
		end
	endtask
	
	task reset;
		begin
			PRESET_n=0;
			#20;
			PRESET_n=1;
		end
	endtask
	
	task stim;
		input j;
		input i;
			begin		
				spi_mode_i=2'b01;
				spiswai_i=1'b0;
				sppr_i=3'b000;
				spr_i=3'b010;
				cpol_i=j;
				cpha_i=i;
				ss_i=1'b0;
			end
	endtask
	
	initial
		begin
			initilise;
			reset;
			@(negedge pclk)
				stim(0,1);
				#300;
			@(negedge pclk)
		
				#300;				
			#1000 $finish;
		end
	initial 
		begin
		$monitor("baudratedivisor=%d",baudratedivisor);
		end
endmodule