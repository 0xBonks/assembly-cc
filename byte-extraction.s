.intel_syntax noprefix
.global _start
_start:
shr rdi, 32
shl rdi, 56
shr rdi, 56
mov rax, rdi
