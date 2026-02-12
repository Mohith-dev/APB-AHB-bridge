
//////////single transfer ////////////////////////////////////////////////////////////////
class master_single_txns extends uvm_sequence #(master_txn);
  `uvm_object_utils(master_single_txns)

  extern function new(string name = "master_single_txns");
  extern task body();

endclass : master_single_txns

function master_single_txns::new(string name = "master_single_txns");
  super.new(name);
endfunction

task master_single_txns::body();

  req = master_txn::type_id::create("req");
  start_item(req);
  assert (req.randomize() with {
    HTRANS == 2'b10;
    HWRITE inside {0, 1};
    HBURST == 0;
  })
    finish_item(req);


endtask

//////////////////////////////////////////////////////////////////////////////////////////////////

///////////////////////BURST INCR TRASNFER/////////////////////////////////////////////////////////////

class master_incr_txns extends uvm_sequence #(master_txn);

  `uvm_object_utils(master_incr_txns)

  bit [31:0] addr;
  bit write;
  bit [2:0] size;
  bit [9:0] length;
  bit [2:0] burst;
  extern function new(string name = "master_incr_txn");
  extern task body();

endclass : master_incr_txns

function master_incr_txns::new(string name = "master_incr_txn");
  super.new(name);
endfunction

task master_incr_txns::body();
  repeat (3) begin
    req = master_txn::type_id::create("req");

    start_item(req);
    assert (req.randomize() with {
      HTRANS == 2'b10;
      HBURST inside {1, 3, 5, 7};
    })
      finish_item(req);

    // now extracting the values from the req item so that address can be calculated
    addr   = req.HADDR;
    size   = req.HSIZE;
    length = req.HLENGTH;
    burst  = req.HBURST;
    write  = req.HWRITE;

    for (int i = 1; i < length; i++) begin
      start_item(req);
      assert (req.randomize() with {
        HADDR == (addr + (2 ** size));
        HWRITE == write;
        HBURST == burst;
        HSIZE == size;
        HTRANS == 2'b11;
      })
        finish_item(req);
      addr = req.HADDR;



    end
  end


endtask

