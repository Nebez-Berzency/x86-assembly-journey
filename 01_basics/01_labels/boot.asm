[bits 16]

org 0x7c00

start:
    mov ah, 0x0e
    mov al, 'N'
    int 0x10

done:
    cli
    hlt

times 510 - ($ - $$) db 0
dw 0xAA55
