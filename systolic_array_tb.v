`timescale 1ns/1ps
module systolic_array_tb;

    reg [7:0] A11,A12,A13;
    reg [7:0] A21,A22,A23;
    reg [7:0] A31,A32,A33;

    reg [7:0] B11,B21,B31;
    reg [7:0] B12,B22,B32;
    reg [7:0] B13,B23,B33;

    reg clk,rst;
    wire done;

    wire [17:0] C11,C12,C13;
    wire [17:0] C21,C22,C23;
    wire [17:0] C31,C32,C33;

    systolic_array DUT(
        .A11(A11),.A12(A12),.A13(A13),
        .A21(A21),.A22(A22),.A23(A23),
        .A31(A31),.A32(A32),.A33(A33),

        .B11(B11),.B21(B21),.B31(B31),
        .B12(B12),.B22(B22),.B32(B32),
        .B13(B13),.B23(B23),.B33(B33),

        .clk(clk),.rst(rst),.done(done),

        .C11(C11),.C12(C12),.C13(C13),
        .C21(C21),.C22(C22),.C23(C23),
        .C31(C31),.C32(C32),.C33(C33)
    );

    initial begin
        clk=0;
        forever #5 clk=~clk;
    end

    initial $monitor("t=%0t rst=%b done=%b a1=%0d b1=%0d C11=%0d C33=%0d",
                     $time, rst, done, DUT.a1, DUT.b1, C11, C33);

    initial begin
        rst=1;

        A11=1; A12=2; A13=3;
        A21=4; A22=5; A23=6;
        A31=7; A32=8; A33=9;

        B11=9; B21=6; B31=3;
        B12=8; B22=5; B32=2;
        B13=7; B23=4; B33=1;

        #12 rst=0;              // release between clock edges

        wait(done);
        #1;

        $display("C MATRIX");
        $display("%0d %0d %0d",C11,C12,C13);
        $display("%0d %0d %0d",C21,C22,C23);
        $display("%0d %0d %0d",C31,C32,C33);

        #50;                    // confirm values stay stable
        $display("After extra cycles: C33=%0d", C33);
        $finish;
    end

    initial begin               // safety timeout
        #1000;
        $display("TIMEOUT: done never asserted");
        $finish;
    end

endmodule
