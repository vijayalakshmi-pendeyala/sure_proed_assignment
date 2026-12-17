`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.12.2026 12:14:11
// Design Name: 
// Module Name: tb_ram_auto
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns/1ps

module tb_ram_auto;

reg clk;

// Port A - Write
reg write_en;
reg [7:0] write_addr;
reg [31:0] write_data;

// Port B - Read
reg read_en;
reg [7:0] read_addr;
wire [31:0] read_data;

// Test variables
integer i;
integer error_count;
reg [31:0] expected_data;

// RAM instantiation
ram_dp #(
    .DataWidth(32),
    .DataDepth(256),
    .AddrWidth(8),
    .MaskEnable(0),
    .VendorImpl("")
) dut (
    .write_clk(clk),
    .write_en(write_en),
    .write_addr(write_addr),
    .write_data(write_data),
    .write_mask(32'h0),

    .read_clk(clk),
    .read_en(read_en),
    .read_addr(read_addr),
    .read_data(read_data)
);

// Clock generation
initial clk = 0;
always #5 clk = ~clk;

initial begin

    // Initialize signals
    write_en = 0;
    write_addr = 0;
    write_data = 0;

    read_en = 0;
    read_addr = 0;

    error_count = 0;
    expected_data = 0;

    // =================================
    // STEP 1: WRITE ALL 256 LOCATIONS
    // =================================

    $display("--------------------------------");
    $display("STARTING MEMORY WRITE");
    $display("--------------------------------");

    for(i = 0; i < 256; i = i + 1) begin

        @(negedge clk);

        write_en = 1;
        write_addr = i;
        write_data = i;

    end

    // Complete final write
    @(negedge clk);
    write_en = 0;

    $display("All 256 locations written successfully");

    // =================================
    // STEP 2: READ ALL 256 LOCATIONS
    // =================================

    $display("--------------------------------");
    $display("STARTING MEMORY READ");
    $display("--------------------------------");

    read_en = 1;

    for(i = 0; i < 256; i = i + 1) begin

        @(negedge clk);
        read_addr = i;

        @(posedge clk);
        #1;

        // Calculate expected data
        expected_data = i;

        // =================================
        // STEP 3: CHECK DATA
        // =================================

        if(read_data !== expected_data) begin

            error_count = error_count + 1;

            $display("ERROR at Address: %0d", i);
            $display("Expected Data: %h", expected_data);
            $display("Received Data: %h", read_data);

        end

    end

    read_en = 0;

    // =================================
    // FINAL RESULT
    // =================================

    $display("--------------------------------");
    $display("MEMORY TEST COMPLETE");
    $display("Addresses tested : 256");
    $display("Errors           : %0d", error_count);

    if(error_count == 0)
        $display("RESULT           : PASS");
    else
        $display("RESULT           : FAIL");

    $display("--------------------------------");

    #10;
    $finish;

end

endmodule
