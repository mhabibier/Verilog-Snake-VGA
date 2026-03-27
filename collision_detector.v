module collision_detector (
    input  wire [9:0] head_x,
    input  wire [9:0] head_y,
    output wire collision
);
    assign collision = (head_x >= 640) || (head_y >= 480);
endmodule

