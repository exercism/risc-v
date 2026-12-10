.text
.global total_sightings
.global weeks_to_train
.global digit_count
.global digit_sum
.global reverse_digits

/* extern int32_t total_sightings(int32_t days); */
total_sightings:
        li      t0, 0                   # total
        li      t1, 1                   # day
.Ltotal_sightings_loop:
        bgt     t1, a0, .Ltotal_sightings_done
        add     t0, t0, t1
        addi    t1, t1, 1
        j       .Ltotal_sightings_loop
.Ltotal_sightings_done:
        mv      a0, t0
        ret

/* extern int32_t weeks_to_train(int32_t needed); */
weeks_to_train:
        li      t0, 1                   # spotters
        li      t1, 0                   # weeks
.Lweeks_to_train_loop:
        bge     t0, a0, .Lweeks_to_train_done
        add     t0, t0, t0
        addi    t1, t1, 1
        j       .Lweeks_to_train_loop
.Lweeks_to_train_done:
        mv      a0, t1
        ret

/* extern int32_t digit_count(int32_t count); */
digit_count:
        li      t0, 0                   # digits
        li      t1, 10
.Ldigit_count_loop:
        addi    t0, t0, 1
        div     a0, a0, t1
        bnez    a0, .Ldigit_count_loop
        mv      a0, t0
        ret

/* extern int32_t digit_sum(int32_t band); */
digit_sum:
        li      t0, 0                   # sum
        li      t1, 10
.Ldigit_sum_loop:
        beqz    a0, .Ldigit_sum_done
        rem     t2, a0, t1
        add     t0, t0, t2
        div     a0, a0, t1
        j       .Ldigit_sum_loop
.Ldigit_sum_done:
        mv      a0, t0
        ret

/* extern int32_t reverse_digits(int32_t number); */
reverse_digits:
        li      t0, 0                   # reversed
        li      t1, 10
.Lreverse_digits_loop:
        beqz    a0, .Lreverse_digits_done
        rem     t2, a0, t1
        mul     t0, t0, t1
        add     t0, t0, t2
        div     a0, a0, t1
        j       .Lreverse_digits_loop
.Lreverse_digits_done:
        mv      a0, t0
        ret
