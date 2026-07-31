# Print A Character

A simple x86 Assembly boot sector project that prints a single character using BIOS interrupt.

This is the first step in my x86 Assembly Journey.

---

## Overview

In this project, we create a minimal bootable program that runs directly on x86 real mode.

The goal is to understand:

- How BIOS loads a boot sector
- How the CPU starts executing Assembly code
- How BIOS interrupts work
- How to print a character using BIOS video services

---

## Source Code

This project uses:

- 16-bit Real Mode
- BIOS Video Interrupt (`INT 0x10`)
- Boot Sector format

---

## How It Works

### 1. Set CPU Mode

```asm
[bits 16]
```

Tells the assembler that the code uses 16-bit instructions.

---

### 2. Set Origin Address

```asm
org 0x7c00
```

The BIOS loads the boot sector at memory address `0x7C00`.

The CPU starts executing the bootloader from this location.

---

### 3. Select BIOS Video Function

```asm
mov ah, 0x0e
```

Selects the BIOS teletype output function.

This function prints a character to the screen.

---

### 4. Load Character

```asm
mov al, 'N'
```

Stores the character that should be printed.

The BIOS reads the character from the `AL` register.

---

### 5. Call BIOS Interrupt

```asm
int 0x10
```

Calls the BIOS video service.

The BIOS handles communication with the display hardware.

---

### 6. Boot Signature

A boot sector must be exactly 512 bytes.

The last two bytes must contain:

```asm
0xAA55
```

This signature tells the BIOS that this is a valid bootable sector.

---

## Build

Install dependencies:

### Ubuntu / Debian

```bash
sudo apt install nasm qemu-system-x86
```

---

Assemble:

```bash
nasm -f bin boot.asm -o boot.bin
```

---

Run with QEMU:

```bash
qemu-system-x86_64 -drive format=raw,file=boot.bin
or
qemu-system-x86_64 -fda boot.bin
```


---

## What I Learned

- A computer can start executing code without an operating system.
- BIOS provides basic hardware services through interrupts.
- Assembly code can directly interact with CPU registers.
- A boot sector has a strict 512-byte structure.

---

