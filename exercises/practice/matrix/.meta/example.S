.text
.global row
.global column


/* extern size_t column(int32_t *buffer, const char *input, size_t index) */
column:
        move 	a3, a2
        move 	a2, zero 		/* accept any row */
        j 	process


/* extern size_t row(int32_t *buffer, const char *input, size_t index) */
row:
        move 	a3, zero 		/* accept any column */


/* size_t process(int32_t *buffer, const char *input, size_t row, size_t column) */
process:
	move 	a4, a0 			/* start of output buffer */
	li 	a5, 10
	li 	a6, '-'
	li  	a7, '0'
	li 	t5, '\n'
	li 	t6, ' '
	move	t0, zero

.Lnewline:
	addi	t0, t0, 1 		/* current row */
	li 	t1, 1 			/* current column */

.Lfilter:
	beq 	t0, a2, .Laccept

	beq 	t1, a3, .Laccept

.Lskip:
	lbu 	t2, 0(a1)
	addi 	a1, a1, 1
	bgt 	t2, t6, .Lskip 		 /* consume until we reach whitespace */

.Ladvance:
	beqz 	t2, .Lreturn 		 /* end of string */

	beq 	t2, t5, .Lnewline

	addi 	t1, t1, 1 		/* current column */
	j 	.Lfilter

.Lreturn:
	sub 	a0, a0, a4
	srl 	a0, a0, 2 		/* divide by 4 */
	ret

.Laccept:
	move 	t4, zero 		/* not negative */
	move 	t3, zero
	lbu 	t2, 0(a1)
	addi 	a1, a1, 1
	bne 	t2, a6, .Laccept_digit

	li 	t4, 1 			/* negative */
	lbu 	t2, 0(a1)
	addi 	a1, a1, 1

.Laccept_digit:
	sub 	t2, t2, a7 		/* 0..9 */
	mul 	t3, a5, t3
	add 	t3, t3, t2
	lbu 	t2, 0(a1)
	addi 	a1, a1, 1
	bgt 	t2, t6, .Laccept_digit

	beqz 	t4, .Lwrite
	neg 	t3, t3

.Lwrite:
	sw 	t3, 0(a0)
	addi 	a0, a0, 4
	j 	.Ladvance
