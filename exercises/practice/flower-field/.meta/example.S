.text
.global annotate

/*
| Register | Usage        | type    | Description                                   |
| -------- | ------------ | ------- | --------------------------------------------- |
| `a0`     | input/output | address | null-terminated output string                 |
| `a1`     | input        | address | null-terminated input string                  |
| `a1`     | temporary    | byte    | flower character '*'                          |
| `a2`     | temporary    | address | pointer into input                            |
| `a3`     | temporary    | address | location of input's null terminator           |
| `a4`     | temporary    | address | row of adjacent square                        |
| `a5`     | temporary    | address | previous row (or current for first row)       |
| `a6`     | temporary    | address | current row                                   |
| `a7`     | temporary    | address | next row (or current for last row)            |
| `t0`     | temporary    | integer | previous column (or current for first column) |
| `t1`     | temporary    | integer | current column                                |
| `t2`     | temporary    | integer | next column (or current for last column)      |
| `t3`     | temporary    | byte    | input character                               |
| `t4`     | temporary    | integer | line length (including newline character)     |
| `t5`     | temporary    | integer | column of adjacent square                     |
| `t6`     | temporary    | integer | number of adjacent flowers                    |
*/

/* extern void annotate(char *buffer, const char *garden); */
annotate:
        move    a2, a1
        lb      t3, 0(a2)               /* read first byte of garden */
        beqz    t3, .Lreturn

.Lfind_newline:
        lb      t3, 0(a2)
        addi    a2, a2, 1
        li      t6, '\n'
        bne     t3, t6, .Lfind_newline
        sub     t4, a2, a1              /* line length (including newline character) */
        move    a2, a1

.Lfind_null:
        add     a2, a2, t4              /* jump ahead by line length */
        lb      t3, 0(a2)
        bnez    t3, .Lfind_null
        move    a3, a2                  /* location of input's null terminator */

        move    a6, a1
        move    a7, a1                  /* start of first row */
        li      a1, '*'                 /* flower character */

.Lnext_row:
        move    t1, zero                /* first column */
        move    t2, zero
        move    a5, a6                  /* current row becomes previous row */
        move    a6, a7                  /* next row becomes current row */

        add     a7, a6, t4              /* next row */
        bne     a7, a3, .Lfirst_column
        move    a7, a6                  /* last row */

.Lfirst_column:
        li      t0, 1
        beq     t4, t0, .Lwrite_newline /* jump ahead if rows contain no squares */

.Lnext_column:
        move    t0, t1                  /* current column becomes previous column */
        move    t1, t2                  /* next column becomes current column */
        addi    t2, t1, 2

        move    t3, t2
        move    t2, t1
        beq     t3, t4, .Lcheck_flower  /* no more columns? */

        addi    t2, t2, 1               /* next column */

        .Lcheck_flower:
        add     a2, a6, t1              /* address of garden square */
        lb      t3, 0(a2)
        beq     t3, a1, .Lwrite_square  /* jump ahead if we have reached a flower */

        move    t6, zero                /* number of adjacent flowers */
        sub     a4, a5, t4

.Ladjacent_row:
        add     a4, a4, t4              /* address of adjacent row: a5, a5+t4, a7 */
        addi    t5, t0, -1

.Ladjacent_column:
        addi    t5, t5, 1               /* index of adjacent column: t0, t0+1, t2 */

        add     a2, a4, t5              /* address of adjacent square */
        lb      t3, 0(a2)
        bne     t3, a1, .Lnext_adjacent
        addi    t6, t6, 1               /* update flower count */

.Lnext_adjacent:
        bne     t5, t2, .Ladjacent_column
        bne     a4, a7, .Ladjacent_row

        li      t3, ' '
        beqz    t6, .Lwrite_square
        addi    t3, t6, '0'             /* flower count, as aSCII digit */

.Lwrite_square:
        sb      t3, 0(a0)
        addi    a0, a0, 1               /* increment output pointer */
        bne     t1, t2, .Lnext_column

.Lwrite_newline:
        li      t6, '\n'
        sb      t6, 0(a0)               /* write '\n' */
        addi    a0, a0, 1
        bne     a6, a7, .Lnext_row

.Lreturn:
        sb      zero, 0(a0)             /* null terminator */
        ret
