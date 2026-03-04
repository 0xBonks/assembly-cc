.intel_syntax noprefix
.global _start
_start:
xor rax, rax
mov al, [0x404000]
