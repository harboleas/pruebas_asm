.text
.global _start  // Exporta el punto de entrada

_start:
    mov w20, #1
_loop:
    subs w20, w20, #1
    bne _loop

_exit:
    mov x8, #93
    mov x0, #0
    svc #0   // Supervisor call


