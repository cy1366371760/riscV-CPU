`include "param.v"
module ifetch(
        input clk_i,
        input rst_n_i,
        input stop_i,
        input flush_i,
        input [31:0] flush_pc_i,
        output reg [31:0] pc_o,
        output wire [31:0] pc4_o,
        output wire [31:0] inst_o,
        output reg busy_o,
        output wire [1:0] jump_o,
        output wire guess_jump_o
);

wire [31:0] npc;
assign pc4_o = pc_o + 4;

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i) begin
        pc_o <= 32'b0;
        busy_o <= 1'b0;
    end
    else if(stop_i) begin
        pc_o <= pc_o;
        busy_o <= busy_o;
    end
    else if(flush_i) begin
        pc_o <= flush_pc_i;
        busy_o <= busy_o;
    end
    else begin
        case({guess_jump_o, busy_o})
            2'b01: pc_o <= pc4_o;
            2'b11: pc_o <= npc;
            default: pc_o <= pc_o;
        endcase
        busy_o <= 1'b1;
    end
end

prgrom U0_irom ( //for real
     .a      (pc_o[15:2]),
    .spo    (inst_o)
);
//inst_mem imem( // for trace
//    .a      (pc_o[17:2]),   // input wire [13:0] a trace = 17:2 else = 15:
//    .spo    (inst_o)   // output wire [31:0] spo
//);

branchGuess U0_branchGuess(
    .inst_i(inst_o),
    .pc_i(pc_o),
    .npc_o(npc),
    .jump_op_o(jump_o),
    .guess_jump_o(guess_jump_o)
);

endmodule
