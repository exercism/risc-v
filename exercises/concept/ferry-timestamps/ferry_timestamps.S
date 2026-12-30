.text
.global add_delay
.global journey_time
.global departs_before
.global minutes_to_us
.global arrival_time

/*
| Register | Usage     | Type    | Description           |
| -------- | --------- | ------- | --------------------- |
| `a0`     | input     | integer | low half of time_us   |
| `a1`     | input     | integer | high half of time_us  |
| `a2`     | input     | integer | delay_us              |
| `a0`     | output    | integer | low half of new time  |
| `a1`     | output    | integer | high half of new time |
*/

/* extern uint64_t add_delay(uint64_t time_us, uint32_t delay_us); */
add_delay:
        ret

/*
| Register | Usage     | Type    | Description               |
| -------- | --------- | ------- | ------------------------- |
| `a0`     | input     | integer | low half of depart_us     |
| `a1`     | input     | integer | high half of depart_us    |
| `a2`     | input     | integer | low half of arrive_us     |
| `a3`     | input     | integer | high half of arrive_us    |
| `a0`     | output    | integer | low half of journey time  |
| `a1`     | output    | integer | high half of journey time |
*/

/* extern uint64_t journey_time(uint64_t depart_us, uint64_t arrive_us); */
journey_time:
        ret

/*
| Register | Usage     | Type    | Description                   |
| -------- | --------- | ------- | ----------------------------- |
| `a0`     | input     | integer | low half of first_us          |
| `a1`     | input     | integer | high half of first_us         |
| `a2`     | input     | integer | low half of second_us         |
| `a3`     | input     | integer | high half of second_us        |
| `a0`     | output    | boolean | 1 if first is earlier, else 0 |
*/

/* extern int32_t departs_before(uint64_t first_us, uint64_t second_us); */
departs_before:
        ret

/*
| Register | Usage     | Type    | Description               |
| -------- | --------- | ------- | ------------------------- |
| `a0`     | input     | integer | minutes                   |
| `a0`     | output    | integer | low half of microseconds  |
| `a1`     | output    | integer | high half of microseconds |
*/

/* extern uint64_t minutes_to_us(uint32_t minutes); */
minutes_to_us:
        ret

/*
| Register | Usage     | Type    | Description               |
| -------- | --------- | ------- | ------------------------- |
| `a0`     | input     | integer | low half of depart_us     |
| `a1`     | input     | integer | high half of depart_us    |
| `a2`     | input     | integer | minutes                   |
| `a0`     | output    | integer | low half of arrival time  |
| `a1`     | output    | integer | high half of arrival time |
*/

/* extern uint64_t arrival_time(uint64_t depart_us, uint32_t minutes); */
arrival_time:
        ret
