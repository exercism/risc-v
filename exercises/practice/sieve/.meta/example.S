.text
.global sieve

/*
| Register | Usage        | Type    | Description                            |
| -------- | ------------ | ------- | -------------------------------------- |
| `a0`     | input        | address | destination array for prime numbers    |
| `a0`     | output       | integer | number of primes                       |
| `a1`     | input        | integer | limit                                  |
| `a2`     | temporary    | integer | size of table                          |
| `a3`     | temporary    | integer | 1                                      |
| `a4`     | temporary    | address | table last                             |
| `sp`     | stack        | address | stack pointer, table begin             |
| `t0`     | temporary    | address | output pointer                         |
| `t1`     | temporary    | address | pointer into table                     |
| `t2`     | temporary    | byte    | table entry                            |
| `t3`     | temporary    | integer | candidate prime                        |
| `t4`     | temporary    | address | pointer to multiple of candidate prime |
*/

/* extern size_t sieve(uint32_t *primes, uint32_t limit); */
sieve:
        move    t0, a0
        addi    a2, a1, 16
        andi    a2, a2, -16             /* limit, rounded up to next multiple of 16 */
        li      a3, 1
        sub     sp, sp, a2
        add     a4, sp, a1              /* pointer to sp + limit */
        addi    t1, a4, 1

.Lfill:
        addi    t1, t1, -1
        sb      zero, 0(t1)
        bne     t1, sp, .Lfill

        addi    t1, t1, 1
        j       .Ladvance

.Lcheck_prime:
        lb      t2, 0(t1)
        bnez    t2, .Ladvance           /* composite */

        sub     t3, t1, sp
        sw      t3, 0(t0)               /* output prime */
        addi    t0, t0, 4

        mul     t4, t3, t3
        add     t4, sp, t4
        j       .Lcompare_pointers

.Lupdate_table:
        sb      a3, 0(t4)               /* mark as composite */
        add     t4, t4, t3

.Lcompare_pointers:
        bleu    t4, a4, .Lupdate_table  /* repeat while multiple <= limit */

.Ladvance:
        addi    t1, t1, 1               /* advance to next candidate */
        bleu    t1, a4, .Lcheck_prime   /* repeat while candidate <= limit */

.Lreturn:
        sub     a0, t0, a0
        srli    a0, a0, 2               /* calculate number of output values */
        add     sp, sp, a2              /* restore original stack pointer */
        ret
