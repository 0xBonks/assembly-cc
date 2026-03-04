.intel_syntax noprefix
.global _start
_start:
xor rax, rax
or rax, rdi
and rax, 1
xor rax, 1
