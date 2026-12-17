module dob(
input clk,
input rst,
input s_in,
output [8:0] p_out
);
reg [8:0] shift_reg;
always@(posedge clk)begin
if(rst)
shift_reg<=9'd0;
else
shift_reg<={shift_reg[7:0],s_in};
end
assign p_out=shift_reg;
endmodule
