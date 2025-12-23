        .include "macros.inc"



        .set    CHUNKS_COUNT,   1024
        .set    CHUNKS_SIZE,    64
        .set    POOL_SIZE,      8 + (CHUNKS_COUNT * CHUNKS_SIZE)

        .set    RGB_R,          0
        .set    RGB_G,          1
        .set    RGB_B,          2
        .set    RGB_PAD,        3
        .set    RGB_CNT,        4
        
        .set    RED,            0
        .set    GREEN,          1
        .set    BLUE,           2
        .set    SPECIAL,        3



        .section .rodata
        .balign 8
jumps:  .quad   bush_red, bush_green, bush_blue
filename:
        .string "inputs/day03"
ans1fmt:.string "Answer for part 1: %d,%d,%d\n"
ansfmt: .string "Answer for part %d: %d\n"



        .bss
        .balign 8
pool:   .zero   POOL_SIZE
        .size   pool, POOL_SIZE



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
        clr     t0
        sw      t0, (sp)

loop_parse_input:
        dec     sp, 16
        sd      x0, RGB_PAD(sp)
        mv      a0, s10
        call    parse_integer
        sb      a1, RGB_R(sp)
        inc     a0
        call    parse_integer
        sb      a1, RGB_G(sp)
        mv      s2, a1
        inc     a0
        call    parse_integer
        sb      a1, RGB_B(sp)
        mv      s3, a1
        addi    s10, a0, 1

        blt     s10, s11, loop_parse_input

        mv      s0, sp

        
        # PART 1

        la      a0, pool
        li      a1, CHUNKS_COUNT
        li      a2, CHUNKS_SIZE
        call    pool_init
        
        la      a0, compar_rgb
        la      a1, pool
        call    redblacktree_init
        mv      s1, a0

        mv      s2, s0
loop_insert:
        lw      s3, (s2)
        beqz    s3, loop_insert_end
        la      a0, pool
        call    pool_alloc
        sw      s3, (a0)
        sw      x0, RGB_CNT(a0)
        mv      a1, a0
        mv      a0, s1
        call    redblacktree_insert_or_free
        lw      t0, RGB_CNT(a0)
        inc     t0
        sw      t0, RGB_CNT(a0)
        inc     s2, 16
        j       loop_insert
loop_insert_end:

        clr     s2
loop_copy:
        mv      a0, s1
        call    redblacktree_pop_leftmost
        beqz    a0, loop_copy_end
        inc     s2
        dec     sp, 16
        ld      t0, (a0)
        sd      t0, (sp)
        call    pool_free
        j       loop_copy
loop_copy_end:

        mv      a0, sp
        mv      a1, s2
        li      a2, 16
        la      a3, compar_cnt_inv
        call    quicksort

        la      a0, ans1fmt
        lb      a1, RGB_R(sp)
        lb      a2, RGB_G(sp)
        lb      a3, RGB_B(sp)
        call    printf

        mv      sp, s0


        # PART 2 / 3

        dec     sp, 16
        mv      s1, s0
        clr     s2
        clr     s3

loop_part23:
        lb      t0, RGB_R(s1)
        beqz    t0, loop_part23_end
        sb      t0, 0(sp)
        li      t0, RED
        sb      t0, 1(sp)
        
        lb      t0, RGB_G(s1)
        sb      t0, 2(sp)
        li      t0, GREEN
        sb      t0, 3(sp)
        
        lb      t0, RGB_B(s1)
        sb      t0, 4(sp)
        li      t0, BLUE
        sb      t0, 5(sp)
        
        mv      a0, sp
        li      a1, 3
        li      a2, 2
        la      a3, compar_byte_inv
        call    quicksort

        # check for Special
        lb      t0, 2(sp)
        lb      t1, 0(sp)
        beq     t0, t1, bush_special
        lb      t1, 4(sp)
        beq     t0, t1, bush_special

        lb      t0, 1(sp)
        mul8    t0
        la      t1, jumps
        add     t0, t0, t1
        ld      t0, (t0)
        jalr    x0, t0
        
bush_red:
        inc     s3, 5
        j       next

bush_green:
        inc     s2
        inc     s3, 2
        j       next

bush_blue:
        inc     s3, 4
        j       next

bush_special:
        inc     s3, 10

next:
        inc     s1, 16
        j       loop_part23
        
loop_part23_end:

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



        func_begin compar_byte_inv
compar_byte_inv:
        lb      t0, (a0)
        lb      t1, (a1)
        sub     a0, t1, t0
        ret
        func_end compar_byte_inv



        func_begin compar_cnt_inv
compar_cnt_inv:
        lw      t0, RGB_CNT(a0)
        lw      t1, RGB_CNT(a1)
        sub     a0, t1, t0
        ret
        func_end compar_cnt_inv



        func_begin compar_rgb
compar_rgb:
        lw      t0, (a0)
        lw      t1, (a1)
        sub     a0, t0, t1
        ret
        func_end compar_rgb

