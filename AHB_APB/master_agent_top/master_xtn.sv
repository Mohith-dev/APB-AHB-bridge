
class master_xtn extends uvm_sequence_item;

`uvm_object_utils(master_xtn)

rand bit[31:0] HADDR;
rand bit[31:0] HWDATA;
bit [31:0] HRDATA;
rand bit HRESETn;
rand bit HWRITE;
rand bit HREADYin;
rand bit HREADYout;
rand bit [1:0] HTRANS;
rand bit [2:0] HSIZE;
rand bit [2:0] HBURST;
rand bit [9:0] HLENGTH;


constraint valid_size{HSIZE inside {0,1,2};}

constraint valid_addr{HADDR inside {[32'h 8000_0000 : 32'h 8000_03ff],
				    [32'h 8400_0000 : 32'h 8400_03ff],
				    [32'h 8800_0000 : 32'h 8800_03ff],
				    [32'h 8c00_0000 : 32'h 8c00_03ff]};}

constraint aligned_addr{HSIZE == 1 -> HADDR%2 ==0;
			HSIZE == 2 -> HADDR%4 == 0;}

constraint valid_length{HBURST ==1 -> HADDR%1024 +(HLENGTH)*(2**HSIZE)<=1023;
			HBURST ==2 -> HLENGTH == 4;
			HBURST ==3 -> HLENGTH == 4;
			HBURST ==4 -> HLENGTH == 8;
			HBURST ==5 -> HLENGTH == 8;
			HBURST ==6 -> HLENGTH == 16;
			HBURST ==7 -> HLENGTH == 16;}

extern function new (string name = "master_xtn");

endclass

function master_xtn::new(string name = "master_xtn");
super.new(name);
endfunction