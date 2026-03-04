.intel_syntax noprefix
.global _start
_start:
    jmp short ziel      
    .rept 0x51
        nop
    .endr

ziel:
    mov rax, 0x1
