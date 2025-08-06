`include "param.v"
module miniRV(
    input rst_i,
    input clk_i,
    input [23:0] dial_i,
    output wire [7:0] led_en_o,
    output wire led_ca_o,
    output wire led_cb_o,
    output wire led_cc_o,
    output wire led_cd_o,
    output wire led_ce_o,
    output wire led_cf_o,
    output wire led_cg_o,
    output wire led_dp_o
);

wire rst_n = ~rst_i;

wire dram_we;
wire [31:0] waddr_ram;
wire [31:0] rd2;

wire clk_lock;
wire pll_clk;
wire cpu_clk;

cpuclk U0_CLK(
    .clk_in1    (clk_i),
    .locked     (clk_lock),
    .clk_out1   (pll_clk)
);

assign cpu_clk = pll_clk & clk_lock;

wire [1:0] npc_op;
wire [2:0] imme_op;
wire [1:0] wd_sel;
wire rf_we;
wire alub_sel;
wire [3:0] alu_op;
wire [1:0] branch;
wire [31:0] aluc;
wire [31:0] pc;
wire [31:0] pc4;
wire [31:0] inst;
wire [6:0] funct7;
wire [2:0] funct3;
wire [6:0] opcode;
wire [31:0] rd1;
wire [31:0] dram_rd;
wire [31:0] imm;

ifetch U0_ifetch(
    .clk_i(cpu_clk),
    .rst_n_i(rst_n),
    .npc_op_i(npc_op),
    .branch_i(branch),
    .imm_i(imm),
    .aluc_i(aluc),
    .pc_o(pc),
    .pc4_o(pc4)
);


prgrom U0_irom (
     .a      (pc[15:2]),
    .spo    (inst)
);

assign funct7 = inst[31:25];
assign funct3 = inst[14:12];
assign opcode = inst[6:0];

idecode U0_idecode(
    .clk_i(cpu_clk),
    .inst_i(inst),
    .pc_i(pc),
    .imme_op_i(imme_op),
    .wd_sel_i(wd_sel),
    .pc4_i(pc4),
    .aluc_i(aluc),
    .dram_rd_i(dram_rd),
    .rf_we_i(rf_we),
    .imm_o(imm),
    .rd1_o(rd1),
    .rd2_o(rd2)
);

execute U0_execute(
    .rd1_i(rd1),
    .rd2_i(rd2),
    .imm_i(imm),
    .alub_sel_i(alub_sel),
    .alu_op_i(alu_op),
    .branch_o(branch),
    .aluc_o(aluc)
);

control U0_control(
    .funct7_i(funct7),
    .funct3_i(funct3),
    .opcode_i(opcode),
    .npc_op_o(npc_op),
    .imme_op_o(imme_op),
    .wd_sel_o(wd_sel),
    .rf_we_o(rf_we),
    .alub_sel_o(alub_sel),
    .alu_op_o(alu_op),
    .dram_we_o(dram_we)
);

mem_or_io U0_mem_or_io(
    .clk_i(cpu_clk),
    .rst_n_i(rst_n),
    .addr_i(aluc),
    .we_i(dram_we),
    .din_i(rd2),
    .dial_i(dial_i),
    .dout_o(dram_rd),
    .led_en_o(led_en_o),
    .led_ca_o(led_ca_o),
    .led_cb_o(led_cb_o),
    .led_cc_o(led_cc_o),
    .led_cd_o(led_cd_o),
    .led_ce_o(led_ce_o),
    .led_cf_o(led_cf_o),
    .led_cg_o(led_cg_o),
    .led_dp_o(led_dp_o)
);

endmodule