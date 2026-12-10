.equ EMPTY_RESULT, 0
.equ INVALID_INPUT, -1

.text
.global is_palindrome
.global largest
.global smallest


/* extern int32_t is_palindrome(void *, void *, void *, int n); */
is_palindrome:
        li      t0, 10
        remu    t1, a3, t0
        divu    t2, a3, t0
        beqz    t1, .Lis_palindrome_trailing_zero

        beqz    t2, .Lis_palindrome_accept_palindrome

.Lis_palindrome_next:
        beq     t1, t2, .Lis_palindrome_accept_palindrome

        remu    a0, t2, t0
        divu    t2, t2, t0
        beq     t1, t2, .Lis_palindrome_accept_palindrome

        mul     t1, t0, t1
        add     t1, t1, a0
        ble     t1, t2, .Lis_palindrome_next

        move    a0, zero
        ret

.Lis_palindrome_accept_palindrome:
        li      a0, 1
        ret

.Lis_palindrome_trailing_zero:
        seqz    a0, a3
        ret


record_product:
        beq     a4, a3, .Lrecord_product_record_pair

        move    a4, a3
        sw      zero, 0(a5)

.Lrecord_product_record_pair:
        lw      t0, 0(a5)
        slli    t1, t0, 3
        add     t1, a5, t1
        sw      a1, 4(t1)
        sw      a2, 8(t1)
        addi    t0, t0, 1
        sw      t0, 0(a5)
        ret


/* extern int32_t largest(factor_t *factors, uint32_t min, uint32_t max); */
largest:
        move    t6, ra                  /* return address */
        move    a5, a0                  /* factors */
        move    a4, zero                /* best product so far */
        move    a6, a1
        bgt     a1, a2, .Llargest_invalid_input

.Llargest_start_inner:
        move    a1, a2

.Llargest_consider_inner:
        mul     a3, a1, a2
        bltu    a3, a4, .Llargest_next_outer

        call    is_palindrome
        bnez    a0, .Llargest_palindrome

.Llargest_next_inner:
        addi    a1, a1, -1
        bgeu    a1, a6, .Llargest_consider_inner

.Llargest_next_outer:
        addi    a2, a2, -1
        bgeu    a2, a6, .Llargest_start_inner

        move    t0, zero
        beq     a4, t0, .Llargest_empty_result

        move    a0, a4
        jr      t6

.Llargest_palindrome:
        call    record_product
        j       .Llargest_next_outer


.Llargest_empty_result:
        li      a0, EMPTY_RESULT
        jr      t6

.Llargest_invalid_input:
        li      a0, INVALID_INPUT
        jr      t6


/* extern int32_t smallest(factor_t *factors, uint32_t min, uint32_t max); */
smallest:
        move    t6, ra                  /* return address */
        move    a5, a0                  /* factors */
        li      a4, -1                  /* best product so far */
        move    a6, a2
        bgt     a1, a2, .Llargest_invalid_input

.Lsmallest_start_inner:
        move    a2, a1

.Lsmallest_consider_inner:
        mul     a3, a1, a2
        bgtu    a3, a4, .Lsmallest_next_outer

        call    is_palindrome
        bnez    a0, .Lsmallest_palindrome

.Lsmallest_next_inner:
        addi    a2, a2, 1
        bleu    a2, a6, .Lsmallest_consider_inner

.Lsmallest_next_outer:
        addi    a1, a1, 1
        bleu    a1, a6, .Lsmallest_start_inner

        li      t0, -1
        beq     a4, t0, .Llargest_empty_result

        move    a0, a4
        jr      t6

.Lsmallest_palindrome:
        call    record_product
        j       .Lsmallest_next_outer
