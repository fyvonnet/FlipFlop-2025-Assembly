        .include "macros.inc"



        .section .rodata
        .balign 8
filename:
        .string "inputs/day04"
ansfmt: .string "Answer for part %d: %d\n"



        .bss
        .balign 8



        .text
        .balign 8




        .globl _start
        func_begin _start
_start:
        la      a0, filename
        call    map_input_file
        mv      s10, a0
        add     s11, a0, a1

        dec     sp, 16
        mv      s0, sp
        clr     s1

        mv      a0, s10
loop_parse_input:       
        inc     s1
        call    parse_integer
        sw      a1, 0(sp)
        mv      s2, a1
        inc     a0
        call    parse_integer
        sw      a1, 4(sp)
        add     s2, s2, a1
        sw      s2, 8(sp)
        dec     sp, 16
        inc     a0
        blt     a0, s11, loop_parse_input

        li      t0, -1
        sw      t0, 0(sp)


        # PART 1

        mv      s11, s0
        clr     s2
        clr     s3
        clr     s9

loop_part1:
        lb      s4, 0(s11)
        bltz    s4, loop_part1_end
        lb      s5, 4(s11)

        sub     a0, s2, s4
        call    abs
        mv      s8, a0
        sub     a0, s3, s5
        call    abs
        mv      s7, a0
        add     s8, s8, a0
        add     s9, s9, s8
        mv      s2, s4
        mv      s3, s5
        dec     s11, 16
        j       loop_part1
loop_part1_end:

        la      a0, ansfmt
        li      a1, 1
        mv      a2, s9
        call    printf


        # PART 2

        mv      a0, s0
        call    measure_distance

        mv      a2, a0
        la      a0, ansfmt
        li      a1, 2
        call    printf


        # PART 3

        addi    a0, sp, 16
        mv      a1, s1
        li      a2, 16
        la      a3, compar_manhattan_inv
        call    quicksort

        mv      a0, s0
        call    measure_distance

        mv      a2, a0
        la      a0, ansfmt
        li      a1, 3
        call    printf

        exit
        func_end _start



        func_begin measure_distance
measure_distance:
        dec     sp, 64
        sd      ra,  0(sp)
        sd      s0,  8(sp)
        sd      s1, 16(sp)
        sd      s2, 24(sp)
        sd      s3, 32(sp)
        sd      s4, 40(sp)
        sd      s5, 48(sp)

        mv      s0, a0
        clr     s1
        clr     s2
        clr     s3

loop_measure_distance:
        lw      s4, 0(s0)       
        bltz    s4, measure_distance_end
        sub     a0, s1, s4
        call    abs
        mv      s1, a0

        lw      s5, 4(s0)       
        sub     a0, s2, s5
        call    abs
        mv      s2, a0

        mv      a0, s1
        mv      a1, s2
        call    max
        add     s3, s3, a0
        dec     s0, 16
        mv      s1, s4
        mv      s2, s5
        j       loop_measure_distance
measure_distance_end:

        mv      a0, s3
        ld      ra,  0(sp)
        ld      s0,  8(sp)
        ld      s1, 16(sp)
        ld      s2, 24(sp)
        ld      s3, 32(sp)
        ld      s4, 40(sp)
        ld      s5, 48(sp)
        inc     sp, 64
        ret
        func_end measure_distance



        func_begin compar_manhattan_inv
compar_manhattan_inv:
        lw      t0, 8(a0)
        lw      t1, 8(a1)
        sub     a0, t1, t0
        ret
        func_end compar_manhattan_inv
