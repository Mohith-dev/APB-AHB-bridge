
class master_monitor extends uvm_monitor #(master_txn);

  `uvm_component_utils(master_monitor)

  virtual master_interface.MON_MP vif;

  master_agent_config m_cfg;


  uvm_analysis_port #(master_txn) monitor_port;

  extern function new(string name = "master_monitor", uvm_component parent = null);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern task run_phase();
  extern task collect_data();


endclass


function master_monitor::new(string name = "master_monitor", uvm_component parent = null);
  super.new(name, parent);
endfunction

// ------------------build() phase method ----------------
function void master_monitor::build_phase(uvm_phase phase);
  super.build_phase(phase);
  if (!uvm_config_db#(master_agent_config)::get(this, "", "master_agent_config", m_cfg))
    `uvm_fatal("config", "cannot get teh config in the Monitor")
endfunction


// ---------------------connect_phase() method----------------
function void master_monitor::connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  vif = m_cfg.vif;
endfunction


// -------------------------run_phase() method--------------------

task master_monitor::run_phase();

  forever begin
    collect_data();
  end

endtask


// -----------------------------collect_data() method------------------

task master_monitor::collect_data();



endtask

