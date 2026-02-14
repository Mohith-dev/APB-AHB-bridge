
class master_agent_config extends uvm_object;

`uvm_object_utils(master_agent_config)

virtual master_interface vif;

// its a UVM _defined enumeration 
uvm_active_passive_enum is_active = UVM_ACTIVE;

static int mon_rcvc_txn_cnt = 0;
static int drv_data_sent_cnt = 0;

extern function new(string name = "master_agent_config");

endclass:master_agent_config // just for readability to know when a class has ended 

function master_agent_config::new(string name = "master_agent_config");
super.new(name);
endfunction