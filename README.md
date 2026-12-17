# The Rifqen-Nexus Project

This is a research project aimed to create a SoC which combines a 64-bit RISC-V CPU and a GPU on one chip, sharing a single pool of unified memory. Both the CPU and the GPU are designed to support FP32 arithmetic, parallel execution, matrix multiplication, and graphics, with the aim of using no Arm/x86 technology.

The design is written in Verilog, starting with the CPU's building blocks and growing toward the full system.

## Status

Early stage. Done so far:

- Integer register file (`cpu/register_int.v`). Testbench: `verify/reg_test_cpu.txt`

Planned: program counter, FP register file, decoder and ALU, a bus with memory and a UART, then the GPU.


## Core Contributors
- Afif Ali Saadman (Github: afifafifafifafifali, E-mail: afifsaadman2013@gmail.com)
## Building

```
make lint
make sim TB=tb_main
```

Requires Verilator 5 or newer.

## License

CERN-OHL-S-2.0. See `LICENSE`.