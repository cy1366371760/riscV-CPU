`include "param.v"
module regfile(
        input clk_i,
        input [4:0] raddr1_i,
        input [4:0] raddr2_i,
        input we_i,
        input [4:0] waddr_i,
        input [31:0] wdata_i,
        output [31:0] rdata1_o,
        output [31:0] rdata2_o
    );

reg [31:0] reg_array[31:0];

always @(posedge clk_i) begin
    if(we_i)
        reg_array[waddr_i] <= wdata_i;
end

assign rdata1_o = (raddr1_i == 5'b0) ? 32'b0 : reg_array[raddr1_i];
assign rdata2_o = (raddr2_i == 5'b0) ? 32'b0 : reg_array[raddr2_i];
endmodule
