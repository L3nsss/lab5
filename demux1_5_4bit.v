module demux1_5_4bit (
    input  [3:0] D,
    input  [2:0] S,
    output reg [3:0] Y0, Y1, Y2, Y3, Y4
);

always @(*) begin
    // ????????? ??? ??????
    Y0 = 4'b0000;
    Y1 = 4'b0000;
    Y2 = 4'b0000;
    Y3 = 4'b0000;
    Y4 = 4'b0000;

    case (S)
        3'd0: Y0 = D;
        3'd1: Y1 = D;
        3'd2: Y2 = D;
        3'd3: Y3 = D;
        3'd4: Y4 = D;
        default: ; // ?????? (??? 0)
    endcase
end

endmodule
