.intel_syntax noprefix
.global most_common_byte
most_common_byte:
# src_addr = rdi
# size = rsi
xor rax, rax # curr_byte
xor rcx, rcx # i

push rbp # stack_base
mov rbp, rsp
sub rsp, 512

lea r11, [rbp - 2]

xor r8, r8 # b
xor rax, rax # max_freq
xor rbx, rbx # max_freq_byte

while_eins:
cmp rcx, rsi
jge end_while_eins

movzx rax, BYTE PTR [rdi+rcx]

inc WORD PTR [rsp + rax * 2]
inc rcx
jmp while_eins
end_while_eins:
xor r8, r8
xor rax, rax
xor rbx, rbx

while_zwei:
cmp r8, 0xff
jg end_while_zwei

movzx r9, WORD PTR [rsp + r8 * 2]
cmp r9, rax

jle weiter

berechnung:
mov rax, r9
mov rbx, r8

weiter:
inc r8
jmp while_zwei

end_while_zwei:
mov rax, rbx

mov rsp, rbp
pop rbp
ret
