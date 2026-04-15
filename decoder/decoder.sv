`include "terilog.sv"
module decoder (
    input  wire [9:0] inst,
    output wire [1:0] d_Imm,
    output wire [1:0] d_ExeCmp,
    output wire [3:0] d_Alu,
    output wire [1:0] d_LdSt,
    output wire [1:0] d_PushPop,
    output wire [1:0] d_JpJc,
    output wire [1:0] d_CallRet,
    output wire [1:0] d_Halt
);
  wire op1s, op2s, cmps;
  assign op1s = (inst[9:6]) == (4'b0010);
  assign op2s = (((inst[9:8]) == (2'b10)) | ((inst[9:6]) == (4'b0000))) & ((inst[5:2]) == (4'b0100));
  assign cmps = (((inst[9:8]) == (2'b10)) | ((inst[9:6]) == (4'b0000))) & ((inst[5:2]) == (4'b0100));
  assign d_Imm = (((inst[9:6]) == (4'b0000)) | (((inst[9:8]) == (2'b01)) & (((inst[3:2]) == (2'b10)) | ((inst[5:2]) == (4'b1000))))) ? (2'b10) : (2'b01);
  assign d_ExeCmp = ((op2s) | (op1s)) ? (2'b10) : (2'b01);
  assign d_Alu = (op2s) ? (inst[5:2]) : ((op1s) ? ({2'b01,inst[5:4]}) : ((cmps) ? (4'b0001) : (4'b0010)));
  assign d_LdSt = ((({inst[9:8],inst[5:2]}) == (6'b100110)) | ((inst[9:2]) == (8'b00000110))) ? (2'b10) : (((({inst[9:8],inst[5:2]}) == (6'b100101)) | ((inst[9:2]) == (8'b00000101))) ? (2'b01) : (2'b00));
  assign d_PushPop = ((inst[9:4]) == (6'b000110)) ? (2'b10) : (((inst[9:4]) == (6'b000101)) ? (2'b01) : (2'b00));
  assign d_JpJc = (({inst[9:8],inst[5:2]}) == (6'b011010)) ? (2'b10) : ((({inst[9:8],inst[5:2]}) == (6'b010110)) ? (2'b01) : (2'b00));
  assign d_CallRet = (({inst[9:8],inst[5:2]}) == (6'b011000)) ? (2'b10) : ((({inst[9:8],inst[5:2]}) == (6'b010100)) ? (2'b01) : (2'b00));
  assign d_Halt = ((inst) == (10'b0101010101)) ? (2'b10) : (2'b01);
endmodule
