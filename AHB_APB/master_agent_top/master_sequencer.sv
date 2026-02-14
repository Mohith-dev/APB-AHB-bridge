
class master_sequencer extends uvm_sequencer;

`uvm_component_utils(master_sequencer)

extern function new(string name="master_sequencer",uvm_component parent = null);
endclass


function master_sequencer::new(string name="master_sequencer",uvm_component parent = null);
super.new(name,parent);
endfunction