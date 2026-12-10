.text
.global square_root

/* extern size_t square_root(size_t radicand); */
square_root:
        move    a1, a0
        move    a0, zero
        j       .Lmultiply

.Lincrement:
        addi    a0, a0, 1

.Lmultiply:
        mul     t0, a0, a0
        blt     t0, a1, .Lincrement

        ret
