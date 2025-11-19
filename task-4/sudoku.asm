%include "../include/io.mac"

extern printf
global check_row
global check_column
global check_box
; you can declare any helper variables in .data or .bss

section .data
    ;vector de numere sudoku
    sudoku_numbers db 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

section .text


; int check_row(char* sudoku, int row);
check_row:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int row 
    ;; DO NOT MODIFY
   
    ;; Freestyle starts here

    ; calculam indexul primului element de pe randul row
    imul edx, 9
    add esi, edx

    ; i = 0
    xor edi,edi

    ; ecx = lungime rand
    xor ecx, ecx
    mov ecx, 9

loop1_row:
    cmp edi, ecx
    jge done1_row
    
    ; eax = sudoku[i]
    xor eax, eax
    mov al, [esi + edi]

    ; verificam daca avem valoare valida
    cmp al, 1
    jl not_okay
    cmp al, 9
    jg not_okay

    ; j = i + 1
    xor ebx, ebx
    mov ebx, edi
    inc ebx

loop2_row:
    cmp ebx, ecx
    jge done2_row

    ; edx = sudoku[j]
    xor edx, edx
    mov dl, [esi + ebx]

    ; verificam daca avem valoare valida
    cmp dl, 1
    jl not_okay
    cmp dl, 9
    jg not_okay

    ; verificam daca sunt egale
    cmp al, dl
    je not_okay

    ; trecem la urmatoarea valoare
    inc ebx
    jmp loop2_row

done2_row:
    inc edi
    jmp loop1_row

not_okay:
    xor eax, eax
    mov eax, 2
    jmp end_check_row

done1_row:
    xor eax, eax
    mov eax, 1


    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this row is okay, by this point eax should contain the value 1 

    ;; Freestyle ends here
end_check_row:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY

; int check_column(char* sudoku, int column);
check_column:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int column 
    ;; DO NOT MODIFY
   
    ;; Freestyle starts here

    ; calculam indexul primului element de pe coloana column
    add esi, edx

    ; calculam indexul ultimului element
    xor ecx, ecx
    mov ecx, 81
    sub ecx, 9
    add ecx, edx

    ; i = 0
    xor edi,edi
loop1_column:
    cmp edi, ecx
    jge done1_column
    
    ; eax = sudoku[i]
    xor eax, eax
    mov al, [esi + edi]

    ; verificam daca avem valoare valida
    cmp al, 1
    jl not_okay_column
    cmp al, 9
    jg not_okay_column

    ; j = i + 9
    xor ebx, ebx
    mov ebx, edi
    add ebx, 9

loop2_column:
    cmp ebx, ecx
    jge done2_column

    ; edx = sudoku[j]
    xor edx, edx
    mov dl, [esi + ebx]

    cmp dl, 1
    jl not_okay
    cmp dl, 9
    jg not_okay

    ; verificam daca sunt egale
    cmp al, dl
    je not_okay

    ; trecem la urmatoarea valoare
    add ebx, 9
    jmp loop2_column

done2_column:
    add edi, 9
    jmp loop1_column

not_okay_column:
    xor eax, eax
    mov eax, 2
    jmp end_check_column

done1_column:
    xor eax, eax
    mov eax, 1    


    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this column is okay, by this point eax should contain the value 1 

    ;; Freestyle ends here
end_check_column:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY


; int check_box(char* sudoku, int box);
check_box:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int box 
    ;; DO NOT MODIFY
   
    ;; Freestyle starts here

    mov ecx, 10
init_loop_sudoku_numbers:
    mov byte [sudoku_numbers + ecx - 1], 0
    loop init_loop_sudoku_numbers


    ; gasim primul element din box-ul dorit
    xor eax, eax
    mov eax, edx

    mov ebx, 3
    push edx
    xor edx, edx
    div ebx ; catul in eax
    xor ebx, ebx
    mov ebx, edx ; restul in ebx
    pop edx

    imul ebx, 3
    add esi, ebx

    imul eax, 27
    add esi, eax

    xor edi, edi
loop1_box:
    cmp edi, 3
    jge done1_box

    xor ebx, ebx
loop2_box:
    cmp ebx, 3
    jge done2_box

    ; punem valoarea curent in eax
    xor eax, eax
    xor edx, edx
    mov edx, edi
    imul edx, 9
    add edx, ebx
    mov eax, [esi + edx]

    ; verificam daca avem valoare valida
    cmp al, 1
    jl not_okay_box
    cmp al, 9
    jg not_okay_box

    xor ecx, ecx
    mov cl, al

    ; verificam daca am intalnit sau nu valoarea in box
    cmp byte [sudoku_numbers + ecx], 1
    je not_okay_box
    
    ; reactualizam vectorul dupa ce am gasit valoarea
    mov byte [sudoku_numbers + ecx], 1

    inc ebx
    jmp loop2_box
done2_box:
    inc edi
    jmp loop1_box

done1_box:
    xor eax, eax
    mov eax, 1
    jmp end_check_box

not_okay_box:
    xor eax, eax
    mov eax, 2
    jmp end_check_box

    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this box is okay, by this point eax should contain the value 1 

    ;; Freestyle ends here
end_check_box:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY
