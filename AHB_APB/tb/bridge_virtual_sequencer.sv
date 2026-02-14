
// a virtual sequencer job is to help the cooridnation between ,
// it has the handles of the sequencers of the agents that you have created
class bridge_virtual_sequencer extends uvm_sequencer #(uvm_sequence_item);

	`uvm_component_utils(bridge_virtual_sequencer)
	master_sequencer m_sqrh[];
	slave_sequencer s_sqrh[];

	bridge_env_config m_cfg;

	extern function new(string name="bridge_virtual_sequencer",uvm_component parent = null)

	extern function void build_phase(uvm_phase phase);

endclass

function bridge_virtual_sequencer::new(string name="bridge_virtual_sequencer",uvm_component parent = null);
super.new(name,parent);
endfunction


function void bridge_virtual_sequencer::build_phase(uvm_phase phase);
// retreiving the configuration object from the UVM configuration database
	if(!uvm_config_db #(bridge_env_config) :: get(null,get_full_name(),"bridge_env_config",m_cfg))
		`uvm_fatal("CONFIG","cannot get() m_cfg from uvm_config_db. Have you set() it?")

	if(m_cfg.has_virtual_sequencer)
		begin
			if(m_cfg.has_master_agent)
				m_sqrh = new[m_cfg.no_of_master_agents];
			if(m_cfg.has_slave_agent)
				s_sqrh = new[m_cfg.no_of_slave_agents];
			
		end

endfunction