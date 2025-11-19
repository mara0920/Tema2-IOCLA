%include "../include/io.mac"

extern printf
global remove_numbers

section .data
	fmt db "%d", 10, 0

section .text

; function signature: 
; void remove_numbers(int *a, int n, int *target, int *ptr_len);

remove_numbers:
	;; DO NOT MODIFY
	push    ebp
	mov     ebp, esp
	pusha

	mov     esi, [ebp + 8] ; source array
	mov     ebx, [ebp + 12] ; n
	mov     edi, [ebp + 16] ; dest array
	mov     edx, [ebp + 20] ; pointer to dest length

	;; DO NOT MODIFY
   

	;; Your code starts here

	xor ecx, ecx
    xor eax, eax

loop:
    cmp ecx, ebx
    jge done
    
    mov edx, [esi]
    
    ; Verificam daca numarul este impar
    test edx, 1
    jnz skip_copy
    
    ; Verificam dacă numarul este puterea lui 2
    push ecx
    xor ecx, ecx
    mov ecx, edx
    dec ecx
    test edx, ecx
    pop ecx
    jz skip_copy
    
    ; daca am ajuns aici, avem un numar valid
    mov [edi], edx
    add edi, 4
    inc eax
    
skip_copy:
    add esi, 4
    inc ecx
    jmp loop

done:
    ; Salveazam lungimea finala in *ptr_len
    xor edx, edx
    mov edx, [ebp + 20]
    mov [edx], eax

    ;; Your code ends here
	;; DO NOT MODIFY

	popa
	leave
	ret
	
	;; DO NOT MODIFY
