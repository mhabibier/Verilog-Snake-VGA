module food_lfsr (
    input  wire clk,
    input  wire rst,
    input  wire regen,
    output reg  [9:0] food_x,
    output reg  [9:0] food_y
);
    reg [15:0] lfsr;

    always @(posedge clk or posedge rst) begin
        if (rst) lfsr <= 16'hACE1;
        else if (regen)
            lfsr <= {lfsr[14:0], lfsr[15]^lfsr[13]^lfsr[12]^lfsr[10]};
    end

    always @(*) begin
        food_x = lfsr[9:0]  % 640;
        food_y = lfsr[15:6] % 480;
    end
endmodule

