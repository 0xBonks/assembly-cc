.intel_syntax noprefix
.global _start
_start:
mov rax, [rdi]
mov rdx, [rdi+8]
add rax, rdx
mov [rsi], rax
