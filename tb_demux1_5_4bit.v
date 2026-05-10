`timescale 1ns/1ps

module tb_demux1_5_4bit;

reg [3:0] D;
reg [2:0] S;
wire [3:0] Y0, Y1, Y2, Y3, Y4;

demux1_5_4bit uut (
    .D(D),
    .S(S),
    .Y0(Y0), .Y1(Y1), .Y2(Y2), .Y3(Y3), .Y4(Y4)
);

initial begin
    D = 4'b1010;

    S = 0; #10;
    S = 1; #10;
    S = 2; #10;
    S = 3; #10;
    S = 4; #10;
    S = 5; #10; // ???? ??????????

    D = 4'b0101;
    S = 2; #10;

    $stop;
end

endmodule