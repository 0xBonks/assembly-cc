.intel_syntax noprefix
.global _start
_start:
mov rax, rdi
mov rdx, 0
mov rcx, rsi
div rcx
mov rax, rdx
