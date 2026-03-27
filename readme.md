# 🐍 Snake Game FPGA — VGA Display

> Perancangan dan Simulasi Game Snake Berbasis VGA Menggunakan FPGA

---

## 📋 Deskripsi Proyek

Proyek ini mengimplementasikan game Snake klasik pada FPGA menggunakan Verilog HDL dengan output display VGA resolusi **640x480 @ 60Hz**. Sistem dirancang menggunakan arsitektur berbasis **Finite State Machine (FSM)** dan **datapath** yang terbagi dalam beberapa submodul yang saling terhubung.

---

## 🏗️ System Architecture

![System Architecture](sistem_arsitektur.png)

Sistem terdiri dari beberapa komponen utama:

- **CLK & RST** — Clock utama dan reset sistem
- **VGA Timing** — Sync generator untuk sinyal HSYNC, VSYNC, dan koordinat piksel (x, y)
- **Direction FSM** — Decoder input tombol menjadi arah gerak ular
- **Game FSM** — Control path untuk state IDLE → RUN → OVER
- **Collision Logic** — Deteksi tabrakan kepala ular dengan dinding
- **Snake Position** — Menyimpan dan memperbarui koordinat kepala ular
- **Food LFSR** — Linear Feedback Shift Register untuk posisi makanan acak
- **Pixel Generator** — Menentukan warna RGB setiap piksel secara real-time

---

## 🔄 FSM Design

### Game State FSM

![Game State FSM](game_state.png)

Tiga state utama:

- **IDLE** — Kondisi awal, snake tidak bergerak, menunggu input
- **RUN** — Game berjalan, snake bergerak, sistem memantau tabrakan
- **OUT** — Game over karena tabrakan, permainan berhenti

### Snake Position FSM

![Snake Position FSM](snake_position.png)

- **START** — Posisi awal snake ditentukan
- **IDLE** — Snake aktif, posisi diperbarui setiap clock
- **OUT** — Snake berhenti saat game over

### Direction FSM

![Direction FSM](direction.png)

Empat state arah: **UP (00)**, **DOWN (01)**, **LEFT (10)**, **RIGHT (11)**  
Perubahan arah berlawanan langsung (misal UP → DOWN) **tidak diperbolehkan**.

---

## 🗂️ Struktur Modul

| Modul              | File                   | Fungsi                                       |
| ------------------ | ---------------------- | -------------------------------------------- |
| Top Module         | `top_snake.v`          | Menghubungkan seluruh submodul               |
| VGA Timing         | `vga_timing.v`         | Generator sinyal HSYNC, VSYNC, koordinat x,y |
| Direction FSM      | `direction_fsm.v`      | Mengolah input tombol arah                   |
| Game State FSM     | `game_state_fsm.v`     | Mengatur state permainan                     |
| Food Generator     | `food_lfsr.v`          | Posisi makanan acak via LFSR                 |
| Snake Position     | `snake_position.v`     | Posisi dan pergerakan snake                  |
| Collision Detector | `collision_detector.v` | Deteksi tabrakan dengan dinding              |
| Pixel Generator    | `pixel_generator.v`    | Output warna RGB ke layar                    |

---

## 🖥️ Hasil Sintesis Quartus (FPGA)

![Hasil Sintesis Quartus](hasil_sintesis_quartus.png)

Ringkasan penggunaan sumber daya FPGA:

| Modul                   | ALUT  | Register |
| ----------------------- | ----- | -------- |
| top_snake (keseluruhan) | 219   | 59       |
| pixel_generator         | 93    | —        |
| food_lfsr               | 64    | 16       |
| direction_fsm           | kecil | —        |
| collision_detector      | kecil | —        |
| game_state_fsm          | kecil | —        |

**I/O Pins:** 11 pin

---

## ⚡ Hasil Implementasi ASIC (Qflow/GDS)

| Parameter              | Nilai      |
| ---------------------- | ---------- |
| Total Cell & Core Area | 1.53 × 10⁹ |
| Maximum Delay          | 3,7991 ns  |
| Frekuensi Maksimum     | ~263 MHz   |
| Total Nets             | 1017       |
| Total Routes           | 6791       |

Layout fisik berhasil di-generate **DRC Clean** tanpa error atau pelanggaran desain.

---

## 🎮 Cara Penggunaan

### Kebutuhan Hardware

- FPGA Board (Altera/Intel series)
- Monitor dengan input VGA
- Kabel VGA
- 4 Push Button (UP, DOWN, LEFT, RIGHT)

### Kebutuhan Software

- **Quartus** (untuk sintesis & implementasi FPGA)
- **ModelSim** (untuk simulasi & verifikasi)

### Langkah Menjalankan di FPGA

**1. Clone repository ini:**

```bash
git clone https://github.com/usernameKamu/snake-game-fpga.git
cd snake-game-fpga
```

**2. Buka Quartus:**

- File → Open Project → pilih `quartus/top_snake.qpf`

**3. Compile project:**

- Klik **Processing → Start Compilation**
- Pastikan tidak ada error

**4. Upload ke FPGA:**

- Sambungkan FPGA board via USB
- Klik **Tools → Programmer**
- Pilih file `.sof` dari folder `output_files/`
- Klik **Start**

**5. Sambungkan hardware:**

- Hubungkan kabel VGA dari FPGA ke monitor
- Sambungkan 4 push button ke pin yang sesuai (lihat `.qsf` untuk pin assignment)

### Langkah Simulasi di ModelSim

**1. Buka ModelSim**

**2. Buat project baru:**

- File → New → Project → arahkan ke folder `src/`

**3. Tambahkan semua file `.v`:**

- Add Existing File → pilih semua file di folder `src/`

**4. Compile:**

```
Compile → Compile All
```

**5. Jalankan simulasi:**

```
Simulate → Start Simulation → pilih modul yang ingin disimulasikan
```

### Kontrol Permainan

| Tombol        | Fungsi                     |
| ------------- | -------------------------- |
| **BTN_UP**    | Gerak ke atas / Start game |
| **BTN_DOWN**  | Gerak ke bawah             |
| **BTN_LEFT**  | Gerak ke kiri              |
| **BTN_RIGHT** | Gerak ke kanan             |
| **RST**       | Reset / mulai ulang game   |

### Aturan Permainan

- Snake dimulai di posisi tengah layar **(320, 240)**
- Makan makanan (kotak merah) untuk menambah skor
- Makanan muncul di posisi acak setelah dimakan
- Game over jika snake menabrak dinding
- Tekan **RST** untuk main ulang

---

## 🛠️ Tools yang Digunakan

- **ModelSim** — Simulasi & Waveform Analysis
- **Quartus** — Sintesis & Implementasi FPGA
- **Qflow** — Implementasi ASIC / GDS Layout
- **Verilog HDL** — Bahasa deskripsi perangkat keras

---
