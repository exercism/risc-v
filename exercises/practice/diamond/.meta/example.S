.text
.global rows

/* extern void rows(char *buffer, char letter); */
rows:
        li      a2, 'A'
        li      a3, ' '
        li      a4, '\n'

        sub     t0, a1, a2
        li      t1, 0
        move    t2, a2
        li      t3, 1

.Lrow:
        move    t4, t0
        beqz    t4, .Lskip_left

.Lleft:
        sb      a3, 0(a0)
        addi    a0, a0, 1
        addi    t4, t4, -1
        bnez    t4, .Lleft

.Lskip_left:
        sb      t2, 0(a0)
        addi    a0, a0, 1

        move    t4, t1
        beqz    t4, .Lskip_middle

.Lmiddle:
        sb      a3, 0(a0)
        addi    a0, a0, 1
        addi    t4, t4, -1
        bnez    t4, .Lmiddle

.Lskip_middle:
        sb      t2, -1(a0)

        move    t4, t0
        beqz    t4, .Lskip_right

.Lright:
        sb      a3, 0(a0)
        addi    a0, a0, 1
        addi    t4, t4, -1
        bnez    t4, .Lright

.Lskip_right:
        sb      a4, 0(a0)
        addi    a0, a0, 1

        bnez    t1, .Lstep

        beq     a1, a2, .Lreturn

        blt     t3, zero, .Lreturn

.Lstep:
        sub     t0, t0, t3
        add     t1, t1, t3
        add     t1, t1, t3
        add     t2, t2, t3

        bnez    t0, .Lrow

        li      t3, -1
        j       .Lrow

.Lreturn:
        sb      zero, 0(a0)
        ret
