
//////////single transfer ////////////////////////////////////////////////////////////////
class master_single_xtns extends uvm_sequence #(master_xtn);
`uvm_object_utils(master_single_xtns)

extern function new(string name = "master_single_xtns");
extern task body();

endclass:master_single_xtns

function master_single_xtns::new(string name="master_single_xtns");
super.new(name);
endfunction

task master_single_xtns::body();

req = master_xtn::type_id::create("req");
start_item(req);
assert(req.randomize() with {HTRANS == 2'b10; HWRITE inside {0,1}; HBURST ==0 ;})
finish_item(req);


endtask

//////////////////////////////////////////////////////////////////////////////////////////////////

///////////////////////BURST TRASNFER/////////////////////////////////////////////////////////////

