%include "../include/io.mac"

extern printf
global base64

section .data
	alphabet db 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '+', '/'
	fmt db "%d", 10, 0

section .text

base64:
	;; DO NOT MODIFY

    push ebp
    mov ebp, esp
	pusha

	mov esi, [ebp + 8] ; source array
	mov ebx, [ebp + 12] ; n
	mov edi, [ebp + 16] ; dest array
	mov edx, [ebp + 20] ; pointer to dest length

	;; DO NOT MODIFY


	; -- Your code starts here --

	; lungime output
	xor eax, eax
    mov eax, ebx
    xor edx, edx

	xor ecx, ecx
    mov ecx, 3
    ; div ecx => eax = n / 3, edx = n % 3
    div ecx
	imul eax, 4

    ; mutam lungimea outputului in pointerul corespunzator
    ; astfel o sa ne putem folosi dupa de edx in program fara probleme
    xor edx, edx
    mov edx, [ebp + 20]
    mov [edx], eax

    xor ecx, ecx
    mov ecx, ebx
    

loop_for_3_bytes:
    cmp ecx, 3
    jl done
    
    ; punem 3 bytes in eax
    xor eax, eax
    ; primul byte
    mov al, [esi]
    ; al doilea byte
    shl eax, 8
    mov al, [esi + 1]
    ; al treilea byte
    shl eax, 8
    mov al, [esi + 2]
    
    ; procesam bits 18-23
    xor edx, edx
    mov edx, eax
    shr edx, 18
    and edx, 0x3F
    mov dl, [alphabet + edx]
    mov [edi], dl
    inc edi
    
    ; procesam bits 12-17
    xor edx, edx
    mov edx, eax
    shr edx, 12
    and edx, 0x3F
    mov dl, [alphabet + edx]
    mov [edi], dl
    inc edi
    
    ; procesam bits 6-11
    xor edx, edx
    mov edx, eax
    shr edx, 6
    and edx, 0x3F
    mov dl, [alphabet + edx]
    mov [edi], dl
    inc edi
    
    ; procesam bits 0-5
    xor edx, edx
    mov edx, eax
    and edx, 0x3F
    mov dl, [alphabet + edx]
    mov [edi], dl
    inc edi
    
    ; ne mutam la urmatorii 3 bytes
    add esi, 3
    sub ecx, 3
    jmp loop_for_3_bytes

done:
	; -- Your code ends here --


	;; DO NOT MODIFY

	popa
	leave
	ret

	;; DO NOT MODIFY