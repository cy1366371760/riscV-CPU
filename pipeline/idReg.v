module idReg(
    input rst_n_i,
    input clk_i,
    input stop_i,
    input flush_i,
    input busy_i,
    input [31:0] inst_i,
    input [31:0] pc_i, 
    input [31:0] pc4_i,  
    input [1:0]jump_i,
    input guess_jump_i,
    output reg [31:0] inst_o,
    output reg [31:0] pc_o,
    output reg [31:0] pc4_o,
    output reg busy_o,
    output reg [1:0] jump_o,
    output reg guess_jump_o
);

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        busy_o <= 1'b0;
    else if(flush_i)
        busy_o <= 1'b0;
    else if(stop_i)
        busy_o <= busy_o;
    else
        busy_o <= 1'b1;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        inst_o <= 32'b0;
    else if(flush_i)
        inst_o <= 32'b0;
    else if(stop_i)
        inst_o <= inst_o;
    else
        inst_o <= inst_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        pc_o <= 32'b0;
    else if(flush_i)
        pc_o <= 32'b0;    
    else if(stop_i)
        pc_o <= pc_o;
    else
        pc_o <= pc_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i)
        pc4_o <= 32'b0;
    else if(flush_i)
        pc4_o <= 32'b0;
    else if(stop_i)
        pc4_o <= pc4_o;
    else
        pc4_o <= pc4_i;
end

always @(posedge clk_i or negedge rst_n_i) begin
    if(~rst_n_i || ~busy_i) begin
        jump_o <= 2'b00;
        guess_jump_o <= 1'b0;
    end
    else if(flush_i) begin
        jump_o <= 2'b00;
        guess_jump_o <= 1'b0;
    end
    else if(stop_i) begin
        jump_o <= jump_o;
        guess_jump_o <= guess_jump_o;
    end
    else begin
        jump_o <= jump_i;
        guess_jump_o <= guess_jump_i;
    end
end

endmodule
