module dob_testbench;
reg clk;
reg rst;
reg din;
wire dout;

dob_design uut(.clk(clk),
            .rst(rst),
            .din(din),
            .dout(dout)
);

always #5 clk=~clk; 

initial begin
 $monitor("Time=%0t rst=%b din=%b dout=%b",$time, rst, uut.din, uut.dout);

    clk = 0;
    rst=1;
    
    #10;
    rst = 0;
    // DOB sequence: 100111000
    din = 1; #10;
    din = 0; #10;
    din = 0; #10;
    din = 1; #10;
    din = 1; #10;
    din = 1; #10;
    din = 0; #10;
    din = 0; #10;
    din = 0; #10;
    din = 1; #10;
    din = 0; #10;

    $finish;
 end
endmodule
