.text
.global is_isogram

/* extern int is_isogram(const char *phrase); */
is_isogram:
        move    t0, zero                /* set of letters seen */
        li      t5, 1
        li      t6, 26
        j       .Lread

.Lupdate:
        ori     t1, t1, 32              /* force lower-case */
        addi    t1, t1, -'a'
        bgeu    t1, t6, .Lread          /* not alphabetic? */

        sll     t2, t5, t1
        move    t3, t0
        or      t0, t0, t2
        bne     t0, t3, .Lread          /* has set changed? */

        move    a0, zero
        ret

.Lread:
        lb      t1, 0(a0)
        addi    a0, a0, 1               /* increment input pointer */
        bnez    t1, .Lupdate

        li      a0, 1
        ret
