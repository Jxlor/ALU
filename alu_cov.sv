`ifndef ALU_COV_SV
`define ALU_COV_SV

class alu_cov extends uvm_subscriber #(alu_item);
  `uvm_component_utils(alu_cov)
  alu_item tr;

  covergroup cg_alu;
    cp_alu_op: coverpoint tr.alu_op {
      bins op_add  = {`ALU_OP_ADD};
      bins op_sub  = {`ALU_OP_SUB};
      bins op_and  = {`ALU_OP_AND};
      bins op_or   = {`ALU_OP_OR};
      bins op_xor  = {`ALU_OP_XOR};
      bins op_slt  = {`ALU_OP_SLT};
      bins op_sltu = {`ALU_OP_SLTU};
      bins op_sll  = {`ALU_OP_SLL};
      bins op_srl  = {`ALU_OP_SRL};
      bins op_sra  = {`ALU_OP_SRA};
      bins op_abj  = {`ALU_OP_ABJ};
      bins op_bpa  = {`ALU_OP_BPA};
      bins op_nop  = {`ALU_OP_NOP};
      bins op_def  = default;
    }
    cp_zero: coverpoint tr.alu_zero {
      bins zero_0 = {1'b0};
      bins zero_1 = {1'b1};
    }
    cp_sign_a: coverpoint tr.src_A[31];
    cp_sign_b: coverpoint tr.src_B[31];
    cross_op_signs: cross cp_alu_op, cp_sign_a, cp_sign_b {
      ignore_bins ig_def = binsof(cp_alu_op.op_def);
    }
  endgroup

  function new(string name = "alu_cov", uvm_component parent = null);
    super.new(name, parent);
    cg_alu = new();
  endfunction

  function void write(alu_item t);
    tr = t;
    cg_alu.sample();
  endfunction
endclass

`endif // ALU_COV_SV
