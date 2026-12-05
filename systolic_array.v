module systolic_array(
    input [7:0] A11,A12,A13,
    input [7:0] A21,A22,A23,
    input [7:0] A31,A32,A33,

    input [7:0] B11,B21,B31,
    input [7:0] B12,B22,B32,
    input [7:0] B13,B23,B33,

    input clk,rst,
    output done,

    output [17:0] C11,C12,C13,
    output [17:0] C21,C22,C23,
    output [17:0] C31,C32,C33
);

    // ---------- done / enable ----------
    reg [3:0] cnt;
    reg done_r;
    wire en;

    assign en   = ~done_r;
    assign done = done_r;

    always @(posedge clk) begin
        if(rst) begin
            cnt    <= 0;
            done_r <= 0;
        end
        else if(!done_r) begin
            cnt <= cnt + 1'b1;
            if(cnt == 4'd7)
                done_r <= 1'b1;
        end
    end

    // ---------- shift register outputs ----------
    wire [7:0] a1,a2,a3;
    wire [7:0] b1,b2,b3;

    shift_register SA1(
        .in1(A11),.in2(A12),.in3(A13),
        .clk(clk),.rst(rst),.out(a1)
    );
    shift_register_1dff SA2(
        .in1(A21),.in2(A22),.in3(A23),
        .clk(clk),.rst(rst),.out(a2)
    );
    shift_register_2dff SA3(
        .in1(A31),.in2(A32),.in3(A33),
        .clk(clk),.rst(rst),.out(a3)
    );

    shift_register SB1(
        .in1(B11),.in2(B21),.in3(B31),
        .clk(clk),.rst(rst),.out(b1)
    );
    shift_register_1dff SB2(
        .in1(B12),.in2(B22),.in3(B32),
        .clk(clk),.rst(rst),.out(b2)
    );
    shift_register_2dff SB3(
        .in1(B13),.in2(B23),.in3(B33),
        .clk(clk),.rst(rst),.out(b3)
    );

    // ---------- MAC outputs ----------
    // x1..x9 = B going down, y1..y9 = A going right
    wire [7:0] x1,x2,x3,x4,x5,x6,x7,x8,x9;
    wire [7:0] y1,y2,y3,y4,y5,y6,y7,y8,y9;

    // ---------- nine MACs ----------
    // Row 1
    mac MAC1(.A(a1),.B(b1),.clk(clk),.rst(rst),.en(en),.X(x1),.Y(y1),.C(C11));
    mac MAC2(.A(y1),.B(b2),.clk(clk),.rst(rst),.en(en),.X(x2),.Y(y2),.C(C12));
    mac MAC3(.A(y2),.B(b3),.clk(clk),.rst(rst),.en(en),.X(x3),.Y(y3),.C(C13));

    // Row 2
    mac MAC4(.A(a2),.B(x1),.clk(clk),.rst(rst),.en(en),.X(x4),.Y(y4),.C(C21));
    mac MAC5(.A(y4),.B(x2),.clk(clk),.rst(rst),.en(en),.X(x5),.Y(y5),.C(C22));
    mac MAC6(.A(y5),.B(x3),.clk(clk),.rst(rst),.en(en),.X(x6),.Y(y6),.C(C23));

    // Row 3
    mac MAC7(.A(a3),.B(x4),.clk(clk),.rst(rst),.en(en),.X(x7),.Y(y7),.C(C31));
    mac MAC8(.A(y7),.B(x5),.clk(clk),.rst(rst),.en(en),.X(x8),.Y(y8),.C(C32));
    mac MAC9(.A(y8),.B(x6),.clk(clk),.rst(rst),.en(en),.X(x9),.Y(y9),.C(C33));

endmodule

module shift_register(
    input [7:0] in1,in2,in3,
    input clk,rst,
    output reg [7:0] out
);

    wire [7:0] in[2:0];
    reg [1:0] i;

    assign in[0]=in1;
    assign in[1]=in2;
    assign in[2]=in3;

    always @(posedge clk) begin
        if(rst) begin
            out<=0;
            i<=0;
        end
        else if(i<3) begin
            out<=in[i];
            i<=i+1'b1;
        end
        else
        out<=0;
    end

endmodule


module shift_register_1dff(
    input [7:0] in1,in2,in3,
    input clk,rst,
    output reg [7:0] out
);

    wire [7:0] in[2:0];
    reg [1:0] i;
    reg [7:0] out_p;

    assign in[0]=in1;
    assign in[1]=in2;
    assign in[2]=in3;

    always @(posedge clk) begin
        if(rst) begin
            out_p<=0;
            i<=0;
            out<=0;
        end
        else begin
            out<=out_p;

            if(i<3) begin
                out_p<=in[i];
                i<=i+1'b1;
            end
            else
            out_p<=0;
        end
    end

endmodule

module shift_register_2dff(
    input [7:0] in1,in2,in3,
    input clk,rst,
    output reg [7:0] out
);

    wire [7:0] in[2:0];
    reg [1:0] i;
    reg [7:0] out_p,temp;

    assign in[0]=in1;
    assign in[1]=in2;
    assign in[2]=in3;

    always @(posedge clk) begin
        if(rst) begin
            out_p<=0;
            temp<=0;
            i<=0;
            out<=0;
        end
        else begin
            out<=out_p;
            out_p<=temp;

            if(i<3) begin
                temp<=in[i];
                i<=i+1'b1;
            end
            else
            temp<=0;
        end
    end

endmodule

module mac(
    input [7:0] A,B,
    input rst,clk,en,
    output reg [7:0] X,Y,
    output reg [17:0] C
);

    wire [15:0] mult_out;
    assign mult_out = A*B;

    always @(posedge clk) begin
        if(rst) begin
            X<=0;
            Y<=0;
            C<=0;
        end
        else if(en) begin
            X<=B;
            Y<=A;
            C<=C+mult_out;
        end
    end

endmodule
