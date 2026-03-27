
module pixel_generator (
    input  wire video_on,
    input  wire [9:0] x,
    input  wire [9:0] y,
    input  wire [9:0] head_x,
    input  wire [9:0] head_y,
    input  wire [9:0] food_x,
    input  wire [9:0] food_y,
    output reg  [2:0] rgb
);
    always @(*) begin
        if (!video_on) rgb = 3'b000;
        else if ((x>=head_x && x<head_x+10) &&
                 (y>=head_y && y<head_y+10))
            rgb = 3'b010; // snake (green)
        else if ((x>=food_x && x<food_x+8) &&
                 (y>=food_y && y<food_y+8))
            rgb = 3'b100; // food (red)
        else
            rgb = 3'b001; // background (blue)
    end
endmodule
