# Ho Dac Tam, 25521633, tính l?u và in ?i?n n?ng 12 tháng
# Ma nguon 7 - phan du lieu
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"

reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48

# Ma nguon 8 - dien nang tung thang
.text
.globl main
main:
    la   $s0, reading
    la   $s1, usage
    addi $s2, $zero, 0
    addi $s3, $zero, 12

Loop:
    # Thoat neu i == n
    beq  $s2, $s3, Done

    # Tinh dia chi reading[i]
    sll  $t1, $s2, 2
    add  $t1, $t1, $s0

    # Doc reading[i] va reading[i+1]
    lw   $t3, 0($t1)
    lw   $t4, 4($t1)

    # Tinh dien nang
    sub  $t5, $t4, $t3

    # Luu vao usage[i]
    sll  $t2, $s2, 2
    add  $t2, $t2, $s1
    sw   $t5, 0($t2)

    # In "Thang "
    li   $v0, 4
    la   $a0, m1
    syscall

    # In i + 1
    li   $v0, 1
    addi $a0, $s2, 1
    syscall

    # In ": "
    li   $v0, 4
    la   $a0, m2
    syscall

    # In dien nang
    li   $v0, 1
    add  $a0, $t5, $zero
    syscall

    # Xuong dong
    li   $v0, 4
    la   $a0, nl
    syscall

    # Tang i va quay lai Loop
    addi $s2, $s2, 1
    j    Loop

Done:
    li   $v0, 10
    syscall
