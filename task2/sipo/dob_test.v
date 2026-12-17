module dob_test;
reg clk;
reg rst;
reg s_in;
wire [8:0] p_out;

dob dut(.clk(clk),
        .rst(rst),
        .s_in(s_in),
        .p_out(p_out)
);

always #5 clk=~clk;
initial begin
$monitor("clk=%b|rst=%b|s_in=%b|p_out=%b",clk,rst,s_in,p_out);
clk=0;
rst=1;
#10;
rst=0;
s_in=1;
#10;
s_in=0;
#10;
s_in=0;
#10;
s_in=1;
#10;
s_in=1;
#10;
s_in=1;
#10;
s_in=0;
#10;
s_in=0;
#10;
s_in=0;
#10;
$finish;
end
endmodule
