module ram8x8(
    input clk,
    input rst,

    input write_enable,
    input [2:0] write_address,
    input [7:0] data_in,

    input read_enable,
    input [2:0] read_address,

    output reg [7:0] data_out
);

reg [7:0] mem [7:0];

integer i;

always @(posedge clk or posedge rst)
begin
    if (rst)
    begin
        for (i = 0; i < 8; i = i + 1)
            mem[i] <= 8'b0;
        data_out <= 8'b0;
    end
    else
    begin
        if (write_enable)
            mem[write_address] <= data_in;

        if (read_enable)
            data_out <= mem[read_address];
    end
end

endmodule
