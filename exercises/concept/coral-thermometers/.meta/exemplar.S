.text
.global reading_at
.global coolest
.global total_change
.global deepest
.global calibrate
.global count_bleaching_risk

/* extern int32_t reading_at(const int16_t *log, int32_t index); */
reading_at:
        slli    t0, a1, 1               # offset = 2 * index
        add     t0, a0, t0              # address of log[index]
        lh      a0, 0(t0)
        ret

/* extern int32_t coolest(const int16_t *log, int32_t count); */
coolest:
        slli    t0, a1, 1
        add     t0, a0, t0              # end
        lh      t1, 0(a0)               # coolest so far
        addi    a0, a0, 2
.Lcoolest_loop:
        beq     a0, t0, .Lcoolest_done
        lh      t2, 0(a0)
        bge     t2, t1, .Lcoolest_next
        mv      t1, t2
.Lcoolest_next:
        addi    a0, a0, 2
        j       .Lcoolest_loop
.Lcoolest_done:
        mv      a0, t1
        ret

/* extern int32_t total_change(const int16_t *changes, int32_t count); */
total_change:
        slli    t0, a1, 1
        add     t0, a0, t0              # end
        li      t1, 0                   # total
.Ltotal_change_loop:
        beq     a0, t0, .Ltotal_change_done
        lh      t2, 0(a0)
        add     t1, t1, t2
        addi    a0, a0, 2
        j       .Ltotal_change_loop
.Ltotal_change_done:
        mv      a0, t1
        ret

/* extern int32_t deepest(const uint16_t *depths, int32_t count); */
deepest:
        slli    t0, a1, 1
        add     t0, a0, t0              # end
        lhu     t1, 0(a0)               # deepest so far
        addi    a0, a0, 2
.Ldeepest_loop:
        beq     a0, t0, .Ldeepest_done
        lhu     t2, 0(a0)
        ble     t2, t1, .Ldeepest_next
        mv      t1, t2
.Ldeepest_next:
        addi    a0, a0, 2
        j       .Ldeepest_loop
.Ldeepest_done:
        mv      a0, t1
        ret

/* extern void calibrate(int16_t *log, int32_t count, int32_t offset); */
calibrate:
        slli    t0, a1, 1
        add     t0, a0, t0              # end
.Lcalibrate_loop:
        beq     a0, t0, .Lcalibrate_done
        lh      t1, 0(a0)
        add     t1, t1, a2
        sh      t1, 0(a0)
        addi    a0, a0, 2
        j       .Lcalibrate_loop
.Lcalibrate_done:
        ret

/* extern int32_t count_bleaching_risk(const int16_t *log, int32_t count, int32_t threshold); */
count_bleaching_risk:
        slli    t0, a1, 1
        add     t0, a0, t0              # end
        li      t1, 0                   # risky readings
.Lcount_bleaching_risk_loop:
        beq     a0, t0, .Lcount_bleaching_risk_done
        lh      t2, 0(a0)
        blt     t2, a2, .Lcount_bleaching_risk_next
        addi    t1, t1, 1
.Lcount_bleaching_risk_next:
        addi    a0, a0, 2
        j       .Lcount_bleaching_risk_loop
.Lcount_bleaching_risk_done:
        mv      a0, t1
        ret
