.text
.global square
.global total

/*
| Register | Usage      | Type    | Description                   |
| -------- | ---------- | ------- | ----------------------------- |
| `a0`     | input      | integer | square number                 |
| `a0`     | output     | integer | low half of grains            |
| `a1`     | output     | integer | high half of grains           |
*/

/* extern uint64_t square(int32_t number); */
square:
        ret

/* extern uint64_t total(void); */
total:
        ret
