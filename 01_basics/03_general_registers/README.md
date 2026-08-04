# 03_general_registers - x86 Assembly Journey

A simple 16-bit x86 Assembly bootloader example that introduces general-purpose registers and moving data between CPU registers.

This project is part of the **x86 Assembly Journey** series, where we learn x86 architecture step by step by building small bootable programs.

---

## Goal

The goal of this lesson is to understand:

* General-purpose registers in 8086
* How registers store temporary data
* How the `MOV` instruction copies data between registers
* The relationship between 16-bit registers and their 8-bit parts

---

## Source Code

```asm
[bits 16]

org 0x7c00

start:

    mov ah,0x0e

    mov al,'A'
    mov bl,al

    mov al,'B'
    int 0x10

    mov al,bl
    int 0x10


done:
    cli
    hlt


times 510 - ($ - $$) db 0
dw 0xAA55
```

---

## How It Works

The BIOS loads this boot sector into memory at:

```
0000:7C00
```

and starts executing the instructions from that location.

The program uses BIOS interrupt `INT 0x10` to print characters on the screen.

---

## Register Explanation

The 8086 CPU has several general-purpose registers.

In this example, we use:

```
AX
BX
```

Both are 16-bit registers.

They can also be divided into two 8-bit registers:

```
AX

+--------+--------+
|   AH   |   AL   |
| 8-bit  | 8-bit  |
+--------+--------+


BX

+--------+--------+
|   BH   |   BL   |
| 8-bit  | 8-bit  |
+--------+--------+
```

`AL` stores the character that will be printed.

`BL` is used as temporary storage.

---

## MOV Instruction

The `MOV` instruction copies data from one place to another.

Example:

```asm
mov al,'A'
```

Stores the character `A` inside the `AL` register.

Then:

```asm
mov bl,al
```

Copies the value of `AL` into `BL`.

Now:

```
BL = 'A'
```

Later:

```asm
mov al,bl
```

Copies the saved value back into `AL`.

---

## Execution Flow

The CPU executes instructions step by step:

```
Start

 |
 v

AL = 'A'

 |
 v

BL = AL

 |
 v

AL = 'B'

 |
 v

Print 'B'

 |
 v

AL = BL

 |
 v

Print 'A'

 |
 v

Stop CPU
```

---

## Output

The program output:

```
BA
```

![Output](docs/output.png)

---

## Concepts Learned

* 8086 general-purpose registers
* Register-to-register data movement
* The `MOV` instruction
* Temporary data storage inside CPU registers
* BIOS video output using `INT 0x10`

---

## Next Step

The next lesson will introduce memory segmentation in 8086 and explain how `CS`, `DS`, `SS`, and `ES` work.

