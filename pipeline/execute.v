`include "param.v"
module execute(
        input [31:0] rd1_i,
        input [31:0] alub_i,
        input [3:0] alu_op_i,
        output wire branch_o,
        output reg [31:0] aluc_o
    );

always @(*) begin
    case(alu_op_i)
        `ADD: aluc_o =  rd1_i + alub_i;
        `SUB, `BEQ, `BNE, `BLT, `BGE: aluc_o = rd1_i + ~alub_i + 1'b1;
        `AND: aluc_o = rd1_i & alub_i;
        `OR:  aluc_o = rd1_i | alub_i;
        `XOR: aluc_o = rd1_i ^ alub_i;
        `SLL: begin
             aluc_o = alub_i[0] ? {{rd1_i[30:0]}, 1'b0} : rd1_i;
             aluc_o = alub_i[1] ? {{aluc_o[29:0]}, 2'b0} : aluc_o;
             aluc_o = alub_i[2] ? {{aluc_o[27:0]}, 4'b0} : aluc_o;
             aluc_o = alub_i[3] ? {{aluc_o[23:0]}, 8'b0} : aluc_o;
             aluc_o = alub_i[4] ? {{aluc_o[15:0]}, 16'b0} : aluc_o;
        end
        `SRL: begin
             aluc_o = alub_i[0] ? {1'b0, rd1_i[31:1]} : rd1_i;
             aluc_o = alub_i[1] ? {2'b0, aluc_o[31:2]} : aluc_o;
             aluc_o = alub_i[2] ? {4'b0, aluc_o[31:4]} : aluc_o;
             aluc_o = alub_i[3] ? {8'b0, aluc_o[31:8]} : aluc_o;
             aluc_o = alub_i[4] ? {16'b0, aluc_o[31:16]} : aluc_o;
        end
        `SRA: begin
             aluc_o = alub_i[0] ? {rd1_i[31], rd1_i[31:1]} : rd1_i;
             aluc_o = alub_i[1] ? {{2{aluc_o[31]}}, aluc_o[31:2]} : aluc_o;
             aluc_o = alub_i[2] ? {{4{aluc_o[31]}}, aluc_o[31:4]} : aluc_o;
             aluc_o = alub_i[3] ? {{8{aluc_o[31]}}, aluc_o[31:8]} : aluc_o;
             aluc_o = alub_i[4] ? {{16{aluc_o[31]}}, aluc_o[31:16]} : aluc_o;
        end
        default: aluc_o = alub_i;
    endcase
end

assign branch_o = ((alu_op_i == `BEQ && aluc_o == 32'b0)
                 || (alu_op_i == `BNE && aluc_o != 32'b0)
                 || (alu_op_i == `BLT && aluc_o[31] == 1'b1)
                 || (alu_op_i == `BGE && aluc_o[31] == 1'b0)) ? 1'b1 : 1'b0;

endmodule
