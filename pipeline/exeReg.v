module exeReg(
    input rst_n_i,
    input clk_i,
    input rf_we_i,
    input [1:0] wd_sel_i,
    input [31:0] pc4_i,
    input [4:0] rd_i,
    input dram_we_i,
    input [31:0] rd2_i,
    input [31:0] rd1_i,
    input [31:0] alub_i,
    input [3:0] alu_op_i,
    input busy_i,
    input [31:0] pc_i, //this for trace
    input stop_i,
    input [1:0] jump_i,
    input guess_jump_i,
    input [31:0] imm_i,
    input flush_i,
    output reg [31:0] pc_o, //this for trace
    output reg rf_we_o,
    output reg [1:0] wd_sel_o,
    output reg [31:0] pc4_o,
    output reg [4:0] rd_o,
    output reg dram_we_o,
    output reg [31:0] rd2_o,
    output reg [31:0] rd1_o,
    output reg [31:0] alub_o,
    output reg [3:0] alu_op_o,
    output reg busy_o,
    output reg [1:0] jump_o,
    output reg guess_jump_o,
    output reg [31:0] imm_o
);

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        busy_o <= 1'b0;
    else if(stop_i || flush_i)
        busy_o <= 1'b0;
    else
        busy_o <= 1'b1;
end

always @(posedge clk_i or negedge rst_n_i) begin // this for trace
    if(~rst_n_i || ~busy_i)
        pc_o <= 32'b0;
    else if(stop_i || flush_i)
        pc_o <= 32'b0;
    else
        pc_o <= pc_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        rf_we_o <= 1'b0;
    else if(stop_i || flush_i)
        rf_we_o <= 1'b0;
    else
        rf_we_o <= rf_we_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        wd_sel_o <= 2'b0;
    else if(stop_i || flush_i)
        wd_sel_o <= 2'b0;
    else
        wd_sel_o <= wd_sel_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        pc4_o <= 32'b0;
    else if(stop_i || flush_i)
        pc4_o <= 32'b0;
    else
        pc4_o <= pc4_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        rd_o <= 5'b0;
    else if(stop_i || flush_i)
        rd_o <= 5'b0;
    else
        rd_o <= rd_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        dram_we_o <= 1'b0;
    else if(stop_i || flush_i)
        dram_we_o <= 1'b0;
    else
        dram_we_o <= dram_we_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        rd2_o <= 32'b0;
    else if(stop_i || flush_i)
        rd2_o <= 32'b0;
    else
        rd2_o <= rd2_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        rd1_o <= 32'b0;
    else if(stop_i || flush_i)
        rd1_o <= 32'b0;
    else
        rd1_o <= rd1_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        alub_o <= 32'b0;
    else if(stop_i || flush_i)
        alub_o <= 32'b0;
    else
        alub_o <= alub_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        alu_op_o <= 4'b0;
    else if(stop_i || flush_i)
        alu_op_o <= 4'b0;
    else
        alu_op_o <= alu_op_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i) begin
        jump_o <= 2'b00;
        guess_jump_o <= 1'b0;
    end
    else if(stop_i || flush_i) begin
        jump_o <= 2'b00;
        guess_jump_o <= 1'b0;
    end
    else begin
        jump_o <= jump_i;
        guess_jump_o <= guess_jump_i;
    end
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        imm_o <= 32'b0;
    else if(stop_i || flush_i)
        imm_o <= 32'b0;
    else
        imm_o <= imm_i;
end

endmodule