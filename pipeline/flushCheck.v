module flushCheck(
    input [1:0] jump_i,
    input guess_jump_i,
    input branch_i,
    output flush_o
);

assign flush_o = (jump_i == 2'b10) ? 1'b1 :
                 (jump_i == 2'b00) ? 1'b0 :
                 (guess_jump_i == branch_i) ? 1'b0 : 1'b1;

endmodule
