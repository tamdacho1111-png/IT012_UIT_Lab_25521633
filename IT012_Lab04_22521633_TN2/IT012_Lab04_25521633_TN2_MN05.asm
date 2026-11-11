# Ho Dac Tam, 25521633, nh?p s? kWh và xác ??nh b?c ?i?n
# Ma nguon 5 - phan bac dien nang
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
nl:     .asciiz "\n"

.text
.globl main
main:
    li   $v0, 4
    la   $a0, prompt
    syscall

    li   $v0, 5
    syscall
    add  $s0, $v0, $zero

    # Xac dinh bac
    slti $t0, $s0, 101
    bne  $t0, $zero, Bac1

    slti $t0, $s0, 201
    bne  $t0, $zero, Bac2

    slti $t0, $s0, 301
    bne  $t0, $zero, Bac3

    j Bac4

Bac1:
    li $s1, 1
    j Print

Bac2:
    li $s1, 2
    j Print

Bac3:
    li $s1, 3
    j Print

Bac4:
    li $s1, 4
    j Print

Print:
    li $v0, 4
    la $a0, msg
    syscall

    li $v0, 1
    add $a0, $s1, $zero
    syscall

    li $v0, 4
    la $a0, nl
    syscall

    li $v0, 10
    syscall
