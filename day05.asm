        .include "macros.inc"


        .set    LETTER,         0
        .set    OTHER_END,      1
        .set    VISITED,        2
        .set    UNPOWERED,      3


        .section .rodata
filename:
        .string "inputs/day05"
ansfmt: .string "Answer for part %d: %d\n"
ans2fmt:.string "Answer for part 2: %s\n"



        .bss
        .balign 8
p2str:  .zero   128



        .text
        .balign 8




        .globl _start
        func_begin _start
_start:
        la      a0, filename
        call    map_input_file
        mv      s10, a0
        add     s11, a0, a1

        dec     sp, 120 * 4
        mv      s0, sp
        li      t0, '\n'
        li      t3, -1
loop_init:
        lb      t1, (s10)
        beq     t1, t0, loop_init_end
        sb      t1, LETTER(s0)
        andi    t2, t1, 0b0100000
        sb      t2, UNPOWERED(s0)
        sb      x0, VISITED(s0)
        sb      t3, OTHER_END(s0)
        inc     s10
        inc     s0, 4
        j       loop_init
loop_init_end:
        sb      x0, LETTER(s0)


        mv      s0, sp
        clr     a0
loop_ends:
        lb      t0, LETTER(s0)
        beqz    t0, loop_ends_end
        lb      t6, OTHER_END(s0)
        bgez    t6, loop_ends_next
        addi    s2, s0, 4
        addi    a2, a0, 1
loop_exit:
        lb      t2, LETTER(s2)
        beqz    t2, loop_ends_end
        bne     t2, t0, loop_exit_next
        sb      a2, OTHER_END(s0)
        sb      a0, OTHER_END(s2)
        j       loop_ends_next
loop_exit_next:
        inc     s2, 4
        inc     a2
        j       loop_exit
loop_ends_next:
        inc     s0, 4
        inc     a0
        j       loop_ends
loop_ends_end:


        # PART 1/3

        mv      s0, sp
        clr     s1
        clr     s3
        clr     t0
        
loop:
        lb      t1, LETTER(s0)
        beqz    t1, loop_end
        li      t1, 1
        sb      t1, VISITED(s0)

        lb      t1, OTHER_END(s0)
        sub     t3, t1, t0              # number of steps

        mv      t4, t3

        # absolute value
        srai    t2, t3, 63      
        xor     t3, t3, t2
        sub     t3, t3, t2

        add     s1, s1, t3
        lb      t2, UNPOWERED(s0)
        bnez    t2, unpowered
        neg     t3, t3
unpowered:
        add     s3, s3, t3

        add     t0, t0, t4
        mul4    t4
        add     s0, s0, t4
        li      t2, 1
        sb      t2, VISITED(s0)
        inc     t0
        inc     s0, 4
        
        j       loop
loop_end:


        # PART 2

        mv      s0, sp
        mv      t0, sp
        dec     sp, 128
        mv      t6, sp
loop_string:
        lb      t1, LETTER(t0)
        beqz    t1, loop_string_end
        lb      t2, VISITED(t0)
        bnez    t2, visited
        sb      t1, (t6)
        inc     t6
        li      t1, 1
        sb      t1, VISITED(t0)
        lb      t2, OTHER_END(t0)
        mul4    t2
        add     t2, t2, s0
        sb      t1, VISITED(t2)
visited:
        inc     t0, 4
        j       loop_string
loop_string_end:
        sb      x0, (t6)
        

        la      a0, ansfmt
        li      a1, 1
        mv      a2, s1
        call    printf

        la      a0, ans2fmt
        mv      a1, sp
        call    printf

        la      a0, ansfmt
        li      a1, 3
        mv      a2, s3
        call    printf

        exit
        
        func_end _start

