# Ho Dac Tam, 25521633, tính ?i?n n?ng t?ng tháng và c? n?m, tìm tháng tiêu th? cao nh?t, ??m s? tháng theo t?ng b?c giá ?i?n
# IT012 Lab04 - Mo rong: dem so thang theo bac gia
# Du lieu goc cua Ma nguon 7
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
mb:      .asciiz "Bac "
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48
cnt:     .word 0, 0, 0, 0

.text
.globl main
main:
    la   $s0, reading        # dia chi nen reading
    la   $s1, usage          # dia chi nen usage
    addi $s2, $zero, 0      # i = 0
    addi $s3, $zero, 12     # n = 12
    addi $s4, $zero, 0      # tong
    addi $s5, $zero, 0      # dien nang lon nhat
    addi $s6, $zero, 0      # thang lon nhat

Loop:
    beq  $s2, $s3, DoneLoop
    sll  $t1, $s2, 2
    add  $t1, $t1, $s0
    lw   $t3, 0($t1)         # reading[i]
    lw   $t4, 4($t1)         # reading[i+1]
    sub  $t5, $t4, $t3       # usage[i]
    sll  $t2, $s2, 2
    add  $t2, $t2, $s1
    sw   $t5, 0($t2)

    add  $s4, $s4, $t5
    slt  $t6, $s5, $t5
    beq  $t6, $zero, SkipMax
    add  $s5, $t5, $zero
    addi $s6, $s2, 1
SkipMax:
    li   $v0, 4
    la   $a0, m1
    syscall
    li   $v0, 1
    addi $a0, $s2, 1
    syscall
    li   $v0, 4
    la   $a0, m2
    syscall
    li   $v0, 1
    add  $a0, $t5, $zero
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall

    addi $s2, $s2, 1
    j    Loop

DoneLoop:
    li   $v0, 4
    la   $a0, mt
    syscall
    li   $v0, 1
    add  $a0, $s4, $zero
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall

    li   $v0, 4
    la   $a0, mm
    syscall
    li   $v0, 1
    add  $a0, $s6, $zero
    syscall
    li   $v0, 4
    la   $a0, lp
    syscall
    li   $v0, 1
    add  $a0, $s5, $zero
    syscall
    li   $v0, 4
    la   $a0, rp
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall

    # Duyet lai usage va dem 4 bac gia:
    # bac 1: <=100; bac 2: 101..150
    # bac 3: 151..200; bac 4: >200
    addi $s2, $zero, 0
    la   $t7, cnt
CountLoop:
    beq  $s2, $s3, PrintCount
    sll  $t1, $s2, 2
    add  $t2, $s1, $t1
    lw   $t5, 0($t2)

    slti $t6, $t5, 101
    bne  $t6, $zero, Bac1
    slti $t6, $t5, 151
    bne  $t6, $zero, Bac2
    slti $t6, $t5, 201
    bne  $t6, $zero, Bac3
    j    Bac4

Bac1:
    addi $t3, $zero, 0
    j    UpdateCount
Bac2:
    addi $t3, $zero, 4
    j    UpdateCount
Bac3:
    addi $t3, $zero, 8
    j    UpdateCount
Bac4:
    addi $t3, $zero, 12

UpdateCount:
    add  $t4, $t7, $t3
    lw   $t6, 0($t4)
    addi $t6, $t6, 1
    sw   $t6, 0($t4)
    addi $s2, $s2, 1
    j    CountLoop

PrintCount:
    addi $s2, $zero, 0
PrintLoop:
    addi $t1, $zero, 4
    beq  $s2, $t1, Exit
    li   $v0, 4
    la   $a0, mb
    syscall
    li   $v0, 1
    addi $a0, $s2, 1
    syscall
    li   $v0, 4
    la   $a0, m2
    syscall
    sll  $t1, $s2, 2
    add  $t2, $t7, $t1
    lw   $a0, 0($t2)
    li   $v0, 1
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall
    addi $s2, $s2, 1
    j    PrintLoop

Exit:
    li   $v0, 10
    syscall
