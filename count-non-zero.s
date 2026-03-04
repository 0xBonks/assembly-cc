.intel_syntax noprefix
.global _start
_start:
cmp rdi, 0
je finish
xor rax, rax

start_loop:
cmp BYTE PTR [rdi + rax], 0
je finish
inc rax
jmp start_loop

finish:

