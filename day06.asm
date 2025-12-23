        .include "macros.inc"



        .set    SPEED_X,         0
        .set    SPEED_Y,         4
        .set    POS_X,           8
        .set    POS_Y,          12
        .set    INPUT_X,        16
        .set    INPUT_Y,        20

        .set    SKY_SIDE,       1000    
        .set    NSECONDS,       100



        .section .rodata
        .balign 8
filename:
        .string "inputs/day06"
        .string "inputs/day06-test"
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

        li      t0, 24 * 1024
        sub     sp, sp, t0
        mv      s0, sp

        mv      s9, s0
        clr     s1
        mv      a0, s10
loop_parse:
        inc     s1
        call    parse_integer
        sw      a1, INPUT_X(s9)
        inc     a0
        call    parse_integer
        sw      a1, INPUT_Y(s9)
        sw      x0, POS_X(s9)
        sw      x0, POS_Y(s9)
        inc     a0
        inc     s9, 24
        blt     a0, s11, loop_parse

        dec     sp, 16
        sd      s0,  0(sp)
        sd      s1,  8(sp)


        # PART 1

loop_part1:
        lw      a0, INPUT_X(s0)
        li      a1, 100
        call    move_seconds
        sw      a0, POS_X(s0)

        lw      a0, INPUT_Y(s0)
        li      a1, 100
        call    move_seconds
        sw      a0, POS_Y(s0)

        inc     s0, 24
        dec     s1
        bnez    s1, loop_part1

        ld      s0,  0(sp)
        ld      s1,  8(sp)

        mv      a0, s0
        mv      a1, s1
        call    count_valid

        mv      a2, a0
        li      a1, 1
        la      a0, ansfmt
        call    printf


        # PART 2 / 3

        mv      a0, s0
        mv      a1, s1
        li      a2, 3600
        call    part23

        mv      a2, a0
        li      a1, 2
        la      a0, ansfmt
        call    printf

        mv      a0, s0
        mv      a1, s1
        li      a2, 31556926
        call    part23

        mv      a2, a0
        li      a1, 3
        la      a0, ansfmt
        call    printf

        exit
        func_end _start



        # a0: array
        # a1: array length
        # a2: seconds
        func_begin part23
part23:
        dec     sp, 64
        sd      ra,  0(sp)
        sd      s0,  8(sp)
        sd      s1, 16(sp)
        sd      s2, 24(sp)
        sd      s3, 32(sp)
        sd      s4, 40(sp)
        sd      s5, 48(sp)

        mv      s0, a0
        mv      s1, a1
        mv      s2, a2
        mv      s3, s0
        mv      s4, s1

loop_reset:
        lw      a0, INPUT_X(s0)
        mv      a1, s2
        call    move_seconds
        sw      a0, SPEED_X(s0)

        lw      a0, INPUT_Y(s0)
        mv      a1, s2
        call    move_seconds
        sw      a0, SPEED_Y(s0)

        sw      zero, POS_X(s0)
        sw      zero, POS_Y(s0)

        inc     s0, 24
        dec     s1
        bnez    s1, loop_reset

        mv      s0, s3
        mv      s1, s4
        clr     s2
        li      s5, 1000
loop_part23:
        lw      t0, POS_X(s0)
        lw      t1, SPEED_X(s0)
        add     a0, t0, t1
        li      a1, SKY_SIDE
        rem     a0, a0, a1
        sw      a0, POS_X(s0)

        lw      t0, POS_Y(s0)
        lw      t1, SPEED_Y(s0)
        add     a0, t0, t1
        li      a1, SKY_SIDE
        rem     a0, a0, a1
        sw      a0, POS_Y(s0)
        
        inc     s0, 24
        dec     s1
        bnez    s1, loop_part23

        mv      s0, s3
        mv      s1, s4
        
        mv      a0, s0
        mv      a1, s1
        call    count_valid
        add     s2, s2, a0

        dec     s5
        bnez    s5, loop_part23
        
        mv      a0, s2

        ld      ra,  0(sp)
        ld      s0,  8(sp)
        ld      s1, 16(sp)
        ld      s2, 24(sp)
        ld      s3, 32(sp)
        ld      s4, 40(sp)
        ld      s5, 48(sp)
        inc     sp, 64
        ret
        func_end part23



        # a0: array
        # a1: count
        func_begin count_valid
count_valid:
        dec     sp, 16
        sd      ra,  0(sp)

        clr     t0
        li      t1, 250
        li      t2, 750

loop_count_valid:
        beqz    a1, loop_count_valid_end
        lw      t3, POS_X(a0)
        blt     t3, t1, skip_count
        bge     t3, t2, skip_count
        lw      t3, POS_Y(a0)
        blt     t3, t1, skip_count
        bge     t3, t2, skip_count
        inc     t0
skip_count:
        inc     a0, 24
        dec     a1
        j       loop_count_valid
loop_count_valid_end:

        mv      a0, t0
        ld      ra,  0(sp)
        inc     sp, 16
        ret
        func_end count_valid



        # a0: speed
        # a1: # of second
        func_begin move_seconds
move_seconds:
        dec     sp, 16
        sd      ra,  0(sp)

        mul     a0, a0, a1
        li      a1, SKY_SIDE
        call    modulo

        ld      ra,  0(sp)
        inc     sp, 16
        ret
        func_end move_seconds

