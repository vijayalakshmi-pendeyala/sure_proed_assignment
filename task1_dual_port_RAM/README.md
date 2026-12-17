# Dual-Port RAM Design and Verification

## 1. Objective

Design and verify a 32-bit × 256-location True Dual-Port RAM using the generic RAM implementation provided in the [verilog-basics repository](https://github.com/s-bear/verilog-basics).

The design is implemented using Verilog HDL without using vendor-specific RAM or BRAM IP.

## 2. Design Specifications

| Parameter | Specification |
|---|---|
| Data Width | 32 bits |
| Memory Depth | 256 locations |
| Address Width | 8 bits |
| Port A | Write |
| Port B | Read |

## 3. Project Structure

```text
Dual_Port_RAM/
│
├── ram_dp.v
├── ram_dp_generic.v
├── tb_ram_basic.v
├── tb_ram_auto.v
└── README.md
```

## 4. RAM Architecture

The RAM consists of two independent ports accessing a shared memory array.

- **Port A:** Used to write data into the memory.
- **Port B:** Used to read data from the memory.

The memory contains 256 locations, with each location storing 32-bit data.

## 5. Part 3.1 – Basic RAM Simulation

A basic testbench was developed to demonstrate:

- Writing data to address 10 and reading it through Port B.
- Writing different data to address 20 and reading it back.
- Accessing different addresses through both ports.

### Simulation Results

| Address | Written Data | Read Data |
|---|---|---|
| 10 | 12345678 | 12345678 |
| 20 | ABCDEF12 | ABCDEF12 |
| 30 | 55555555 | Write verified |

### Read Latency

The simulation waveform confirms that the read data becomes available after the next positive edge of the read clock.

**Observed Read Latency: One clock edge.**

## 6. Part 3.2 – Automatic Memory Test

A self-checking testbench was developed to verify all 256 memory locations.

### Write Operation

Incremental data is written sequentially into all memory locations.

- Address 0 → 00000000
- Address 1 → 00000001
- Address 2 → 00000002
- ...
- Address 255 → 000000FF

All memory locations are written before the readback phase begins.

### Read Operation

Port B reads all 256 memory locations sequentially from address 0 to address 255.

### Data Verification

For every address, the expected data is calculated and compared with the received RAM output.

An error counter tracks any mismatches and reports the address, expected data, and received data.

## 7. Final
