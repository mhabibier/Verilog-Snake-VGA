`timescale 1ns/1ps

module tb_snake_position;

    // 1. Deklarasi Sinyal
    reg clk;
    reg rst;
    reg game_enable;
    reg [1:0] direction;
    wire [9:0] head_x;
    wire [9:0] head_y;

    // Parameter Arah (Sesuai modul Anda)
    localparam UP=2'b00, DOWN=2'b01, LEFT=2'b10, RIGHT=2'b11;

    // 2. Instansiasi Unit Under Test (UUT)
    snake_position dut (
        .clk(clk),
        .rst(rst),
        .game_enable(game_enable),
        .direction(direction),
        .head_x(head_x),
        .head_y(head_y)
    );

    // 3. Generate Clock (Kita pakai clock lambat simulasi agar terbaca)
    // Periode 10ns
    initial begin
        clk = 0;
        forever #5 clk = ~clk; 
    end

    // 4. Skenario Pengujian
    initial begin
        // --- A. INISIALISASI ---
        rst = 1;
        game_enable = 0;
        direction = RIGHT; // Default arah
        #20;
        
        // Lepas Reset
        @(negedge clk);
        rst = 0;
        $display("Time %0t: Reset Done. Pos: (%d, %d)", $time, head_x, head_y);

        // --- B. TEST GERAK KANAN (RIGHT) ---
        // Aktifkan game
        @(negedge clk);
        game_enable = 1;
        direction = RIGHT;
        $display("Time %0t: Moving RIGHT...", $time);

        // Biarkan jalan 3 langkah (3 clock cycle)
        repeat (3) @(posedge clk); 
        
        // Cek posisi (Harusnya X nambah 30 pixel)
        #1;
        $display("Time %0t: Pos after RIGHT: (%d, %d)", $time, head_x, head_y);


        // --- C. TEST GERAK BAWAH (DOWN) ---
        @(negedge clk);
        direction = DOWN;
        $display("Time %0t: Moving DOWN...", $time);

        // Biarkan jalan 3 langkah
        repeat (3) @(posedge clk);

        // Cek posisi (Harusnya Y nambah 30 pixel)
        #1;
        $display("Time %0t: Pos after DOWN: (%d, %d)", $time, head_x, head_y);


        // --- D. TEST GERAK KIRI (LEFT) ---
        @(negedge clk);
        direction = LEFT;
        $display("Time %0t: Moving LEFT...", $time);

        repeat (2) @(posedge clk);
        #1;
        $display("Time %0t: Pos after LEFT: (%d, %d)", $time, head_x, head_y);


        // --- E. TEST STOP (PAUSE) ---
        @(negedge clk);
        game_enable = 0;
        $display("Time %0t: Game Paused (Enable=0)...", $time);

        repeat (5) @(posedge clk);
        #1;
        $display("Time %0t: Pos after PAUSE: (%d, %d) -> Should be same", $time, head_x, head_y);

        $stop;
    end

endmodule
