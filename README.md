# Commercial Electronic Scale - PEPE-16 Assembly Firmware

A low-level system firmware designed and implemented in **Assembly language** for the 16-bit **PEPE-16 Processor architecture**, simulated within the **Logisim** environment, developed for the **Computer Architecture** course at the **University of Madeira** (2024/2025).

The program creates a state-machine driven software solution to automate and manage a commercial electronic scale system with a structural 30 kg weight limit threshold and precise 0.1 decimal verification matrices.

## Firmware Architecture & Logic Systems

The software structure operates as an asynchronous, event-driven loop managing memory-mapped I/O peripherals and safe execution flows:
- **State-Driven Menu Interface:** Orchestrates a master navigation tree mapping 4 core runtime states: *Use Scale*, *View Logs*, *Clear Logs*, and *Power Down* directly rendered into simulated displays.
- **Relational Product Database Mapping:** Seeds a hardcoded data array directly into RAM memory partitions containing alphanumeric string matrices (names), custom identification integers (codes), and fixed-point price-per-kg indices.
- **Dynamic Transaction Pipelines:** Intercepts real-time weight sensor updates and product codes to compute transaction price subtotals, managing multi-page directory structures via hardware control keys (e.g., `CHANGE` signals).
- **Peripheral Sanitization & Stack Control:** Implements defensive programming behaviors via modular initialization subroutines (e.g., `LimpaPerifericos`) using optimized stack pushing/popping mechanisms (`PUSH`/`POP`) to maintain stable execution scopes.
- **Persistence Log Database:** Houses a sequential transactional journal logging confirmed weights, matched item codes, and generated invoice receipts into memory tables for historical analysis.

## Repository Structure

```text
├── Processador.cir           # Full PEPE-16 processor schematic mapping logic in Logisim
├── projeto.asm               # Main Vasm/Assembly source code handling firmware routines
├── AC.pdf                    # Technical specifications, state machines, and flowcharts report
└── README.md                 # Project executive summary and system architecture profile
```

## Authors
- Guilherme Camacho Basílio