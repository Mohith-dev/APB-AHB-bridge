class master_driver extends uvm_driver #(master_txn);

`uvm_component_utils(master_driver)

// the driver access the interface through a clocking block modport 

virtual master_interface.DRV_MP vif;

master_agent_config m_cfg;

extern function new(string name="master_driver",uvm_component parent = null);
extern function void build_phase(uvm_phase phase);
extern function void connect_phase(uvm_phase phase);
extern task run_phase(uvm_phase phase);
extern task send_to_dut(master_txn txn);

endclass:master_driver

// constructor

function master_driver::new(string name="master_driver",uvm_component parent = null);
super.new(string,parent);
endfunction

function void master_driver::build_phase(uvm_phase phase);
super.build_phase(phase);
//you say the driver gets its config from teh config DB
// you are doing a lookup in teh cofiguration database
if(!uvm_config_db #(master_agent_config)::get(this,"",))

endfunction