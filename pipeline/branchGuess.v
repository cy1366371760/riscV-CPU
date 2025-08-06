`include "param.v"
module branchGuess(
    input [31:0] inst_i,
    input [31:0] pc_i,
    output wire [31:0] npc_o,
    output wire [1:0] jump_op_o, // 00 default 01 beq 10 jalr
    output wire guess_jump_o // 0 x, 1 ok
);

wire [6:0] opcode = inst_i[6:0];

wire [1:0] imme_op = (opcode == `OP_J) ? 2'b01 :
                     (opcode == `OP_B) ? 2'b10 :
                     (opcode == `OP_JALR) ? 2'b11 : 2'b00;
               
assign jump_op_o = (imme_op == 2'b10) ? 2'b01:
                   (imme_op == 2'b11) ? 2'b10: 2'b00;
                   
assign guess_jump_o = (imme_op == 2'b01) ? 1'b1 :
  (imme_op == 2'b11 || imme_op == 2'b00) ? 1'b0 :
                      (inst_i[31] == 1'b1) ? 1'b1 : 1'b0;

assign npc_o = (imme_op == 2'b10) ? pc_i + {{(19){inst_i[31]}}, inst_i[31], inst_i[7], inst_i[30:25], inst_i[11:8], 1'b0}:
               (imme_op == 2'b01) ? pc_i + {{(19){inst_i[31]}}, inst_i[19:12], inst_i[20], inst_i[30:21], 1'b0} : 32'b0;                                                           

endmodule
