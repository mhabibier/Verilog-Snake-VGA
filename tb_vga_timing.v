`timescale 1ns/1ps

module tb_vga_timing;

    // 1. Deklarasi Sinyal
    reg clk;
    reg rst;
    wire hsync, vsync;
    wire [9:0] x, y;
    wire video_on;

    // 2. Instansiasi Unit Under Test (UUT)
    vga_timing dut (
        .clk(clk),
        .rst(rst),
        .hsync(hsync),
        .vsync(vsync),
        .x(x),
        .y(y),
        .video_on(video_on)
    );

    // 3. Generate Clock 25 MHz (PENTING!)
    // Periode 25MHz = 40ns (20ns HIGH, 20ns LOW)
    initial begin
        clk = 0;
        forever #20 clk = ~clk; 
    end

    // 4. Skenario Pengujian
    initial begin
        // A. Inisialisasi
        rst = 1;
        #100;       // Tahan reset sebentar
        rst = 0;    // Lepas reset
        $display("Simulasi Dimulai: Clock 25MHz");

        // B. Simulasi 2 Baris Horizontal Penuh
        // 1 baris VGA = 800 pixel clock. 
        // 800 pixel * 40ns = 32.000ns per baris.
        // Kita jalankan 70.000ns untuk melihat 2x HSYNC.
        #70000; 
        
        // C. Simulasi Frame (Opsional - makan waktu lama)
        // Jika ingin melihat VSYNC, Anda butuh 16.000.000 ns (16ms)
        // Uncomment baris di bawah ini jika ingin melihat 1 frame penuh:
        // #17000000; 

        $stop;
    end

    // 5. Monitoring (Opsional: Agar terlihat di console/transcript)
    // Menampilkan pesan saat HSYNC aktif (Logika Active Low biasanya)
    always @(negedge hsync) begin
        $display("Time %0t: HSYNC Activated (End of Line detected at y=%d)", $time, y);
    end

    // Menampilkan pesan saat VSYNC aktif
    always @(negedge vsync) begin
        $display("Time %0t: VSYNC Activated (End of Frame detected)", $time);
    end

endmodule
