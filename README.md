
        TASK 1

- ecx este indexul pentru parcurgerea array-ului surs
- edx este indexul pentru lungimea destinatie
- incarcam in edx valoarea curenta din esi
- vedem paritatea numarului, dacă este impar, sare peste copiere
- salvam contorul de bucla cu push, pentru a nu l pierde
- valoare & (valoare - 1), daca rezultatul e 0, e putere a lui 2, 
sarim peste copierea lui in noul sir
- Daca numarul nu e impar si nu e putere a lui 2, il copiem în target
- avansam la urmatoarea pozitie in array-ul destinatie
- incrementam contorul pentru lungimea destinatie
- completam bucla
- cand nu mai avem elemente in array-ul sursa, terminam bucla
- repunem pointerul pentru lungimea destinatie in edx
- dupa ii atribuim valoarea lungimii sirului destinatie



        TASK 2

    Subtaskul 1
- am declarat structurile dupa cum am vazut in enunt
- am declarat un vector ajutator cu numarul de zile din fiecare luna
- edi este indexul pentru parcurgerea array-ului sursa
- punem la fiecare iteratie in eax evenimentul curent din array
- eax = [ebx + edi * event_size]
- verificam anul, luna fiecarui eveniment
- apoi pentru fiecare luna verificam si ziua
- pentru a verifica ziua m am ajutat de vectorul de zile (month_days)
- daca am trecut peste toate verificarile evenimentul este valid
- daca nu, inseamna ca am facut jump la labeul care se ocupa
de evenimentele invalide
- next_event este labeul care se ocupa de parcurgerea array-ului

    Subtaskul 2
- am declarat iar structurile dupa cum am vazut in enunt
- am implementat sortarea cu doua for-uri/sortarea prin selectie
- am avut nevoie de 2 loop-uri = 4 labe-uri
- loop1 este primul for traditional cu indexul i
- loop2 este al doilea for traditional cu indexul j
- i < j < length, pentru o mai buna intelegere urmariti si 
comentariile ajutatoare din co
- eax = eveniment[i], evenimentul corespunzator primului loop(for)
- edx = eveniment[j], evenimentul corespunzator celui de-al doilea loop(for)
- am comparat evenimentele intre ele dupa criteriile din cerinta
- daca au aceleasi calitati trecem la urmatoarele insusiri pana stim daca 
trebuie sa le schimbam intre ele sau nu
- am implementat separat functiile swap si strcmp
- pentru a compara numele am implementat o functie strcmp
- am comparat byte cu byte pe rand numele evenimentelor
- pentru functia de swap am folosit comanda popa pentru a salva toti registrii
- edi este un pointer la evenimentul auxiliar
- ecx este un contor pentru instructiunea rep
- si movsb pentru a copia byte cu byte
- astfel am reusit sa facem swap la evenimente



        TASK 3

- am declarat un vector ajutator alphabet, care contine
caracterele standard base64
- am calculat lungimea output-ului: (n / 3 * 4) si am pus-o in pointer
- bucla proceseaza 3 bytes pe iteratie
- punem in eax 3 bytes apoi ii impartim in 4 sectiuni de cate 6 biti
- fiecare sectiune e folosita ca un index in alphabet
- avand indexul gasim caracterul corespunzator si l punem arrayul 
pointerul catre array-ul destinatie edi
- incrementam edi pentru a face o pozitie libera
- dupa trecem la urmatorii trei bytes



        TASK 4

    check_row
- calculam indexul primului element si ne mutam la el
- asemanator cum am facut la task-ul 2 am decis sa folosesc 2 for-uri/loop-uri
- in eax punem sudoku[i] si verificam daca poate sa apartina unui sudoku
- programul meu verifica pe rand fiecare valoare de pe rand
- el se asigura ca avem valori de la 1 la 9
- si ca nu exista 2 valori la fel pe randul respectiv
- incrementarile se fac din 1 in 1

    check_column
- este asemanator cu check_row, doae ca se modifica incrementarile
- fiind vorba de coloane incrementarea se face din 9 in 9
- iar ecx = 81 - 9 + coloana (indexul ultimului element de pe coloana dorita)
- j = i + 9, pentru a putea ajunge pe urmatorul rand
- cum am spus check_rox si check_column seamana cu o sortare prin selectie,
doar ca nu efectuam swapul si ne intereseaza doar daca valorile sunt
diferite sau nu

    check_box
- pentru aceasta functie m-am folosit de un vector ajutator sudoku_numbers
- l am initializat cu 0 pentru a contoriza aparitia numerelor
- daca am dat odata de un nr atunci sudoku_numbers[nr gasit] = 1
si box-ul nu este bun
- am gasit prmul element din indexul box-ului
- trecem prin tot box-ul cu ajutorul loop-urilor
- cu ajutorul primului element din box si cu a celor 2 loopuri
gasim usor elementul curent
- primul loop e pentru rand si celalalt pentru coloana
