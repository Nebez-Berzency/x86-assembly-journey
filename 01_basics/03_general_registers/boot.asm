[bits 16]
org 0x7c00

start:
    mov ah, 0x0E

    mov al, 'A'
    mov bl, al

    mov al,'B'
    int 0x10

    mov al, bl
    int 0x10

done:
    cli
    hlt

times 510 - ($ - $$) db 0 
dw 0xAA55


