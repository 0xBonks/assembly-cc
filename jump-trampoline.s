.intel_syntax noprefix
.global _start
_start:
jmp . + 0x51 + 2
.fill 0x51, 1, 0x90

ziel:
mov rdi, [rsp]
mov rax, 0x403000
jmp rax
