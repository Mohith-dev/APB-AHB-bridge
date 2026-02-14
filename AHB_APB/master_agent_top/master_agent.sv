
class master_agent extends uvm_agent;

  `uvm_component_utils(master_agent)

  master_monitor mon_h;
  master_driver drv_h;
  master_sequencer sqr_h;
  master_agent_config m_cfg;


  extern function new(string name = "master_agent", uvm_component parent = null);
  extern function build_phase(uvm_phase phase);
  extern function connect_phase(uvm_phase phase);


endclass : master_agent


function master_agent::new(string name = "master_agent", uvm_component parent = null);
  super.new(name, parent);
endfunction

function master_agent::build_phase(uvm_phase phase);
  super.build_phase(phase);

  if (!uvm_config_db#(master_agent_config)::get(this, "", "master_agent_config", m_cfg))
    `uvm_fatal("CONFIG", "cannot get w_cfg from uvm_config_db")

  mon_h = master_monitor::type_id::create("mon_h", this);

  if (m_cfg.is_active == UVM_ACTIVE) begin
    drv_h = master_driver::type_id::create("drv_h", this);
    sqr_h = master_sequencer::type_id::create("sqr_h", this);


  end


endfunction : build_phase


function void connect_phase(uvm_phase phase);
super.connect_phase(phase);

if(m_cfg.is_active == UVM_ACTIVE)
drv_h.seq_item_port.connect(sqr_h.seq_item_export);

endfunction:connect_phase