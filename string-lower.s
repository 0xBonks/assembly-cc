.intel_syntax noprefix
.global _start
_start:
#src_addr = rdi
xor rax, rax

cmp rdi, 0
jz finish
mov r12, rdi

loop_start:
movzx rdi, BYTE PTR [r12]
cmp dil, 0x00
je finish

cmp dil, 0x5a
ja skip_foo

push rax
mov r10, 0x403000
call r10

mov [r12], al
pop rax

inc rax

skip_foo:
inc r12
jmp loop_start

finish:
ret
