# 16-bit RISC Computer on FPGA

A custom 16-bit computer built in Verilog for the Altera Cyclone III
(EP3C16F484C6). The project demonstrates how a custom CPU interacts with
hardware peripherals through a playable VGA arcade game.

## Architecture

- **CPU:** Custom 16-bit instruction set, eight registers, an ALU,
  an instruction decoder, and a control unit.
- **Memory:** Separate program ROM and data RAM. The ROM loads machine
  instructions from `software/program.hex`.
- **Memory-mapped I/O:** The CPU reads PS/2 keyboard state at `0xF0`
  and writes movement and firing commands to `0xF4`.
- **Graphics:** Dedicated Verilog modules handle VGA output at
  800 × 600, 60 Hz, along with sprites, collisions, scoring, and lives.

## Where to start

- [`computer_top.v`](computer_top.v) — top-level FPGA module
- [`rtl/cpu/`](rtl/cpu/) — CPU, datapath, and instruction control
- [`rtl/bus/io_controller.v`](rtl/bus/io_controller.v) — RAM and I/O address decoding
- [`rtl/video/computer_system.v`](rtl/video/computer_system.v) — system integration
- [`software/program.hex`](software/program.hex) — program loaded into ROM

## Build and run

1. Clone or download the repository.
2. Open `AR_Computer.qpf` in Quartus II 13.1 and compile the project.
3. Program the FPGA with the generated `.sof` file using Quartus Programmer.
4. Connect a VGA monitor and a PS/2 keyboard. Use **A** and **D** to move
   and **Space** to fire.
