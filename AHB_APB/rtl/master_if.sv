// interface is a design side infrastructure and it is not a uvm component , so its place is int the rtl

interface master_if (
    input bit clk
);

	bit 		 HRESETn;
	bit   [1:0]  HTRANs;
	bit 		 HWRITE;
	bit 		 HSELAPBif;
	bit 		 HREADYin;
	bit 		 HREADYout;
	bit   [1:0]  HRESP;
	logic [31:0] HWDATA;
	logic [31:0] HRDATA;
	logic [31:0] HADDR;
	logic [2:0]  HSIZE;


	clocking drv_cb@(posedge clk);
		default input #1 output #0;
		

	endclocking



endinterface
