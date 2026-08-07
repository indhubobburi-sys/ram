# Verilog Single-Port RAM (8×8)

## Overview

This project implements an **8×8 Single-Port Random Access Memory (RAM)** using Verilog HDL. The RAM stores eight 8-bit values and supports synchronous write and synchronous read operations using a clock signal.

## Features

- 8 memory locations
- 8-bit data width
- 3-bit address bus
- Synchronous write operation
- Synchronous read operation
- Testbench included
- GTKWave simulation support

## Block Diagram

```
                +----------------------+
   clk -------->|                      |
   we --------->|                      |
   addr[2:0] -->|      8×8 RAM         |----> data_out[7:0]
   data_in ---->|                      |
                +----------------------+
```

## Inputs

| Signal | Width | Description |
|--------|------|-------------|
| clk | 1 | Clock |
| we | 1 | Write Enable |
| addr | 3 | Memory Address |
| data_in | 8 | Data Input |

## Output

| Signal | Width | Description |
|--------|------|-------------|
| data_out | 8 | Data Output |

## Memory Map

| Address | Stored Data |
|---------|-------------|
| 000–111 | 8-bit values |

## Files

- `ram.v` – RAM design
- `ram_tb.v` – Testbench
- `simulation/` – Waveform and simulation output

## Software Used

- Icarus Verilog
- GTKWave

## Compile

```bash
iverilog -o ram ram.v ram_tb.v
```

## Run

```bash
vvp ram
```

## View Waveform

```bash
gtkwave ram.vcd
```

## Expected Functionality

1. Write data into memory.
2. Read data from the same address.
3. Verify the stored values.

## Author

Your Name