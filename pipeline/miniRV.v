`include "param.v"
module miniRV(
    //input rst_n, //for trace
    input clk_i,
// for real
    input rst_i,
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

// for trace
//    output debug_wb_have_inst,
//    output [31:0] debug_wb_pc,
//    output debug_wb_ena,
//    output [4:0] debug_wb_reg,
//    output [31:0] debug_wb_value

);

//for real
wire rst_n = ~rst_i;

wire dram_we;
wire [31:0] waddr_ram;
wire [31:0] rd2;


wire clk_lock;//for real
wire pll_clk;//for real
wire cpu_clk;

cpuclk U0_CLK( //for real
    .clk_in1    (clk_i),
    .locked     (clk_lock),
    .clk_out1   (pll_clk)
);

assign cpu_clk = pll_clk & clk_lock; //for real
//assign cpu_clk = clk_i; // for trace

wire if_busy;
wire [31:0] if_pc;
wire [31:0] if_pc4;
wire [31:0] if_inst;
wire [1:0] if_jump;
wire if_guess_jump;

wire id_busy;
wire [31:0] id_pc;
wire [31:0] id_pc4;
wire [31:0] id_inst;
wire id_we;
wire [1:0] id_wd_sel;
wire [4:0] id_rd;
wire id_dram_we;
wire [31:0] id_imm;
wire [31:0] id_rd1;
wire [31:0] id_rd2;
wire id_alub_sel;
wire [31:0] id_alub;
wire [3:0] id_alu_op;
wire [4:0] id_rs1;
wire [4:0] id_rs2;
wire id_rf1;
wire id_rf2;
wire [1:0] id_jump;
wire id_guess_jump;

wire ie_busy;
wire [31:0] ie_pc;//this for trace
wire ie_we;
wire [1:0] ie_wd_sel;
wire [31:0] ie_pc4;
wire [4:0] ie_rd;
wire ie_dram_we;
wire [31:0] ie_rd2;
wire [31:0] ie_rd1;
wire [31:0] ie_alub;
wire [3:0] ie_alu_op;
wire ie_branch;
wire [31:0] ie_aluc;
wire [1:0] ie_jump;
wire ie_guess_jump;
wire [31:0] ie_imm;

wire im_busy;
wire [31:0] im_pc;//this for trace
wire im_we;
wire [1:0] im_wd_sel;
wire [31:0] im_pc4;
wire [4:0] im_rd;
wire im_dram_we;
wire [31:0] im_aluc;
wire [31:0] im_rd2;
wire [31:0] im_dram_rd;

wire iw_busy;
wire [31:0] iw_pc;//this for trace
wire iw_we;
wire [4:0] iw_wr;
wire [31:0] iw_wd;

wire stop;
wire hazard_1;
wire hazard_2;
wire [31:0] forward_1;
wire [31:0] forward_2;

wire flush;
wire [31:0] flush_pc;

ifetch U0_ifetch(
    .clk_i(cpu_clk),
    .rst_n_i(rst_n),
    .stop_i(stop),
    .flush_i(flush),
    .flush_pc_i(flush_pc),
    .jump_o(if_jump),
    .guess_jump_o(if_guess_jump),
    .pc_o(if_pc),
    .pc4_o(if_pc4),
    .inst_o(if_inst),
    .busy_o(if_busy)
);

idReg U0_idReg(
    .clk_i(cpu_clk),
    .rst_n_i(rst_n),
    .inst_i(if_inst),
    .pc_i(if_pc),
    .pc4_i(if_pc4),
    .stop_i(stop),
    .flush_i(flush),
    .inst_o(id_inst),
    .pc_o(id_pc),
    .pc4_o(id_pc4),
    .busy_i(if_busy),
    .busy_o(id_busy),
    .jump_i(if_jump),
    .guess_jump_i(if_guess_jump),
    .jump_o(id_jump),
    .guess_jump_o(id_guess_jump)
);

idw U0_idw( // idecode and iwrite_back
    .clk_i(cpu_clk),
    .inst_i(id_inst),
    .pc_i(id_pc),
    
    .we_i(iw_we),
    .wr_i(iw_wr),
    .wd_i(iw_wd),
    
    .rf_we_o(id_we),
    .wd_sel_o(id_wd_sel),
    .rd_o(id_rd),
    .dram_we_o(id_dram_we),
    .imm_o(id_imm),
    .rd1_o(id_rd1),
    .rd2_o(id_rd2),
    .alub_sel_o(id_alub_sel),
    .alu_op_o(id_alu_op),
    .rf1_o(id_rf1),
    .rf2_o(id_rf2),
    .rs1_o(id_rs1),
    .rs2_o(id_rs2)
);

assign id_alub = (id_alub_sel == 1'b1) ? id_imm :
                            (hazard_2) ? forward_2 : id_rd2;

exeReg U0_exeReg(
    .pc_i(id_pc),//this for trace
    .pc_o(ie_pc),// this for trace
    .clk_i(cpu_clk),
    .rst_n_i(rst_n),
    .rf_we_i(id_we),
    .wd_sel_i(id_wd_sel),
    .pc4_i(id_pc4),
    .rd_i(id_rd),
    .dram_we_i(id_dram_we),
    .rd2_i(
        hazard_2 ? forward_2 : id_rd2
    ),
    .rd1_i(
        hazard_1 ? forward_1 : id_rd1
    ),
    .alub_i(id_alub),
    .alu_op_i(id_alu_op),
    .stop_i(stop),
    .flush_i(flush),
    .rf_we_o(ie_we),
    .wd_sel_o(ie_wd_sel),
    .pc4_o(ie_pc4),
    .rd_o(ie_rd),
    .dram_we_o(ie_dram_we),
    .rd2_o(ie_rd2),
    .rd1_o(ie_rd1),
    .alub_o(ie_alub),
    .alu_op_o(ie_alu_op),
    .busy_i(id_busy),
    .busy_o(ie_busy),
    .jump_i(id_jump),
    .guess_jump_i(id_guess_jump),
    .jump_o(ie_jump),
    .guess_jump_o(ie_guess_jump),
    .imm_i(id_imm),
    .imm_o(ie_imm)
);

execute U0_execute(
    .rd1_i(ie_rd1),
    .alub_i(ie_alub),
    .alu_op_i(ie_alu_op),
    .branch_o(ie_branch),
    .aluc_o(ie_aluc)
);

memReg U0_memReg(
    .pc_i(ie_pc),//this for trace
    .pc_o(im_pc),// this for trace
    .clk_i(cpu_clk),
    .rst_n_i(rst_n),
    .rf_we_i(ie_we),
    .wd_sel_i(ie_wd_sel),
    .pc4_i(ie_pc4),
    .rd_i(ie_rd),
    .dram_we_i(ie_dram_we),
    .aluc_i(ie_aluc),
    .rd2_i(ie_rd2),
    .rf_we_o(im_we),
    .wd_sel_o(im_wd_sel),
    .pc4_o(im_pc4),
    .rd_o(im_rd),
    .dram_we_o(im_dram_we),
    .aluc_o(im_aluc),
    .rd2_o(im_rd2),
    .busy_i(ie_busy),
    .busy_o(im_busy)
);

mem_or_io U0_mem_or_io( //for real, equal to imemory step
    .clk_i(cpu_clk),
    .rst_n_i(rst_n),
    .addr_i(im_aluc),
    .we_i(im_dram_we),
    .din_i(im_rd2),
    .dial_i(dial_i),
    .dout_o(im_dram_rd),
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

//data_mem dmem( //for trace, equal to imemory step
//    .clk    (cpu_clk),            // input wire clka
//    .a      (im_aluc[17:2]),     // input wire [13:0] addra
//    .spo    (im_dram_rd),        // output wire [31:0] douta
//    .we     (im_dram_we),          // input wire [0:0] wea
//    .d      (im_rd2)         // input wire [31:0] dina
//);

//dram U0_dram( //for testbench
//    .clk    (clk_i),            // input wire clka
//    .a      (im_aluc[15:2]),     // input wire [13:0] addra
//    .spo    (im_dram_rd),        // output wire [31:0] douta
//    .we     (im_dram_we),          // input wire [0:0] wea
//    .d      (im_rd2)         // input wire [31:0] dina
//);

wire [31:0] im_wd = (im_wd_sel == 2'b00) ? im_pc4 :
                      (im_wd_sel == 2'b01) ? im_aluc: im_dram_rd;

wbReg U0_wbReg(
    .pc_i(im_pc),//this for trace
    .pc_o(iw_pc),// this for trace
    .clk_i(cpu_clk),
    .rst_n_i(rst_n),
    .rf_we_i(im_we),
    .wd_i(im_wd),
    .wr_i(im_rd),
    .rf_we_o(iw_we),
    .wd_o(iw_wd),
    .wr_o(iw_wr),
    .busy_i(im_busy),
    .busy_o(iw_busy)
);

stopCheck U0_stopCheck(
    .id_rf1_i(id_rf1),
    .id_rf2_i(id_rf2),
    .id_rs1_i(id_rs1),
    .id_rs2_i(id_rs2),
    .ie_wd_sel_i(ie_wd_sel),
    .ie_wd_i(
        (ie_wd_sel == 2'b00) ? ie_pc4 :
        (ie_wd_sel == 2'b01) ? ie_aluc : 32'b0
    ),
    .ie_we_i(ie_we),
    .ie_rd_i(ie_rd),
    .im_we_i(im_we),
    .im_rd_i(im_rd),
    .im_wd_i(im_wd),
    .iw_we_i(iw_we),
    .iw_rd_i(iw_wr),
    .iw_wd_i(iw_wd),
    .stop_o(stop),
    .hazard_1_o(hazard_1),
    .hazard_2_o(hazard_2),
    .forward_1_o(forward_1),
    .forward_2_o(forward_2)
);

flushCheck U0_flushCheck(
    .jump_i(ie_jump),
    .guess_jump_i(ie_guess_jump),
    .branch_i(ie_branch),
    .flush_o(flush)
);
assign flush_pc = (ie_jump == 2'b10) ? ie_aluc :
                  (ie_jump == 2'b01) ? (ie_branch == 1'b1 ? ie_imm : ie_pc4)
                                     : 32'b0;

//for trace
//assign debug_wb_have_inst = iw_busy;
//assign debug_wb_pc = iw_pc;
//assign debug_wb_ena = iw_we;
//assign debug_wb_value = iw_wd;
//assign debug_wb_reg = iw_wr;

endmodule