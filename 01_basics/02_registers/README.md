# Registers
A simple 16-bit x86 bootloader example that introduces basics CPU registers and BIOS in Real Mode.

---

## Goal

- How to use CPU registers (`AH` and `AL`)
- How 16-bi registers can be divided into high and low bytes
- How BIOS interrupts `INT 0x10` works for text output
- How instructions are executed sequntially by the CPU

---

### How it works

The BIOS loads the boot sector into memory at:

`0000:7c00`

and starts executing instructions from there.

The program uses BIOS interrupt `INT 0x10` with function `AH = 0x0E` to print characters on the screen.

## Register Explanation

The x86 CPU contains several registers.
In this example we use the `AX` register:

`        AX (16-bit)
   +----------------+
   | AH |    AL     |
   | 8b |    8b     |
   +----------------+`

`AX` is divided into two 8-bit registers:
* - `AH` → High byte of `AX`
* - `AL` → Low byte of `AX`

### Example:
`mov ah,0x0e`
sets the BIOS teletype output function.
`mov al,'A'`
places the character that should be printed.

Then:
`int 0x10`
calls the BIOS video interrupt and displays the character.

### Execution Flow
The CPU executes instructions in order:
`Start

 |
 v

Print 'A'

 |
 v

Print 'C'

 |
 v

Print 'B'

 |
 v

Stop CPU
`
# Output:
ACB
![Output](docs/output.png)


