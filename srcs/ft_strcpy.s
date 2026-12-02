section .text
	global ft_strcpy

ft_strcpy:
	mov rax, rdi
	xor rcx, rcx

.loop:
	mov dl, [rsi + rcx]
	mov [rdi + rcx], dl
	test dl, dl
	je .end

	inc rcx
	jmp .loop

.end:
	ret
