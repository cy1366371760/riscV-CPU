module memReg(
    input rst_n_i,
    input clk_i,
    input rf_we_i,
    input [1:0] wd_sel_i,
    input [31:0] pc4_i,
    input [4:0] rd_i,
    input dram_we_i,
    input [31:0] aluc_i,
    input [31:0] rd2_i,
    input busy_i,
    input [31:0] pc_i, // this for trace
    output reg [31:0] pc_o, // this for trace
    output reg rf_we_o,
    output reg [1:0] wd_sel_o,
    output reg [31:0] pc4_o,
    output reg [4:0] rd_o,
    output reg dram_we_o,
    output reg [31:0] aluc_o,
    output reg [31:0] rd2_o,
    output reg busy_o
);

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        busy_o <= 1'b0;
    else
        busy_o <= 1'b1;
end

always @(posedge clk_i or negedge rst_n_i) begin // this for trace
    if(~rst_n_i || ~busy_i)
        pc_o <= 32'b0;
    else
        pc_o <= pc_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        rf_we_o <= 1'b0;
    else
        rf_we_o <= rf_we_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        wd_sel_o <= 2'b0;
    else
        wd_sel_o <= wd_sel_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        pc4_o <= 32'b0;
    else
        pc4_o <= pc4_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        rd_o <= 5'b0;
    else
        rd_o <= rd_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        dram_we_o <= 1'b0;
    else
        dram_we_o <= dram_we_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        aluc_o <= 32'b0;
    else
        aluc_o <= aluc_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        rd2_o <= 32'b0;
    else
        rd2_o <= rd2_i;
end
endmodule
