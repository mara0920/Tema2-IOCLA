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

section .text
    global sort_events
    extern printf

sort_events:
    ;; DO NOT MODIFY
    enter 0, 0
    pusha

    mov ebx, [ebp + 8]      ; events
    mov ecx, [ebp + 12]     ; length
    ;; DO NOT MODIFY

    ;; Your code starts here

    ; pentru parcurgere
    xor edi, edi ; i = 0
    xor esi, esi ; j = 0
loop1:
    ; i < n
    cmp edi, ecx
    jg done1

    ; j = i + 1
    mov esi, edi
    inc esi

loop2:
    ; j <= n
    cmp esi, ecx
    jge done2

    ; mutam in eax eveniment[i]
    xor eax, eax
    mov eax, edi
    imul eax, event_size
    add eax, ebx

    ;mutam in edx eveniment[j]
    xor edx, edx
    mov edx, esi
    imul edx, event_size
    add edx, ebx

    ; comparam validitatea evenimentelor
    push ecx
    xor ecx, ecx
    mov cl, byte [eax + event.valid]
    cmp cl, byte [edx + event.valid]
    pop ecx
    jl swap_events
    jg no_swap

    ; compar anul evenimentelor
    push ecx
    xor ecx, ecx
    mov cx, word [eax + event.date + date.year]
    cmp cx, word [edx + event.date + date.year]
    pop ecx
    jg swap_events
    jl no_swap

    ; compar luna evenimentelor
    push ecx
    xor ecx, ecx
    mov cl, byte [eax + event.date + date.month]
    cmp cl, byte [edx + event.date + date.month]
    pop ecx
    jg swap_events
    jl no_swap

    ; compar ziua evenimentelor
    push ecx
    xor ecx, ecx
    mov cl, byte [eax + event.date + date.day]
    cmp cl, byte [edx + event.date + date.day]
    pop ecx
    jg swap_events
    jl no_swap

    ;compar numele evenimentelor
strcmp_function:
    push ecx
    xor ecx, ecx
    push esi
    xor esi, esi

strcmp_loop:
    mov cl, byte [eax + event.name + esi]
    mov ch, byte [edx + event.name + esi]
    cmp cl, ch
    jg strcmp_done_need_to_swap
    jl strcmp_done_no_need_to_swap

    test cl, cl
    je strcmp_done_no_need_to_swap

    inc esi
    jmp strcmp_loop

strcmp_done_need_to_swap:
    pop esi
    pop ecx
    jmp swap_events

strcmp_done_no_need_to_swap:
    pop esi
    pop ecx
    jmp no_swap

swap_events:
    ; salvam registrii
    pusha
    
    ; alocam spatiu pentru variabila auxiliara de tip event
    sub esp, event_size
    xor edi, edi
    mov edi, esp
    
    ; auxiliar = evenimet[i]
    xor esi, esi
    mov esi, eax
    xor ecx, ecx
    mov ecx, event_size
    rep movsb
    
    ; eveniment[i] = eveniment[j]
    xor edi, edi
    mov edi, eax
    xor esi, esi
    mov esi, edx
    xor ecx, ecx
    mov ecx, event_size
    rep movsb
    
    ; eveniment[j] = auxiliar
    xor edi, edi
    mov edi, edx
    xor esi, esi
    mov esi, esp
    xor ecx, ecx
    mov ecx, event_size
    rep movsb
    
    ; eliberam spatiul alocat pentru variabila auxiliara
    add esp, event_size

    ; restauram registrii
    popa

no_swap:
    inc esi ; j++
    jmp loop2

done2:
    inc edi ; i++
    jmp loop1

done1:

    ;; Your code ends here

    ;; DO NOT MODIFY
    popa
    leave
    ret
    ;; DO NOT MODIFY