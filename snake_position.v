
module snake_position (
    input  wire clk,
    input  wire rst,
    input  wire game_enable,
    input  wire [1:0] direction,
    output reg  [9:0] head_x,
    output reg  [9:0] head_y
);
    localparam STEP=10'd10;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            head_x <= 320;
            head_y <= 240;
        end else if (game_enable) begin
            case (direction)
                2'b00: head_y <= head_y - STEP; // UP
                2'b01: head_y <= head_y + STEP; // DOWN
                2'b10: head_x <= head_x - STEP; // LEFT
                2'b11: head_x <= head_x + STEP; // RIGHT
            endcase
        end
    end
endmodule
