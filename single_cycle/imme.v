`include "param.v"
module imme(
        input [31:0] pc_i,
        input [31:0] inst_i,
        input [2:0] imme_op_i,
        output [31:0] imm_o
    );
    
assign imm_o = (imme_op_i == 3'b000) ? {{(20){inst_i[31]}}, inst_i[31:20]}:
               (imme_op_i == 3'b001) ? {{(20){inst_i[31]}}, inst_i[31:25], inst_i[11:7]}:
               (imme_op_i == 3'b010) ? pc_i + {{(19){inst_i[31]}}, inst_i[31], inst_i[7], inst_i[30:25], inst_i[11:8], 1'b0}:
               (imme_op_i == 3'b011) ? {inst_i[31:12], 12'b0}:
                                       pc_i + {{(19){inst_i[31]}}, inst_i[19:12], inst_i[20], inst_i[30:21], 1'b0};

endmodule