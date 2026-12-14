`timescale 1ns/1ps
`include "uvm_macros.svh"
import uvm_pkg::*;
`include "modules/headers/alu_op.vh"
`include "alu_if.sv"
`include "alu_pkg.sv"
import alu_pkg::*;

module ALU_tb;

  logic clk = 0;
  always #5 clk = ~clk;

  logic [31:0] src_A;
  logic [31:0] src_B;
  logic [3:0]  alu_op;
  logic [31:0] alu_result;
  logic        alu_zero;

  // Khởi tạo DUT ALU nguyên bản (không sửa RTL)
  ALU alu (
    .src_A      (src_A),
    .src_B      (src_B),
    .alu_op     (alu_op),
    .alu_result (alu_result),
    .alu_zero   (alu_zero)
  );

  // Tự động nối các biến trùng tên vào interface bằng bind
  bind ALU alu_if vif_inst(.clk(ALU_tb.clk));

  initial begin
    $dumpfile("testbenches/results/waveforms/ALU_tb_result.vcd");
    $dumpvars(0, ALU_tb.alu);

    uvm_config_db#(virtual alu_if)::set(null, "*", "vif", alu.vif_inst);
    run_test("alu_test");
  end
endmodule
