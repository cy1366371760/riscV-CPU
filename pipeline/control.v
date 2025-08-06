`include "param.v"
module control(
        input [6:0] funct7_i,
        input [2:0] funct3_i,
        input [6:0] opcode_i,
        output wire [2:0] imme_op_o,
        output wire [1:0] wd_sel_o,
        output wire rf_we_o,
        output wire alub_sel_o,
        output reg [3:0] alu_op_o,
        output wire dram_we_o,
        output wire rf1_o,
        output wire rf2_o
    );
                  
assign imme_op_o = (opcode_i == `OP_S) ? 3'b001 :
                   (opcode_i == `OP_B) ? 3'b010 :
                   (opcode_i == `OP_U) ? 3'b011 :
                   (opcode_i == `OP_J) ? 3'b100 : 3'b000;

assign wd_sel_o = (opcode_i == `OP_LW) ? 2'b10 :
                  (opcode_i == `OP_JALR || opcode_i == `OP_J) ? 2'b00 : 2'b01;

assign rf_we_o = (opcode_i == `OP_S || opcode_i == `OP_B) ? 1'b0 : 1'b1;

assign alub_sel_o = (opcode_i == `OP_R || opcode_i == `OP_B) ? 1'b0: 1'b1;

assign dram_we_o = (opcode_i == `OP_S) ? 1'b1 : 1'b0;

assign rf2_o = (opcode_i == `OP_I || opcode_i == `OP_LW || opcode_i == `OP_JALR || opcode_i == `OP_U || opcode_i == `OP_J) ? 1'b0 : 1'b1;
assign rf1_o = (opcode_i == `OP_U || opcode_i == `OP_J) ? 1'b0 : 1'b1;

always @(*) begin
    case(opcode_i)
    `OP_B: begin
        case(funct3_i)
            3'b000: alu_op_o = `BEQ;
            3'b001: alu_op_o = `BNE;
            3'b100: alu_op_o = `BLT;
            3'b101: alu_op_o = `BGE;
            default: alu_op_o = 4'b0;
        endcase
    end
    `OP_U, `OP_J: alu_op_o = `SEL_B;
    default: begin
        case(funct3_i)
            3'b000: alu_op_o = (opcode_i == `OP_R && funct7_i == 7'b0100000) ? `SUB : `ADD;
            3'b001: alu_op_o = `SLL;
            3'b010: alu_op_o = `ADD;
            3'b100: alu_op_o = `XOR;
            3'b101: alu_op_o = (funct7_i[5] == 1'b1) ? `SRA : `SRL;
            3'b110: alu_op_o = `OR;
            3'b111: alu_op_o = `AND;
            default alu_op_o = `ADD;
        endcase
    end
    endcase
end

endmodule
