.intel_syntax noprefix
.global _start
_start:
mov rax, [rsp]
add rax, [rsp+8]
add rax, [rsp+16]
add rax, [rsp+24]

cqo

mov rdi, 4
idiv rdi
push rax
