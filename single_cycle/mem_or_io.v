module mem_or_io(
        input clk_i,
        input rst_n_i,
        input [31:0] addr_i,
        input we_i,
        input [31:0] din_i,
        input [23:0] dial_i,
        output [31:0] dout_o,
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
    
wire [31:0] waddr_ram_o = addr_i - 16'h4000;
wire [31:0] ram_data;
wire dial_sel = (addr_i == 32'hFFFFF070);
wire digital_sel = (addr_i == 32'hFFFFF000);
wire ram_sel = (~dial_sel) && (~digital_sel);
 
dram U0_dram( //for local
    .clk    (clk_i),            // input wire clka
    .a      (waddr_ram_o[15:2]),     // input wire [13:0] addra
    .spo    (ram_data),        // output wire [31:0] douta
    .we     (we_i & ram_sel),          // input wire [0:0] wea
    .d      (din_i)         // input wire [31:0] dina
);

digital U0_digital(
    .clk_i(clk_i),
    .rst_n_i(rst_n_i),
    .data_i(din_i),
    .we_i(we_i & digital_sel),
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

assign dout_o = (~we_i && dial_sel) ? {8'b0, dial_i}:
                 (ram_sel)  ? ram_data : 32'b0;

endmodule
