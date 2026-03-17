.intel_syntax noprefix

.text
.global _start  # Exporta el punto de entrada

_start:
    push word ptr 10 # pasa el argumento por el stack
    call delay
    add rsp, 2  # limpia el argumento del stack

    push word ptr 20
    call delay
    add rsp, 2

    push word ptr 2  # argumento 2
    push word ptr 5  # argumento 1
    call suma
    add rsp, 4  # limpia los argumentos del stack

_exit:
    mov rax, 60
    xor rdi, rdi
    syscall

########################################3

delay:
    # [rsp + 8]  argumento 1
    # [rsp] dir de retorno
    mov cx, word ptr [rsp + 8]
_loop:
    dec cx
    jnz _loop
    ret

#########################################

suma:
    # [rsp + 10]  argumento 2
    # [rsp + 8]  argumento 1
    # [rsp] dir de retorno
    # en ax devuelve el resultado

    mov ax, word ptr [rsp + 8]
    add ax, word ptr [rsp + 10]
    ret

