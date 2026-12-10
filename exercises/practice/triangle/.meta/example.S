.text
.global equilateral
.global isosceles
.global scalene

/* extern int equilateral(long a, long b, long c); */
equilateral:
        bne     a0, a1, .Lreject
        bne     a1, a2, .Lreject
        j       .Lvalidate

/* extern int isosceles(long a, long b, long c); */
isosceles:
        beq     a0, a1, .Lvalidate
        beq     a1, a2, .Lvalidate
        beq     a2, a0, .Lvalidate

.Lreject:
        move    a0, zero
        ret

/* extern int scalene(long a, long b, long c); */
scalene:
        beq     a0, a1, .Lreject
        beq     a1, a2, .Lreject
        beq     a2, a0, .Lreject

.Lvalidate:
        ble     a0, zero, .Lreject
        ble     a1, zero, .Lreject
        ble     a2, zero, .Lreject
        add     t0, a1, a2
        add     t1, a2, a0
        add     t2, a0, a1
        blt     t0, a0, .Lreject
        blt     t1, a1, .Lreject
        blt     t2, a2, .Lreject
        li      a0, 1
        ret
