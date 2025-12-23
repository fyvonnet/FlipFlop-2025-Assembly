        .include "macros.inc"



        .section .rodata
        .balign 8
filename:
        .string "inputs/day07"
        .string "inputs/day07-test"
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

        dec     sp, 16 * 16
        mv      s0, sp
        mv      s8, sp
        clr     s1

        clr     a0
        clr     a1
        clr     a2
        li      a3, 3 - 1
        li      a4, 4 - 1
        li      a5, 4 - 1
        call    count_amount
        mv      a2, a0
        clr     a1
        la      a0, ansfmt
        call    printf
        exit


        mv      s8, s0
        mv      s9, s1

        mv      a0, s10
loop_parse:
        inc     s1
        call    parse_integer
        sw      a1, 0(s8)
        li      t1, 1
        sw      t1, 8(s8)
        inc     a0
        call    parse_integer
        sw      a1, 4(s8)
        inc     a0
        inc     s8, 16
        blt     a0, s11, loop_parse
        
        mv      a0, s0
        mv      a1, s1
        call    count_all_amounts

        mv      a2, a0
        li      a1, 1
        la      a0, ansfmt
        call    printf

        mv      s8, s0
        mv      s9, s1
loop_update:
        lw      t0, 0(s8)
        sw      t0, 8(s8)
        inc     s8, 16
        dec     s9
        bnez    s9, loop_update
        
        mv      a0, s0
        mv      a1, s1
        call    count_all_amounts

        mv      a2, a0
        li      a1, 2
        la      a0, ansfmt
        call    printf

        exit
        func_end _start



        # a0: array
        # a1: array length
        func_begin count_all_amounts
count_all_amounts:
        dec     sp, 32
        sd      ra,  0(sp)
        sd      s0,  8(sp)
        sd      s1, 16(sp)
        sd      s2, 24(sp)

        mv      s0, a0
        mv      s1, a1
        clr     s2
loop_count_all:
        lw      a3, 0(s0)
        lw      a4, 4(s0)
        lw      a5, 8(s0)
        clr     a0
        clr     a1
        clr     a2
        dec     a3
        dec     a4
        dec     a5
        call    count_amount
        add     s2, s2, a0
        inc     s0, 16
        dec     s1
        bnez    s1, loop_count_all
        
        mv      a0, s2

        ld      ra,  0(sp)
        ld      s0,  8(sp)
        ld      s1, 16(sp)
        ld      s2, 24(sp)
        inc     sp, 32
        ret
        func_end count_all_amounts



        # a0: coord X
        # a1: coord Y
        # a2: coord Z
        # a3: dest X
        # a4: dest Y
        # a5: dest Z
        func_begin count_amount
count_amount:
        dec     sp, 64
        sd      ra,  0(sp)
        sd      s0,  8(sp)
        sd      s1, 16(sp)
        sd      s2, 24(sp)
        sd      s3, 32(sp)
        sd      s4, 40(sp)
        sd      s5, 48(sp)
        sd      s6, 56(sp)

        bne     a0, a3, not_arrived
        bne     a1, a4, not_arrived
        bne     a2, a5, not_arrived
        li      s6, 1
        j       count_amount_ret
not_arrived:
        clr     s6
        bgt     a0, a3, count_amount_ret
        bgt     a1, a4, count_amount_ret
        bgt     a2, a5, count_amount_ret

        mv      s0, a0
        mv      s1, a1
        mv      s2, a2
        mv      s3, a3
        mv      s4, a4
        mv      s5, a5

        addi    a0, s0, 1
        mv      a1, s1
        mv      a2, s2
        mv      a3, s3
        mv      a4, s4
        mv      a5, s5
        call    count_amount
        add     s6, s6, a0
        
        mv      a0, s0
        addi    a1, s1, 1
        mv      a2, s2
        mv      a3, s3
        mv      a4, s4
        mv      a5, s5
        call    count_amount
        add     s6, s6, a0
        
        mv      a0, s0
        mv      a1, s1
        addi    a2, s2, 1
        mv      a3, s3
        mv      a4, s4
        mv      a5, s5
        call    count_amount
        add     s6, s6, a0
        
count_amount_ret:
        mv      a0, s6
        ld      ra,  0(sp)
        ld      s0,  8(sp)
        ld      s1, 16(sp)
        ld      s2, 24(sp)
        ld      s3, 32(sp)
        ld      s4, 40(sp)
        ld      s5, 48(sp)
        ld      s6, 56(sp)
        inc     sp, 64
        ret
        func_end count_amount

