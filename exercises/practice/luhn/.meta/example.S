.text
.global valid

/* extern int valid(const char *value); */
valid:
        move    a1, a0
        move    a2, zero                /* digit count */
        move    a3, zero                /* digit sum */
        li      t5, 10
        li      t6, ' '

.Lfirst_scan:
        lb      t0, 0(a1)               /* load byte */
        addi    a1, a1, 1
        beqz    t0, .Lend_first_scan

        beq     t0, t6, .Lfirst_scan

        addi    t0, t0, -'0'
        bgeu    t0, t5, .Lreject        /* unsigned >= */

        addi    a2, a2, 1
        j       .Lfirst_scan

.Lend_first_scan:
        move    a1, a0
        li      t0, 2
        blt     a2, t0, .Lreject

.Lsecond_scan:
        lb      t0, 0(a1)               /* load byte */
        addi    a1, a1, 1
        beq     t0, t6, .Lsecond_scan

        addi    t0, t0, -'0'
        andi    t3, a2, 1
        bnez    t3, .Ladd

        add     t0, t0, t0              /* multiply by 2 */
        bltu    t0, t5, .Ladd           /* unsigned < */

        addi    t0, t0, -9

.Ladd:
        add     a3, a3, t0
        addi    a2, a2, -1
        bnez    a2, .Lsecond_scan

        rem     t0, a3, t5
        bnez    t0, .Lreject

        li      a0, 1
        ret

.Lreject:
        move    a0, zero
        ret
