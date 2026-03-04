.intel_syntax noprefix
.global _start
_start:
mov rbx, 0x404000
mov rax, [rbx]
add QWORD PTR [rbx], 0x1337
