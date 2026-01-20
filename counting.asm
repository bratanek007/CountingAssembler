.include "m32u4def.inc"
.cseg



ldi r16, HIGH(RAMEND)
out SPH, r16
ldi r16, LOW(RAMEND)
out SPL, r16



ldi r16, 223    
out DDRD, r16
ldi r16, 0      


loop:
    rcall zero
    rcall wait
    rcall clear

    rcall one
    rcall wait
    rcall clear

    rcall two
    rcall wait
    rcall clear

    rcall three
    rcall wait
    rcall clear

    rcall four
    rcall wait
    rcall clear

    rcall five
    rcall wait
    rcall clear

    rcall six
    rcall wait
    rcall clear

    rcall seven
    rcall wait
    rcall clear

    rcall eight
    rcall wait
    rcall clear

    rcall nine
    rcall wait
    rcall clear

rjmp loop



clear:
    out PORTD, r16  ; because r16 is zero
    ret


zero:
    call antione
    call one
    call A
    call D
    ret

one:
    call B
    call C
    ret

antione:
    call F
    call E
    ret

two:
    call A
    call B
    call G
    call E
    call D
    ret

three:
    call one
    call A
    call G
    call D
    ret

four:
    call one
    call F
    call G
    ret

five:
    call A
    call F
    call G
    call C
    call D
    ret

six:
    call antione
    call G
    call C
    call D
    ret

seven:
    call one
    call A
    ret

eight:
    call zero
    call G
    ret

nine:
    call one
    call A
    call F
    call G
    call D
    ret


A:
    sbi PORTD, 2
    ret

B:
    sbi PORTD, 3
    ret

C:
    sbi PORTD, 1
    ret

D:
    sbi PORTD, 0
    ret

E:
    sbi PORTD, 4
    ret

F:
    sbi PORTD, 7
    ret

G:
    sbi PORTD, 6
    ret


wait:
        push r16
        push r17
        push r18
        ldi r16, 42
    loop1:
        push r17
        ldi r17, 251
    loop2:
        ldi r18, 250
    loop3:
        dec r18
        brne loop3
        dec r17
        brne loop2
        pop r17
        dec r16
        brne loop1
        pop r18
        pop r17
        pop r16     
        ret
