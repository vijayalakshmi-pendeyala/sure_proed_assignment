module dob_design(
input clk,
input rst,
input din,
output dout
);

localparam s0=4'd0;
localparam s1=4'd1;
localparam s2=4'd2;
localparam s3=4'd3;
localparam s4=4'd4;
localparam s5=4'd5;
localparam s6=4'd6;
localparam s7=4'd7;
localparam s8=4'd8;
localparam s9=4'd9;

reg [3:0] state;
reg [3:0]next_state;

//next state decision logic
always @(*) begin
    case(state)
        s0: next_state = din ? s1 : s0;
        s1: next_state = din ? s1 : s2;
        s2: next_state = din ? s1 : s3;
        s3: next_state = din ? s4 : s0;
        s4: next_state = din ? s5 : s2;
        s5: next_state = din ? s6 : s2;
        s6: next_state = din ? s1 : s7;
        s7: next_state = din ? s1 : s8;
        s8: next_state = din ? s4 : s9;
        s9: next_state = din ? s1 : s0;
        default: next_state = s0;
    endcase
end

//next state transition logic
always@(posedge clk or posedge rst)begin
if(rst)begin
state<=s0;
end else
state<=next_state;
end

//drive the output 
assign dout=(state==s9);

endmodule

