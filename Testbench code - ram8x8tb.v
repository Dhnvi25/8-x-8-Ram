`timescale 1ns / 1ps

module ram8x8tb;
//inputs
reg clk, rst, write_enable, read_enable;
reg [2:0] write_address;
reg [7:0] data_in;
reg [2:0] read_address;
//output
wire [7:0] data_out;

ram8x8 dut (
        .clk(clk),
        .rst(rst),
        .write_enable(write_enable),
        .write_address(write_address),
        .data_in(data_in),
        .read_enable(read_enable),
        .read_address(read_address),
        .data_out(data_out)
    );
always #5 clk = ~clk;
initial begin
    clk = 0;
    end
initial begin
    rst = 1;
    write_enable = 0;
    read_enable = 0;
    write_address = 0;
    read_address = 0;
    data_in = 0;
    
    #10;
    rst = 0;
    @(posedge clk);
        write_enable = 1;
        write_address = 3'd0;
        data_in = 8'hAA;
    @(posedge clk);
        write_address = 3'd3;
        data_in = 8'h55;
    @(posedge clk); 
        write_address = 3'd7;
        data_in = 8'hFF;
    @(posedge clk);
        write_enable = 0; 
        read_enable = 1; read_address = 3'd0;
    @(posedge clk);
        read_address = 3'd3;
    @(posedge clk);
        read_address = 3'd7;
    @(posedge clk);
        read_address = 3'd5;
   end
   
initial begin
    $monitor("Time = %0t | WE = %b   WA = %d   DIN = %h | RE = %b   RA = %d   DOUT = %h",
        $time,
        write_enable,
        write_address,
        data_in,
        read_enable,
        read_address,
        data_out );
    end

endmodule
