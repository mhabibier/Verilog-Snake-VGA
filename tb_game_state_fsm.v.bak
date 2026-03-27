`timescale 1ns/1ps

module tb_game_state_fsm;

    // 1. Deklarasi Sinyal
    reg clk;
    reg rst;
    reg start;
    reg collision;
    wire game_enable;

    // 2. Instansiasi Unit Under Test (UUT)
    game_state_fsm dut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .collision(collision),
        .game_enable(game_enable)
    );

    // 3. Generate Clock 100 MHz (Periode 10ns)
    initial begin
        clk = 0;
        forever #5 clk = ~clk; 
    end

    // 4. Skenario Pengujian yang Disinkronisasi
    initial begin
        // Inisialisasi awal
        rst = 1;
        start = 0;
        collision = 0;

        // Reset system (Tahan selama 20ns)
        #20;
        @(negedge clk); // Tunggu sisi negatif clock biar aman
        rst = 0;
        $display("Time %0t: Reset Released, State should be IDLE", $time);

        // --- TEST CASE 1: IDLE -> RUNNING ---
        // Tunggu beberapa siklus
        repeat (5) @(posedge clk); 
        
        // Berikan sinyal START (Disinkronkan dengan negedge)
        @(negedge clk);
        start = 1;
        $display("Time %0t: Start Button Pressed", $time);

        // Tahan tombol start selama 2 clock cycle (biar pasti kebaca)
        repeat (2) @(posedge clk); 
        
        // Lepas tombol start
        @(negedge clk);
        start = 0;
        $display("Time %0t: Start Button Released", $time);
        
        // Cek apakah game_enable nyala
        #1; 
        if (game_enable) $display("SUCCESS: Game is Running!");
        else $display("ERROR: Game failed to start.");


        // --- TEST CASE 2: RUNNING -> GAME OVER ---
        // Biarkan game berjalan sebentar (10 clock cycle)
        repeat (10) @(posedge clk);

        // Berikan sinyal COLLISION (Tabrakan)
        @(negedge clk);
        collision = 1;
        $display("Time %0t: Collision Detected!", $time);

        // Tahan sinyal collision
        repeat (2) @(posedge clk);
        
        // Lepas collision
        @(negedge clk);
        collision = 0;
        
        // Cek apakah game berhenti
        #1;
        if (!game_enable) $display("SUCCESS: Game Over state reached.");
        else $display("ERROR: Game is still running after collision.");

        // Selesai
        repeat (5) @(posedge clk);
        $stop;
    end

endmodule
