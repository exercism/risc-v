.equ INVALID, 0
.equ DEFICIENT, 1
.equ PERFECT, 2
.equ ABUNDANT, 3

.text
.global classify

/* extern category_t classify(int number); */
classify:
        neg     t0, a0                  /* total of factors, minus number */
        move    t1, zero
        bgtz    a0, .Lnext

        li      a0, INVALID
        ret

.Lcheck:
        rem     t3, a0, t1
        bnez    t3, .Lnext

        add     t0, t0, t1
        beq     t2, a0, .Lnext          /* is factor the square root of number? */

        div     t4, a0, t1
        add     t0, t0, t4

.Lnext:
        addi    t1, t1, 1               /* candidate factor */
        mul     t2, t1, t1
        ble     t2, a0, .Lcheck

        bgt     t0, a0, .Labundant

        blt     t0, a0, .Ldeficient

        li      a0, PERFECT
        ret

.Labundant:
        li      a0, ABUNDANT
        ret

.Ldeficient:
        li      a0, DEFICIENT
        ret
