.intel_syntax noprefix

.text
.global _start  # Exporta el punto de entrada

_start:
    mov ax, 10  # paso el argumento por ax
    call delay

    mov ax, 20
    call delay

_exit:
    mov rax, 60
    xor rdi, rdi
    syscall

################################

delay:
    dec ax
    jnz delay
    ret

