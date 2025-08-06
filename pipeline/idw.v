`include "param.v"
module idw(
    input clk_i,
    // idecode input
    input [31:0] inst_i,
    input [31:0] pc_i,
    
    // iwrite_back input
    input we_i,
    input [4:0] wr_i,
    input [31:0] wd_i,
    
    //idecode output    
    output rf_we_o, 
    output [1:0] wd_sel_o,
    output [4:0] rd_o,
    output dram_we_o,
    output [31:0] imm_o,
    output [31:0] rd1_o,
    output [31:0] rd2_o,
    output wire alub_sel_o,
    output wire [3:0] alu_op_o,  
    output wire [4:0] rs1_o,
    output wire [4:0] rs2_o,
    output wire rf1_o,
    output wire rf2_o
);

assign rd_o = inst_i[11:7];
assign rs1_o = inst_i[19:15];
assign rs2_o = inst_i[24:20];
wire [6:0] funct7 = inst_i[31:25];
wire [2:0] funct3 = inst_i[14:12];
wire [6:0] opcode = inst_i[6:0];
wire [2:0] imme_op;

control U0_control(
    .funct7_i(funct7),
    .funct3_i(funct3),
    .opcode_i(opcode),
    .imme_op_o(imme_op),
    .wd_sel_o(wd_sel_o),
    .rf_we_o(rf_we_o),
    .alub_sel_o(alub_sel_o),
    .alu_op_o(alu_op_o),
    .dram_we_o(dram_we_o),
    .rf1_o(rf1_o),
    .rf2_o(rf2_o)
);

regfile U0_regfile (
    .clk_i(clk_i),
    .raddr1_i(rs1_o),
    .raddr2_i(rs2_o),
    .we_i(we_i),
    .waddr_i(wr_i),
    .wdata_i(wd_i),
    .rdata1_o(rd1_o),
    .rdata2_o(rd2_o)
);

imme U0_imme(
    .pc_i(pc_i),
    .inst_i(inst_i),
    .imme_op_i(imme_op),
    .imm_o(imm_o)
);

endmodule
