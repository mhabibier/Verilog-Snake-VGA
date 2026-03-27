module direction_fsm (
    input  wire clk,
    input  wire rst,
    input  wire btn_up, btn_down, btn_left, btn_right,
    output reg  [1:0] direction
);
    localparam UP=2'b00, DOWN=2'b01, LEFT=2'b10, RIGHT=2'b11;

    always @(posedge clk or posedge rst) begin
        if (rst) direction <= RIGHT;
        else begin
            case (direction)
                UP:    if (btn_left) direction<=LEFT;
                       else if (btn_right) direction<=RIGHT;
                DOWN:  if (btn_left) direction<=LEFT;
                       else if (btn_right) direction<=RIGHT;
                LEFT:  if (btn_up) direction<=UP;
                       else if (btn_down) direction<=DOWN;
                RIGHT: if (btn_up) direction<=UP;
                       else if (btn_down) direction<=DOWN;
            endcase
        end
    end
endmodule

