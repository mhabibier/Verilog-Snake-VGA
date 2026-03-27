`timescale 1ns/1ps

module tb_direction_fsm;

    // 1. Deklarasi Sinyal
    reg clk;
    reg rst;
    reg btn_up, btn_down, btn_left, btn_right;
    wire [1:0] direction;

    // Parameter untuk memudahkan pembacaan (Sama dengan di modul FSM)
    localparam UP=2'b00, DOWN=2'b01, LEFT=2'b10, RIGHT=2'b11;

    // 2. Instansiasi DUT
    direction_fsm dut (
        .clk(clk),
        .rst(rst),
        .btn_up(btn_up),
        .btn_down(btn_down),
        .btn_left(btn_left),
        .btn_right(btn_right),
        .direction(direction)
    );

    // 3. Generate Clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Periode 10ns
    end

    // 4. Skenario Pengujian Sinkron
    initial begin
        // Inisialisasi
        rst = 1;
        btn_up = 0; btn_down = 0; btn_left = 0; btn_right = 0;
        
        // Reset System
        #20;
        @(negedge clk); // Tunggu clock turun baru lepas reset
        rst = 0;
        $display("Time %0t: Reset Done. Initial Dir: %b", $time, direction);

        // --- SKENARIO 1: Tes Perputaran Normal (Right -> Up -> Left -> Down) ---
        
        // 1. Tekan UP
        @(negedge clk); // Sinkronisasi input
        btn_up = 1;
        @(negedge clk); // Tahan 1 siklus
        btn_up = 0;     // Lepas
        #1; // Delay dikit biar output update
        if(direction == UP) $display("PASS: Turned UP");
        else $display("FAIL: Expected UP, got %b", direction);

        // 2. Tekan LEFT
        repeat(2) @(negedge clk); // Jeda sebentar
        btn_left = 1;
        @(negedge clk);
        btn_left = 0;
        #1;
        if(direction == LEFT) $display("PASS: Turned LEFT");
        else $display("FAIL: Expected LEFT, got %b", direction);

        // 3. Tekan DOWN
        repeat(2) @(negedge clk);
        btn_down = 1;
        @(negedge clk);
        btn_down = 0;
        #1;
        if(direction == DOWN) $display("PASS: Turned DOWN");
        else $display("FAIL: Expected DOWN, got %b", direction);

        // --- SKENARIO 2: Tes Proteksi Balik Arah (Down -> Up = INVALID) ---
        
        // 4. Tekan UP (Padahal lagi menghadap DOWN)
        repeat(2) @(negedge clk);
        $display("TEST: Trying to reverse direction (Down -> Up)...");
        btn_up = 1;
        @(negedge clk);
        btn_up = 0;
        #1;
        
        if(direction == DOWN) $display("PASS: Valid! Direction stayed DOWN (Ignore Reverse).");
        else $display("FAIL: Logic Error! Direction changed to %b", direction);

        // --- SKENARIO 3: Kembali ke RIGHT ---
        repeat(2) @(negedge clk);
        btn_right = 1;
        @(negedge clk);
        btn_right = 0;
        #1;
        if(direction == RIGHT) $display("PASS: Turned RIGHT");

        $stop;
    end

endmodule
