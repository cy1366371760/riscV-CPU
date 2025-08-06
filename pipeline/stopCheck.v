module stopCheck(
    input id_rf1_i,
    input id_rf2_i,
    input [4:0] id_rs1_i,
    input [4:0] id_rs2_i,
    input ie_we_i,
    input [1:0] ie_wd_sel_i,
    input [4:0] ie_rd_i,
    input [31:0] ie_wd_i,
    input im_we_i,
    input [4:0] im_rd_i,
    input [31:0] im_wd_i,
    input iw_we_i,
    input [4:0] iw_rd_i,
    input [31:0] iw_wd_i,
    output wire stop_o,
    output wire hazard_1_o,
    output wire hazard_2_o,
    output wire [31:0] forward_1_o,
    output wire [31:0] forward_2_o
);

wire hazard_a1 = (id_rs1_i == ie_rd_i && id_rs1_i != 5'b0) && id_rf1_i && ie_we_i;
wire hazard_a2 = (id_rs2_i == ie_rd_i && id_rs2_i != 5'b0) && id_rf2_i && ie_we_i;
wire hazard_b1 = (id_rs1_i == im_rd_i && id_rs1_i != 5'b0) && id_rf1_i && im_we_i;
wire hazard_b2 = (id_rs2_i == im_rd_i && id_rs2_i != 5'b0) && id_rf2_i && im_we_i;
wire hazard_c1 = (id_rs1_i == iw_rd_i && id_rs1_i != 5'b0) && id_rf1_i && iw_we_i;
wire hazard_c2 = (id_rs2_i == iw_rd_i && id_rs2_i != 5'b0) && id_rf2_i && iw_we_i;

assign stop_o = (hazard_a1 || hazard_a2) && (ie_wd_sel_i == 2'b10);

assign hazard_1_o = (hazard_a1 || hazard_b1 || hazard_c1);
assign hazard_2_o = (hazard_a2 || hazard_b2 || hazard_c2);

assign forward_1_o = hazard_a1 ? ie_wd_i :
                   hazard_b1 ? im_wd_i :
                   hazard_c1 ? iw_wd_i : 32'b0;
                   
assign forward_2_o = hazard_a2 ? ie_wd_i :
                   hazard_b2 ? im_wd_i :
                   hazard_c2 ? iw_wd_i : 32'b0;

endmodule
