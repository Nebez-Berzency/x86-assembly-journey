# x86 Assembly Journey

A step-by-step journey into the world of **x86 Assembly**, **Bootloaders**, and **Operating System Development**.

This repository is designed for developers who want to understand how a computer starts from power-on and eventually reaches an operating system.

Instead of jumping directly into complex topics, every lesson introduces **only one new concept**. By the end of this journey, you'll understand how a bootloader works, how the x86 CPU behaves in Real Mode, and how an operating system begins.

---

# Why I Created This Project

Learning x86 Assembly can be overwhelming because most tutorials introduce many concepts at once.

This repository takes a different approach.

Every folder is a small bootable project that teaches **one concept at a time**.

You don't just read about Assembly—you boot real code and see it running.

---

# What Is a Bootloader?

A **bootloader** is the very first program executed after the BIOS finishes its hardware initialization.

When a computer is powered on:

1. The CPU starts executing the BIOS.
2. The BIOS performs the Power-On Self-Test (POST).
3. The BIOS searches for a bootable device.
4. The first sector (512 bytes) of that device is loaded into memory at address `0x7C00`.
5. Execution jumps to the bootloader.

In other words:

```text
Power On
    │
    ▼
CPU Reset
    │
    ▼
BIOS
    │
    ▼
POST
    │
    ▼
Load Boot Sector (0x7C00)
    │
    ▼
Bootloader
    │
    ▼
Operating System (Future Lessons)
```

During the first lessons of this repository, there is **no operating system**.

Everything runs directly on the CPU using BIOS services.

---

# Repository Structure

```text
x86-Assembly-Journey/

├── 00_print_a_char/
├── 01_labels/
├── 02_registers/
├── 03_general_registers/
│
└── README.md
```

Each folder is an independent bootable project.

---

# Requirements

## Linux

Install NASM:

```bash
sudo apt install nasm
```

Install QEMU:

```bash
sudo apt install qemu-system-x86
```

---

## Windows

Install the following tools:

* NASM
* QEMU

Downloads:

* NASM: https://www.nasm.us/
* QEMU: https://www.qemu.org/download/

After installation, make sure both tools are available from your terminal (or added to your system PATH).

---

# Building a Project

Go to any lesson directory.

Example:

```bash
cd 00_print_a_char
```

Assemble the bootloader:

```bash
nasm -f bin boot.asm -o boot.bin
```

---

# Running with QEMU

Run the generated boot sector:

```bash
qemu-system-i386 -drive format=raw,file=boot.bin
```

or

```bash
qemu-system-x86_64 -drive format=raw,file=boot.bin
```

A virtual machine will start and execute your bootloader exactly as a BIOS-based computer would.

---

# Learning Path

Current lessons:

* ✅ 00 - Print a Character
* ✅ 01 - Labels
* ✅ 02 - Registers (AH / AL)
* ✅ 03 - General Purpose Registers

More lessons will gradually cover:

* Memory Segmentation
* Stack
* Memory Access
* Jumps
* Loops
* Functions
* BIOS Keyboard
* BIOS Disk Services
* Stage 2 Bootloader
* Loading a Kernel
* Protected Mode

---

# References

This project follows the classic IBM PC boot process and the Intel x86 architecture.

Recommended references:

* Intel 8086 Family User's Manual
* IBM PC Technical Reference
* Ralf Brown's Interrupt List (RBIL)
* OSDev Wiki

---

# License

This project is released under the MIT License.

