module game_state_fsm (
    input  wire clk,
    input  wire rst,
    input  wire start,
    input  wire collision,
    output reg  game_enable
);
    localparam IDLE=2'b00, RUN=2'b01, OVER=2'b10;
    reg [1:0] state;

    always @(posedge clk or posedge rst) begin
        if (rst) state <= IDLE;
        else begin
            case (state)
                IDLE: if (start) state <= RUN;
                RUN:  if (collision) state <= OVER;
                OVER: state <= OVER;
            endcase
        end
    end

    always @(*) begin
        game_enable = (state == RUN);
    end
endmodule

