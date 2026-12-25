# Synchronous FIFO Design Using Verilog HDL

## 1. Project Overview

This project focuses on the design and functional verification of a Synchronous FIFO (First-In First-Out) memory using Verilog HDL.

A FIFO is a memory storage structure in which the first data written is the first data read. The design uses a common clock for both read and write operations.

The FIFO design includes memory storage, read and write pointers, synchronous reset, and Full and Empty status flags.

## 2. Design Specifications

| Parameter | Description |
|---|---|
| Design Name | Synchronous FIFO |
| HDL | Verilog |
| Data Width | 8 bits |
| Memory Depth | 8 locations |
| Total Memory | 64 bits |
| Usable FIFO Capacity | 7 entries |
| Clock | Single Clock |
| Reset | Synchronous, Active High |
| Write Enable | wr_enb |
| Read Enable | rd_enb |
| Status Flags | Full and Empty |

**Note:** One memory location is reserved to distinguish between Full and Empty conditions. Therefore, the usable FIFO capacity is 7 entries.

## 3. Features

- Synchronous FIFO architecture.
- 8-bit data width.
- 8 memory locations.
- Independent read and write enable signals.
- 3-bit read and write pointers.
- Synchronous active-high reset.
- Full and Empty flag generation.
- Verilog testbench for functional verification.

## 4. Design Methodology

### 4.1 Write Operation

- Writing is controlled by the `wr_enb` signal.
- When `wr_enb` is HIGH and the FIFO is not FULL, input data is stored in memory.
- The write pointer increments after every successful write operation.

### 4.2 Read Operation

- Reading is controlled by the `rd_enb` signal.
- When `rd_enb` is HIGH and the FIFO is not EMPTY, data is retrieved from memory.
- The read pointer increments after every successful read operation.
- Data is available at the `data_out` port.

### 4.3 Full Flag Generation

The FULL flag indicates that the FIFO has reached its usable capacity.

The condition used in the design is:

`assign full = ((wr_ptr + 1'b1) == rd_ptr);`

### 4.4 Empty Flag Generation

The EMPTY flag indicates that no valid data is available for reading.

The condition used in the design is:

`assign empty = (wr_ptr == rd_ptr);`

### 4.5 Reset Operation

The design uses a synchronous active-high reset.

When reset is asserted:
- Read pointer is reset to zero.
- Write pointer is reset to zero.
- Output data is cleared.
- All memory locations are initialized to zero.

## 5. Project Directory Structure

```text
Synchronous-FIFO/
│
├── fifo.v
├── fifo_tb.v
├── waveform.png
└── README.md
```

| File | Description |
|---|---|
| fifo.v | Verilog RTL design |
| fifo_tb.v | Verilog testbench |
| waveform.png | ModelSim simulation waveform |
| README.md | Project documentation |

## 6. Tools and Technologies

The following tools were used:

- **Intel Quartus II 13.0 SP1 (64-bit):** RTL compilation.
- **ModelSim:** Functional simulation and waveform analysis.
- **EDA Playground:** Online Verilog simulation.

## 7. Simulation and Verification

The FIFO design was verified using a Verilog testbench.

### Test Scenarios

1. Reset operation.
2. Writing seven data values into the FIFO.
3. Enabling the read operation.
4. Reading seven data values sequentially.
5. Verifying FIFO data order.
6. Checking Empty flag behaviour.

### Expected Data Sequence

**Write Data:**
```text
01 → 02 → 03 → 04 → 05 → 06 → 07
```

**Read Data:**
```text
01 → 02 → 03 → 04 → 05 → 06 → 07
```

The simulation waveform demonstrates sequential write and read operations and verifies FIFO ordering.

## 8. Simulation Waveform

The ModelSim waveform is included in this repository as:

`waveform.png`

It demonstrates:
- Clock and reset behaviour.
- Write enable and read enable signals.
- Input and output data.
- FIFO Empty flag behaviour.

## 9. Compilation Results

The Verilog RTL design was successfully compiled using Intel Quartus II 13.0 SP1.

Functional simulation was performed using ModelSim and EDA Playground.

## 10. Future Scope

The following improvements can be explored in the future:

- Parameterized FIFO design with configurable data width and depth.
- Overflow and underflow detection.
- Advanced verification using a self-checking testbench.
- FPGA hardware implementation.
- ASIC design implementation using the RTL-to-GDSII flow.
- Physical design exploration using OpenLane / OpenROAD.

## 11. Author

**Vandan Patel**

Project: Synchronous FIFO Design and Verification Using Verilog HDL.

---

⭐ If you find this project useful, consider giving this repository a star!
