
module vga_timing (
    input  wire clk,
    input  wire rst,
    output reg  hsync,
    output reg  vsync,
    output reg [9:0] x,
    output reg [9:0] y,
    output wire video_on
);
    // 640x480@60Hz (25MHz)
    localparam H_VISIBLE=640, H_FRONT=16, H_SYNC=96, H_BACK=48;
    localparam V_VISIBLE=480, V_FRONT=10, V_SYNC=2,  V_BACK=33;
    localparam H_TOTAL = H_VISIBLE+H_FRONT+H_SYNC+H_BACK;
    localparam V_TOTAL = V_VISIBLE+V_FRONT+V_SYNC+V_BACK;

    reg [9:0] hcnt, vcnt;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            hcnt<=0; vcnt<=0;
        end else begin
            if (hcnt == H_TOTAL-1) begin
                hcnt <= 0;
                vcnt <= (vcnt == V_TOTAL-1) ? 0 : vcnt+1;
            end else hcnt <= hcnt+1;
        end
    end

    always @(*) begin
        hsync = ~(hcnt >= H_VISIBLE+H_FRONT &&
                  hcnt <  H_VISIBLE+H_FRONT+H_SYNC);
        vsync = ~(vcnt >= V_VISIBLE+V_FRONT &&
                  vcnt <  V_VISIBLE+V_FRONT+V_SYNC);
    end

    assign video_on = (hcnt < H_VISIBLE) && (vcnt < V_VISIBLE);

    always @(*) begin
        x = hcnt;
        y = vcnt;
    end
endmodule
