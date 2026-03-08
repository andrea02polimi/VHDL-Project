# VHDL Sequence Completion Module

This repository contains the implementation of a hardware module developed for the final project of the **Digital Logic Networks** course.

The goal of the project is to design, using **VHDL**, a digital component that interacts with an external memory and processes a sequence of data values according to a specified algorithm. The module reads a sequence of words from memory, completes missing values, computes an associated credibility value for each element, and writes the resulting sequence back to memory. 

## Problem Description

The input sequence consists of **K words**, each represented by a byte stored in memory starting from a given address. A value equal to `0` represents a **missing value** rather than a valid data point.

The module processes the sequence as follows:

- Each zero value in the sequence is replaced with the **last previously observed non-zero value**.
- For every word in the sequence, the module computes a **credibility value `C`** stored in the byte immediately following the word in memory.
- When a word is non-zero, the credibility value is reset to **31**.
- When a zero value is encountered, the credibility value is **decremented** with respect to the previous one until it reaches **0**, after which it remains constant.

The processed sequence and the associated credibility values are written back to memory.

### Architecture

The hardware module:

- Is implemented entirely in **VHDL**
- Communicates with an external **single-port memory**
- Operates synchronously with a clock signal
- Uses control signals to manage the processing lifecycle

Main control signals include:

- `START`: begins the processing of the sequence
- `DONE`: signals the completion of the computation
- `ADDR`: starting address of the sequence in memory
- `K`: length of the sequence

The module reads input data from memory, processes the sequence according to the defined rules, and writes the resulting values and credibility indicators back into memory.

## Technical Constraints

- Hardware description written in **VHDL**
- Interaction with memory through a defined interface
- Fully synchronous design with clock-driven logic
- Reset signal used to initialize the module state
- Designed to pass an automated **testbench verification environment**.

## Learning Objectives

This project focuses on:

- hardware design using VHDL  
- finite state machine implementation  
- memory interfacing  
- synchronous digital system design  
- testing and validation through simulation
