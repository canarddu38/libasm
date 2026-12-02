section .text
    global ft_calloc
    extern malloc
    extern __errno_location

ft_calloc:
    mov rax, rdi
    mul rsi

    test rdx, rdx
    jnz .overflow

    push rbx
    sub rsp, 8
    mov rbx, rax
    mov rdi, rax
    call malloc wrt ..plt

    test rax, rax
    jz .malloc_error

    mov rdx, rax
    mov rdi, rax
	mov rcx, rbx
	xor eax, eax
	rep stosb
	mov rax, rdx

	add rsp, 8
	pop rbx
    ret

.malloc_error:
	add rsp, 8
	pop rbx
	xor eax, eax
	ret

.overflow:
	mov edi, 12 ; ENOMEM
	call __errno_location wrt ..plt
	mov dword [rax], 12
	xor eax, eax
    ret
