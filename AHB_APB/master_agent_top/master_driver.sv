class master_driver extends uvm_driver #(master_txn);

  `uvm_component_utils(master_driver)

  // the driver access the interface through a clocking block modport 

// declaring a virtual interface handle of a specific modport 
  virtual master_interface.DRV_MP vif;

  master_agent_config m_cfg;

  extern function new(string name = "master_driver", uvm_component parent = null);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);
  extern task send_to_dut(master_txn txn);

endclass : master_driver

// constructor

function master_driver::new(string name = "master_driver", uvm_component parent = null);
  super.new(string, parent);
endfunction


// build_phase
function void master_driver::build_phase(uvm_phase phase);
  super.build_phase(phase);
  //you say the driver gets its config from teh config DB
  // you are doing a lookup in teh cofiguration database
  if (!uvm_config_db#(master_agent_config)::get(this, "", "master_agent_config", m_cfg))
    `uvm_fatal("CONFIG", "cannot get the config in the driver")

endfunction

// connect_phase
function void master_driver::connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  vif = m_cfg.vif;
endfunction

// run_phase method 

task master_driver::run_phase(uvm_phase phase);
  @(vif.drv_cb);
  vif.drv_cb.HRESETn <= 1'b0;
  @(vif.drv_cb);
  vif.drv_cb.HRESETn <= 1'b1;

  forever begin
    seq_item_port.get_next_item(req);
    send_to_dut(req);
    seq_item_port.item_done(req);

  end
endtask

// the driver should only care when it should drive and thats it 
task master_driver::send_to_dut(master_txn txn);

	wait(vif.drv_cb.HREADYout == 1) begin
		vif.drv_cb.HADDR <= txn.HADDR;
		vif.drv_cb.HSIZE <= txn.HSIZE;
		vif.drv_cb.HWRITE <= txn.HWRITE;
		vif.drv_cb.HTRANs <= txn.HTRANs;
		vif.drv_cb.HREADYin <= 1'b1;

	end

	@(vif.drv_cb);
	wait(vif.drv_cb.HREADYout == 1) begin
		if(txn.HWRITE)
		vif.drv_cb.HWDATA <= txn.HWDATA;
		else
		vif.drv_cb.HWDATA <= 32'b0;
	end
	$display("*****************************PRINTING FROM AHB DRIVER********************************");

	repeat(2);
	@(vif.drv_cb);

	m_cfg.drv_data_sent_cnt++;
	 `uvm_info(get_type_name(), $sformatf("Report: Master driver sent %0d transactions", m_cfg.drv_data_sent_cnt), UVM_LOW)

endtask
