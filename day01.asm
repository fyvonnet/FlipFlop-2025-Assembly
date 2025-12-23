        .include "macros.inc"

        .globl  _start


        .section .rodata
filename:
        .string "inputs/day01"
        .string "inputs/day01_nobanena"
        .string "inputs/day01-test"
ansfmt: .string "Part %d answer: %d\n"
banena: .string "banena"



        .text
        .balign 8



        func_begin _start
_start:
        la      a0, filename
        call    map_input_file
        mv      s10, a0
        add     s11, a0, a1

        li      t0, '\n'
        li      t6, 'e'

        clr     s1
        clr     s2
        clr     s3

loop:
        mv      a0, s10
        la      a1, banena


        clr     t3
        clr     t5
loop_word:
        lb      t4, (s10)
        beq     t4, t0, loop_word_end
        lb      t4, 1(s10)
        bne     t4, t6, no_ne
        set     t5
no_ne:
        inc     t3 
        inc     s10, 2
        j       loop_word
loop_word_end:
        add     s1, s1, t3
        andi    t2, t3, 1
        bnez    t2, not_even
        add     s2, s2, t3
not_even:
        bnez    t5, is_banena
        add     s3, s3, t3
is_banena:
        inc     s10
        blt     s10, s11, loop
        
        
        la      a0, ansfmt
        li      a1, 1
        mv      a2, s1
        call    printf

        la      a0, ansfmt
        li      a1, 2
        mv      a2, s2
        call    printf

        la      a0, ansfmt
        li      a1, 3
        mv      a2, s3
        call    printf

        exit
        func_end _start

