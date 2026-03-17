.intel_syntax noprefix

.text
.global _start  # Exporta el punto de entrada

_start:
    mov cx, 10

_loop:
    dec cx
    jnz _loop

_exit:
    mov rax, 60
    xor rdi, rdi
    syscall



