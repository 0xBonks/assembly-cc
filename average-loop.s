.intel_syntax noprefix
.global _start
_start:
xor rax, rax
xor rcx, rcx

loop_start:
cmp rcx, rsi
jge calculate_avg

add rax, [rdi+rcx*8]

inc rcx
jmp loop_start

calculate_avg:
test rsi, rsi
jz end_program

cqo
idiv rsi

end_program:
