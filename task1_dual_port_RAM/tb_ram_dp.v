`timescale 1ns/1ps

module tb_ram_basic;

reg clk;

// Port A - Write signals
reg write_en;
reg [7:0] write_addr;
reg [31:0] write_data;

// Port B - Read signals
reg read_en;
reg [7:0] read_addr;
wire [31:0] read_data;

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
initial begin
    clk = 0;
end

always #5 clk = ~clk;

// Test sequence
initial begin

    // Initialize signals
    write_en = 0;
    write_addr = 0;
    write_data = 0;

    read_en = 0;
    read_addr = 0;

    // Test 1: Write address 10
    @(negedge clk);
    write_en = 1;
    write_addr = 8'd10;
    write_data = 32'h12345678;

    // Stop writing
    @(negedge clk);
    write_en = 0;

    // Test 2: Read address 10
    read_en = 1;
    read_addr = 8'd10;

    @(posedge clk);
    #1;
    $display("Address = %d, Read Data = %h",
             read_addr, read_data);

    // Test 3: Write address 20
    @(negedge clk);
    write_en = 1;
    write_addr = 8'd20;
    write_data = 32'hABCDEF12;

    @(negedge clk);
    write_en = 0;

    // Test 4: Read address 20
    read_addr = 8'd20;

    @(posedge clk);
    #1;
    $display("Address = %d, Read Data = %h",
             read_addr, read_data);

    // Test 5: Different addresses on both ports
    @(negedge clk);
    write_en = 1;
    write_addr = 8'd30;
    write_data = 32'h55555555;

    read_addr = 8'd10;

    @(posedge clk);
    #1;
    $display("Port A writing address 30");
    $display("Port B reading address 10 = %h",
             read_data);

    @(negedge clk);
    write_en = 0;
    read_en = 0;

    #10;
    $display("Basic RAM test completed");

    $finish;

end
