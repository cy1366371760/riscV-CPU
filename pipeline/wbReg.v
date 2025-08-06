module wbReg(
    input rst_n_i,
    input clk_i,
    input rf_we_i,
    input [31:0] wd_i,
    input [4:0] wr_i,
    input [31:0] pc_i, // this for trace
    input busy_i,
    output reg [31:0] pc_o, // this for trace
    output reg rf_we_o,
    output reg [31:0] wd_o,
    output reg [4:0] wr_o,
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
        wd_o <= 32'b0;
    else
        wd_o <= wd_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        wr_o <= 5'b0;
    else
        wr_o <= wr_i;
end

endmodule
