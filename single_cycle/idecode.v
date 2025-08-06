`include "param.v"
module idecode(
    input clk_i,
    input [31:0] inst_i,
    input [31:0] pc_i,
    input [2:0] imme_op_i,
    input [1:0] wd_sel_i,
    input [31:0] pc4_i,
    input [31:0] aluc_i,
    input [31:0] dram_rd_i,
    input rf_we_i,
    output [31:0] imm_o,
    output [31:0] rd1_o,
    output [31:0] rd2_o
);


wire [4:0] rs1 = inst_i[19:15];
wire [4:0] rs2 = inst_i[24:20];
wire [4:0] rd = inst_i[11:7];
wire [31:0]wd = (wd_sel_i == 2'b00) ? pc4_i : 
           (wd_sel_i == 2'b01) ? aluc_i :
                                 dram_rd_i;

regfile U0_regfile (
    .clk_i(clk_i),
    .raddr1_i(rs1),
    .raddr2_i(rs2),
    .we_i(rf_we_i),
    .waddr_i(rd),
    .wdata_i(wd),
    .rdata1_o(rd1_o),
    .rdata2_o(rd2_o)
);

imme U0_imme(
    .pc_i(pc_i),
    .inst_i(inst_i),
    .imme_op_i(imme_op_i),
    .imm_o(imm_o)
);

endmodule
