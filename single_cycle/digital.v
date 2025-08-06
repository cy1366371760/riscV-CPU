module digital(
        input clk_i,
        input rst_n_i,
        input [31:0] data_i,
        input we_i,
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

parameter [15:0]num_ca = 16'b0010100000010010;
parameter [15:0]num_cb = 16'b1101100001100000;
parameter [15:0]num_cc = 16'b1101000000000100;
parameter [15:0]num_cd = 16'b1000011010010010;
parameter [15:0]num_ce = 16'b0000001010111010;
parameter [15:0]num_cf = 16'b0010000010001110;
parameter [15:0]num_cg = 16'b0001000010000011;

reg [2:0] num = 3'd0;
reg [29:0] cnt; 

reg [31:0] led_data;

wire [3:0] ps = (num == 3'd0) ? led_data[3:0] :
                 (num == 3'd1) ? led_data[7:4] : 
                 (num == 3'd2) ? led_data[11:8] : 
                 (num == 3'd3) ? led_data[15:12] : 
                 (num == 3'd4) ? led_data[19:16] : 
                 (num == 3'd5) ? led_data[23:20] :
                 (num == 3'd6) ? led_data[27:24] : 
                 (num == 3'd7) ? led_data[31:28] : 4'd0;

reg [7:0] led_en;

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i)
        led_en <= 8'b00000000;
    else begin
        case(num)
            3'd0: led_en <= 8'b11111110;
            3'd1: led_en <= 8'b11111101;
            3'd2: led_en <= 8'b11111011;
            3'd3: led_en <= 8'b11110111;
            3'd4: led_en <= 8'b11101111;
            3'd5: led_en <= 8'b11011111;
            3'd6: led_en <= 8'b10111111;
            3'd7: led_en <= 8'b01111111;
            default: led_en <= 8'b00000000;
        endcase
    end
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i)
        led_data <= 32'h00000000;
    else if(we_i)
        led_data <= data_i;
    else
        led_data <= led_data;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i) begin
        num <= 3'd0;
        cnt <= 40'd0;
    end
    else if(cnt == 40'd50000) begin
        cnt <= 0;
        if(num == 3'd7)
            num <= 3'd0;
        else
            num <= num + 3'd1;
    end
    else cnt <= cnt + 40'd1;
end

assign led_ca_o = num_ca[ps];
assign led_cb_o = num_cb[ps];
assign led_cc_o = num_cc[ps];
assign led_cd_o = num_cd[ps];
assign led_ce_o = num_ce[ps];
assign led_cf_o = num_cf[ps];
assign led_cg_o = num_cg[ps];
assign led_dp_o = 1'b1;
assign led_en_o = led_en;

endmodule
