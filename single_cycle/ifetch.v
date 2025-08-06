`include "param.v"
module ifetch(
        input clk_i,
        input rst_n_i,
        input [1:0] npc_op_i,
        input [1:0] branch_i,
        input [31:0] imm_i,
        input [31:0] aluc_i,
        output reg [31:0] pc_o,
        output wire [31:0] pc4_o
    );


reg busy;
wire [1:0] op = npc_op_i | branch_i;

assign pc4_o = pc_o + 4;

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i) begin
        pc_o <= 32'b0;
        busy <= 1'b0;
    end
    else begin
        case({op, busy})
            3'b001: pc_o <= pc4_o;
            3'b011: pc_o <= imm_i;
            3'b101: pc_o <= aluc_i;
            default: pc_o <= pc_o;
        endcase
        busy <= 1'b1;
    end
end

endmodule
