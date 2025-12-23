        .include "macros.inc"

        .globl  _start


        .section .rodata
filename:
        .string "inputs/day02"
        .string "inputs/day02-test"
ansfmt: .string "Part %d answer: %d\n"


        .set    MAX_INPUT_LEN,  4096
        .set    FIBO_COUNT,     30



        .bss
        .balign 8

mvmts:  .space  MAX_INPUT_LEN
        .size   mvmts, MAX_INPUT_LEN

heights:.space  4 * MAX_INPUT_LEN
        .size   mvmts, 4 * MAX_INPUT_LEN

fibo:   .space  4 * FIBO_COUNT
        .size   fibo, 4 * FIBO_COUNT



        .text
        .balign 8



        func_begin _start
_start:
        la      a0, filename
        call    map_input_file
        mv      s10, a0
        add     s11, a0, a1

        clr     s0
        la      t4, mvmts
        li      t2, '^'
loop_copy:
        lb      t0, (s10)
        li      t1, -1
        bne     t0, t2, not_up
        li      t1, 1
not_up:
        sb      t1, (t4)
        inc     s10
        inc     t4
        inc     s0
        blt     s10, s11, loop_copy
        dec     s0      # un-count final \n
        sb      x0, -1(t4)


        # PART 1

        mv      t0, s0
        la      t1, mvmts
        la      t2, heights
        clr     t3
loop_part1:
        lb      t4, (t1)
        add     t3, t3, t4
        sw      t3, (t2)
        dec     t0
        inc     t1
        inc     t2, 4
        bnez    t0, loop_part1

        la      a0, heights
        mv      a1, s0
        call    find_max

        mv      a2, a0
        li      a1, 1
        la      a0, ansfmt
        call    printf


        # PART 2
        
        mv      t0, s0
        la      t1, mvmts
        la      t2, heights
        clr     t3      # height
        clr     t4      # current movement (1 / -1)
        clr     t5      # increment
loop_part2:
        lb      t6, (t1)
        beq     t6, t4, no_mvmt_change
        mv      t4, t6
        clr     t5
no_mvmt_change:
        inc     t5
        mul     a0, t5, t4
        add     t3, t3, a0
        sw      t3, (t2)
        dec     t0
        inc     t1
        inc     t2, 4
        bnez    t0, loop_part2

        la      a0, heights
        mv      a1, s0
        call    find_max

        mv      a2, a0
        li      a1, 2
        la      a0, ansfmt
        call    printf


        # PART 3

        li      t0, 0           # A
        li      t1, 1           # B
        clr     t2              # index
        li      t3, FIBO_COUNT
        la      t4, fibo
loop_fibo:
        sw      t0, (t4)
        add     t5, t0, t1
        mv      t0, t1
        mv      t1, t5
        inc     t2
        inc     t4, 4
        blt     t2, t3, loop_fibo

        clr     s1
        la      t0, fibo
        la      t1, mvmts
        la      t2, heights
        clr     t3              # height
        lb      t4, (t1)        # current movement (1 / -1)
        li      t5, 1           # consecutive counter
        inc     t1
loop_part3:
        lb      t6, (t1)
        beq     t6, t4, no_new_mvmt3
        mul4    t5
        add     a0, t5, t0
        lw      t5, (a0)
        mul     t5, t5, t4
        add     t3, t3, t5
        sw      t3, (t2)
        inc     t2, 4
        clr     t5
        inc     s1
        beqz    t6, loop_part3_end
        mv      t4, t6
no_new_mvmt3:
        inc     t5
        inc     t1
        j       loop_part3
loop_part3_end:

        la      a0, heights
        mv      a1, s1
        call    find_max

        mv      a2, a0
        li      a1, 3
        la      a0, ansfmt
        call    printf

        exit
        func_end _start
        


        # a0: addr
        # a1: count
        func_begin find_max
find_max:
        clr     t0      # max
loop_find_max:
        lw      t1, (a0)
        ble     t1, t0, no_new_max
        mv      t0, t1
no_new_max:
        inc     a0, 4
        dec     a1
        bnez    a1, loop_find_max
        mv      a0, t0
        ret
        func_end find_max

