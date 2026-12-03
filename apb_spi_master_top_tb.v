module apb_spi_master_top_tb;
	reg pclk,PRESET_n,pwrite,psel,penable;
	reg[2:0]paddr;
	reg[7:0]pwdata;
	reg miso;
	wire pready,spi_interupt_request,pslverr,sclk,ss,mosi;
	wire[7:0]prdata;
	integer i;
	apb_spi_master_top dut(.pclk(pclk),.PRESET_n(PRESET_n),.pwrite(pwrite),.psel(psel),.penable(penable),.paddr(paddr),.pwdata(pwdata),
	                       .miso(miso),.pready(pready),.pslverr(pslverr),.sclk(sclk),.ss(ss),.mosi(mosi),.prdata(prdata),
						   .spi_interupt_request(spi_interupt_request));
	initial  
	begin
	pclk=1'b0;
	forever #5 pclk=~pclk;
	end
	
	task initialize;
	{PRESET_n,pwrite,psel,penable,paddr,pwdata,miso}=0;
	endtask
	
	task reset;
	begin
	@(negedge pclk)
	PRESET_n=1'b0;
	@(negedge pclk)
	PRESET_n=1'b1;
	end
	endtask
	
	task wstimulus(input[2:0]pa,input[7:0]pwda);
	begin
	@(negedge pclk)
	pwdata=pwda;
	paddr=pa;
	psel=1'b1;
	pwrite=1'b1;
	@(negedge pclk)
	penable=1'b1;
	@(negedge pclk)
	psel=1'b0;
	penable=1'b0;
	end
	endtask
	
	task miso_input(input[7:0]mi);
	 begin
	 for(i=0;i<8;i=i+1)
	 begin
	 @(posedge sclk)
	 miso=mi[i];
	 end
	 end
	endtask
	
	task rstimulus(input [2:0]pa);
	begin
	@(negedge pclk)
	paddr=pa;
	pwrite=1'b0;
	psel=1'b1;
	@(negedge pclk)
	penable=1'b1;
	@(negedge pclk)
	psel=1'b0;
	penable=1'b0;
	end
	endtask
	
	initial 
	begin
	initialize;
	reset;
	//#10
	wstimulus(3'b010,8'b1010_0001);//br
	wstimulus(3'b000,8'b11110010);//cr1
	//#10
	wstimulus(3'b001,8'b0011_0000);//cr2
	//#10;
	//wstimulus(3'b010,8'b1010_0001);//br
	//#10;
	wstimulus(3'b101,8'b10011111);//dr
	//rstimulus(3'b101);//
	//#10;
	rstimulus(3'b010);
	miso_input(8'b00101010); 
	wait (ss);
	@(negedge pclk);
	rstimulus(3'b101);
	end
	initial 
	begin
	$monitor("pwdata:%b  prdata:%b",pwdata,prdata);
	end
	endmodule