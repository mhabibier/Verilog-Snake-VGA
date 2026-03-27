
module top_snake (
    input  wire clk,
    input  wire rst,
    input  wire btn_up, btn_down, btn_left, btn_right,
    output wire hsync, vsync,
    output wire [2:0] rgb
);
    wire [9:0] x,y;
    wire video_on;
    wire [1:0] dir;
    wire game_en;
    wire [9:0] hx, hy, fx, fy;
    wire coll;

    vga_timing vga(clk, rst, hsync, vsync, x, y, video_on);
    direction_fsm dirfsm(clk, rst, btn_up, btn_down, btn_left, btn_right, dir);
    snake_position snake(clk, rst, game_en, dir, hx, hy);
    collision_detector col(hx, hy, coll);
    game_state_fsm game(clk, rst, btn_up|btn_down|btn_left|btn_right, coll, game_en);
    food_lfsr food(clk, rst, coll, fx, fy);
    pixel_generator pix(video_on, x, y, hx, hy, fx, fy, rgb);
endmodule
