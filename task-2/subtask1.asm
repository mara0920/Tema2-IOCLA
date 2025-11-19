%include "../include/io.mac"

; declare your structs here

struc date
    .day: resb 1
    .month: resb 1
    .year: resw 1
endstruc

struc event
    .name: resb 31
    .valid: resb 1
    .date: resb date_size
endstruc

section .data
    ;vector de numar de zile pe luni
    month_days db 0, 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31

section .text
    global check_events
    extern printf

check_events:
    ;; DO NOT MODIFY
    enter 0,0
    pusha

    mov ebx, [ebp + 8]      ; events
    mov ecx, [ebp + 12]     ; length
    ;; DO NOT MODIFY

    ;; Your code starts here

    xor edi, edi
loop:
    cmp edi, ecx
    jge done

    ;mutam in eax evenimentul curent
    xor eax, eax
    mov eax, edi
    imul eax, event_size
    add eax, ebx

    ;mutam in dx anul evenimentului curent
    xor edx, edx
    mov dx, word [eax + event.date + date.year]

    ;verificam anul
    cmp edx, 1990
    jl invalid_event
    cmp edx, 2030
    jg invalid_event

    ;mutam in dl luna evenimentului curent
    xor edx, edx
    mov dl, byte [eax + event.date + date.month]

    ;verificam luna
    cmp edx, 1
    jl invalid_event
    cmp edx, 12
    jg invalid_event

    ;mutam in si luna evenimentului curent
    xor esi, esi
    mov esi, edx

    ; salvam in dl ziua evenimentului curent
    xor edx, edx
    mov dl, byte [eax + event.date + date.day]

    ;verificam pentru fiecare luna
    push eax
    xor eax, eax
    mov al, byte [month_days + esi]
    cmp edx, eax
    pop eax
    jg invalid_event
 
    ;eveniment valid
    mov byte [eax + event.valid], 1

    jmp next_event

invalid_event:
    mov byte [eax + event.valid], 0

next_event:
    inc edi
    jmp loop

done:
    ;; Your code ends here

    ;; DO NOT MODIFY
    popa
    leave
    ret
    ;; DO NOT MODIFY