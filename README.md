# Verilog Lab 2 — 27 Digital Design Modules on DE10-Lite FPGA

Complete collection of **27 Verilog RTL designs** (adders, subtractors, combinational circuits, flip-flops, shift registers, and counters) with **26 self-contained testbenches**, **Vivado RTL Analysis schematics**, **VCD simulation waveforms**, and a **unified Terasic DE10-Lite (`10M50DAF484C7G`) top-level wrapper** that lets you switch between all 27 designs with a single flash.

## Automated checks

The [SystemVerilog smoke test](tb/logic_check.sv) checks the full adder, comparator and multiplexer across all eight three-bit input vectors. All 24 comparisons passed in ModelSim. The comparator uses two inputs, so each comparator pair appears twice. The remaining lab exercises retain their original testbenches.

```sh
vlib work
vlog rtl/full_adder.v rtl/comparator.v rtl/mux2X1.v tb/logic_check.sv
vsim -c work.logic_check -do "run -all; quit -f"
```

[Full portfolio regression](https://github.com/Aman4231/DE10_Lite_Portfolio/blob/main/RESULTS.md)

## Folder Structure

```text
Verilog/
├── rtl/                     # 27 clean Verilog RTL modules
├── tb/                      # 26 Verilog testbenches ($monitor + $display)
├── fpga/de10_lite/          # Unified DE10-Lite Quartus project (.qpf, .qsf, wrapper)
├── outputs/
│   ├── all_lab2_schematics.pdf   # All 27 RTL schematics merged (28 pages)
│   ├── all_lab2_schematics.html  # Offline browsable version
│   ├── schematics_svg/           # Individual vector SVGs
│   └── waveforms/                # 26 VCD simulation dumps
├── .gitignore
└── README.md
```

## DE10-Lite Controls

- **`SW[9:5]`** — Selects which design is active (`00`–`26`), displayed on **`HEX5`–`HEX4`**.
- **`SW[4:0]`** — Design inputs (raw `SW[3:0]` shown on `HEX2`, `SW[4]` on `HEX3`).
- **`KEY[0]`** — Reset (active-LOW pushbutton).
- **`KEY[1]`** — Load input for `bidir` (`24`).
- **`LEDR[9]`** — `1 Hz` clock heartbeat (derived from `MAX10_CLK1_50`).
- **`LEDR[8:0]` & `HEX1`–`HEX0`** — Live outputs of the selected design.

## Design Selector Map (`SW[9:5]`)

| `SW[9:5]` | ID | Module | Inputs (`SW[4:0]` / `KEY`) | Outputs |
| :---: | :---: | :--- | :--- | :--- |
| `00000` | `00` | `half_adder` | `SW[1]=a`, `SW[0]=b` | `LEDR[0]=sum`, `LEDR[1]=cout`, `HEX1/HEX0` |
| `00001` | `01` | `full_adder` | `SW[2]=a`, `SW[1]=b`, `SW[0]=cin` | `LEDR[0]=sum`, `LEDR[1]=cout`, `HEX1/HEX0` |
| `00010` | `02` | `half_sub` | `SW[1]=a`, `SW[0]=b` | `LEDR[0]=diff`, `LEDR[1]=borrow`, `HEX1/HEX0` |
| `00011` | `03` | `full_sub` | `SW[2]=a`, `SW[1]=b`, `SW[0]=bin` | `LEDR[0]=diff`, `LEDR[1]=bout`, `HEX1/HEX0` |
| `00100` | `04` | `ripple_4bit` | `SW[4:3]=a[1:0]`, `SW[2:1]=b[1:0]`, `SW[0]=cin` | `LEDR[3:0]=sum`, `LEDR[4]=cout`, `HEX1/HEX0` |
| `00101` | `05` | `look_ahead` | `SW[4:3]=a[1:0]`, `SW[2:1]=b[1:0]`, `SW[0]=cin` | `LEDR[3:0]=sum`, `LEDR[4]=cout`, `HEX1/HEX0` |
| `00110` | `06` | `sub_adder` | `SW[4:3]=a[1:0]`, `SW[2:1]=b[1:0]`, `SW[0]=mode` | `LEDR[3:0]=sum`, `LEDR[4]=cout`, `HEX1/HEX0` |
| `00111` | `07` | `encoder4x2` | `SW[3:0]={d4,d3,d2,d1}` | `LEDR[1:0]={y2,y1}`, `HEX0` |
| `01000` | `08` | `priority_encoder4x2` | `SW[3:0]={d4,d3,d2,d1}` | `LEDR[1:0]={y2,y1}`, `LEDR[2]=valid`, `HEX1/HEX0` |
| `01001` | `09` | `decoder2x4` | `SW[1:0]={d2,d1}` | `LEDR[3:0]={y4..y1}`, `HEX0` |
| `01010` | `10` | `mux2X1` | `SW[2]=s`, `SW[1]=d2`, `SW[0]=d1` | `LEDR[0]=y`, `HEX0` |
| `01011` | `11` | `comparator` | `SW[1]=a`, `SW[0]=b` | `LEDR[2:0]={g,e,l}`, `HEX0` |
| `01100` | `12` | `sr` | `SW[1]=s`, `SW[0]=r` (1 Hz clk) | `LEDR[0]=q`, `HEX0` |
| `01101` | `13` | `dff` | `SW[0]=d` (1 Hz clk) | `LEDR[0]=q`, `HEX0` |
| `01110` | `14` | `tff` | `SW[0]=t` (1 Hz clk) | `LEDR[0]=q`, `HEX0` |
| `01111` | `15` | `jk` | `SW[1]=j`, `SW[0]=k` (1 Hz clk) | `LEDR[0]=q`, `HEX0` |
| `10000` | `16` | `buffer_reg` | `SW[3:0]=data_in`, `KEY[0]=rst` (1 Hz clk) | `LEDR[3:0]=data_out`, `HEX0` |
| `10001` | `17` | `siso` | `SW[0]=data_in`, `KEY[0]=rst` (1 Hz clk) | `LEDR[0]=data_out`, `HEX0` |
| `10010` | `18` | `sipo` | `SW[0]=data_in`, `KEY[0]=rst` (1 Hz clk) | `LEDR[3:0]=data_out`, `HEX0` |
| `10011` | `19` | `piso` | `SW[3:0]=data_in`, `SW[4]=load`, `KEY[0]=rst` (1 Hz clk) | `LEDR[0]=data_out`, `HEX0` |
| `10100` | `20` | `pipo` | `SW[3:0]=data_in`, `KEY[0]=rst` (1 Hz clk) | `LEDR[3:0]=data_out`, `HEX0` |
| `10101` | `21` | `ring` | `KEY[0]=rst` (1 Hz clk) | `LEDR[3:0]=data_out`, `HEX0` |
| `10110` | `22` | `johnson` | `KEY[0]=rst` (1 Hz clk) | `LEDR[3:0]=data_out`, `HEX0` |
| `10111` | `23` | `bidir_circular` | `SW[0]=mode`, `KEY[0]=rst` (1 Hz clk) | `LEDR[3:0]=data_out`, `HEX0` |
| `11000` | `24` | `bidir` | `SW[3:0]=data_in`, `SW[4]=mode`, `KEY[1]=load`, `KEY[0]=rst` | `LEDR[3:0]=data_out`, `HEX0` |
| `11001` | `25` | `up_down` | `SW[0]=mode`, `KEY[0]=rst` (1 Hz clk) | `LEDR[1:0]=count`, `HEX0` |
| `11010` | `26` | `mod12` | `SW[0]=mode`, `KEY[0]=rst` (1 Hz clk) | `LEDR[3:0]=count`, `HEX0` |

## Run on DE10-Lite (Quartus Prime Lite)

1. Open `fpga/de10_lite/de10_lite_lab2.qpf` in **Quartus Prime Lite** (with MAX 10 device support).
2. Click **Processing → Start Compilation**.
3. Open **Tools → Programmer** → **Hardware Setup → USB-Blaster [USB-0]**.
4. Program the generated `output_files/de10_lite_lab2.sof` onto the board.
5. Flip `SW[9:5]` from `00000` to `11010` to demo every design live!

## Schematics

- [All 27 RTL Schematics (PDF)](outputs/all_lab2_schematics.pdf)
- [All 27 RTL Schematics (Offline HTML)](outputs/all_lab2_schematics.html)
