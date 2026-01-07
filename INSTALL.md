# Installation and Usage Instructions

This document explains how to compile and run the Molecular Dynamics code.

---

## Requirements

To compile and run the code, you need:

- A Unix/Linux environment
- A Fortran compiler (tested with `gfortran`)
- `make` (optional, if a Makefile is provided)

---

## Compilation

1. Move to the `src/` directory:

2. Compile the program using gfortran: gfortran module_read_distances.f90 module_energies.f90 module_acceleration.f90 main.f90 -o main

---

## Execution

Make sure the input file (for example inp.txt) is present in the working directory.Run the program with: ./main

The program produces output files that may include:

- dyn.out: file containing the kinetic, potential, and total energies

- Optional trajectory files in XYZ format for visualization


