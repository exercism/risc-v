.section .rodata
sure: .string "Sure."
whoa: .string "Whoa, chill out!"
calm: .string "Calm down, I know what I'm doing!"
fine: .string "Fine. Be that way!"
whatever: .string "Whatever."

.text
.global response

/* extern const char *response(const char *hey_bob); */
response:
        move    t1, zero                /* most recent non-whitespace character */
        move    t2, zero                /* count upper case */
        move    t3, zero                /* count lower case */
        li      t4, '?'
        li      t5, ' '
        li      t6, 26
        j       .Lread

.Lupper:
        addi    t2, t2, 1               /* increment upper case count */

.Lread:
        lb      t0, 0(a0)
        addi    a0, a0, 1
        beqz    t0, .Lselect_response

        ble     t0, t5, .Lread

        move    t1, t0                  /* non-whitespace character */
        addi    t0, t0, -'A'
        bltu    t0, t6, .Lupper

        addi    t0, t0, -32
        bgeu    t0, t6, .Lread

        addi    t3, t3, 1               /* increment lower case count */
        j       .Lread

.Lselect_response:
        beqz    t1, .Lsilence

        bnez    t3, .Lnot_yell          /* does the input contain lower case letters? */
        beqz    t2, .Lnot_yell          /* does the input contain no upper case letters? */

        beq     t1, t4, .Lcalm

        la      a0, whoa
        ret

.Lcalm:
        la      a0, calm
        ret


.Lnot_yell:
        beq     t1, t4, .Lsure

        la      a0, whatever
        ret

.Lsure:
        la      a0, sure
        ret

.Lsilence:
        la      a0, fine
        ret
