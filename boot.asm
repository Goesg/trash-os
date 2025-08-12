[org 0x7C00]
bits 16

start:
    ; limpar a tela (opcional)
    mov ax, 0x0003
    int 0x10

    ; imprimir "Trash OS\r\n"
    mov si, msg
.print:
    lodsb
    or  al, al
    jz  .done
    mov ah, 0x0E
    int 0x10
    jmp .print
.done:
    cli
.hang: hlt
    jmp .hang

msg db "Trash OS", 0x0D, 0x0A, 0

times 510-($-$$) db 0
dw 0xAA55
