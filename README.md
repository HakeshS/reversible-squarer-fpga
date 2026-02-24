# Reversible Squarer FPGA Implementation

## Overview

This project implements reversible squaring circuits using Verilog HDL.  
Two scalable architectures are developed and verified:

- 4-bit Reversible Squarer  
- 8-bit Reversible Squarer  

The objective is to study modular reversible arithmetic design and analyze scalability when increasing bit-width.

The implementation is verified through behavioral simulation using Xilinx Vivado.

---

## Architecture Overview

The reversible squarer is implemented using a partial-product-based architecture.

Each design consists of:

1. **Partial Product Generation**
   - Implemented using reversible gates such as:
     - Peres Gate
     - Hybrid New Gate (HNG)
   - Generates intermediate square terms.

2. **Summation Network**
   - Built using reversible half and full adders.
   - Accumulates partial products to generate the final squared output.

3. **Modular Design**
   - The architecture is modular.
   - Each functional block is separated into independent Verilog modules.
   - Enables structured scalability from 4-bit to 8-bit implementation.

The 8-bit squarer extends the 4-bit structure using a shift-and-sum methodology, increasing the number of partial products and summation stages.

---

## Tools Used

- Verilog HDL
- Xilinx Vivado
- Behavioral Simulation

---

## Folder Structure

### 4bit/

Contains:
- Reversible gate modules (HNG, Peres)
- Partial product generator
- Summation network
- Top squarer module
- Testbench
- Simulation waveform

### 8bit/

Contains:
- Scalable 8-bit reversible squarer
- Supporting reversible modules
- Testbench
- Simulation waveform

---

## Example Simulation Output

### 4-bit Squarer

Example:
Input: 4'b1010 (10)  
Output: 8'b01100100 (100)

### 8-bit Squarer

Example:
Input: 8'd15  
Output: 16'd225

Waveform screenshots are included inside the respective folders.

---

## Scalability Discussion

As the bit-width increases:

- Number of partial products increases.
- Summation network complexity increases.
- Gate count grows proportionally.
- Resource utilization increases after synthesis.

The modular architecture enables systematic scaling without altering the overall structural methodology.

---

## Future Improvements

- Garbage output optimization
- Quantum cost reduction
- Resource utilization and timing analysis
- Extension to higher bit-width designs (16-bit and beyond)
- Comparison with conventional irreversible squarer architectures

---

## Conclusion

This project demonstrates the implementation of modular reversible squaring architectures in Verilog and validates functional correctness through simulation. The design highlights structural scalability and provides a foundation for further research in reversible arithmetic and quantum-inspired digital design.
