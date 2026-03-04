.intel_syntax noprefix
.global _start
_start:
    mov ecx, dword ptr [rdi]

    cmp ecx, 0x7f454c46
    je erste

    cmp ecx, 0x5a4d
    je zweite

    jmp letzte

erste:
    mov eax, dword ptr [rdi+4]
    add eax, dword ptr [rdi+8]
    add eax, dword ptr [rdi+12] 
    jmp done

zweite:
    mov eax, dword ptr [rdi+4]
    sub eax, dword ptr [rdi+8]
    sub eax, dword ptr [rdi+12]
    jmp done

letzte:
    mov eax, dword ptr [rdi+4]
    imul eax, dword ptr [rdi+8]
    imul eax, dword ptr [rdi+12]

done:
