// file: param.v
`ifndef CPU_PARAM
`define CPU_PARAM

    // syntax: `define <macro name> <parameter>
    `define ADD     4'b0000
    `define SUB     4'b0001
    `define AND     4'b0010
    `define OR      4'b0011
    `define XOR     4'b0100
    `define SLL     4'b0101
    `define SRL     4'b0110
    `define SRA     4'b0111
    `define BEQ     4'b1000
    `define BNE     4'b1001
    `define BLT     4'b1010
    `define BGE     4'b1011
    `define SEL_B   4'b1100
    `define OP_R    7'b0110011
    `define OP_I    7'b0010011
    `define OP_LW   7'b0000011
    `define OP_JALR 7'b1100111
    `define OP_S    7'b0100011
    `define OP_B    7'b1100011
    `define OP_U    7'b0110111
    `define OP_J    7'b1101111
`endif
