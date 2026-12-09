.text
.global square
.global total

/*
| Register | Usage     | Type    | Description                       |
| -------- | --------- | ------- | --------------------------------- |
| `a0`     | input     | integer | square number                     |
| `a0`     | output    | integer | low half of grains                |
| `a1`     | output    | integer | high half of grains               |
| `t0`     | temporary | integer | bit position, 0 to 63 when valid  |
| `t1`     | temporary | boolean | 1 if the bit is in the low half   |
| `t2`     | temporary | integer | bit position within the high half |
| `t3`     | temporary | boolean | 1 if the bit is in the high half  |
*/

/* extern uint64_t square(int32_t number); */
square:
        addi    t0, a0, -1
        sltiu   t1, t0, 32
        addi    t2, t0, -32
        sltiu   t3, t2, 32
        sll     a0, t1, t0
        sll     a1, t3, t2
        ret


/* extern uint64_t total(void); */
total:
        li      a0, -1
        li      a1, -1
        ret
