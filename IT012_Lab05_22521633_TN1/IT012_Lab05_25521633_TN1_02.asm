# Ma nguon 2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall
  
  add $a0, $v0, $zero
  jal tier
  add $t1, $v0, $zero
  li $v0, 4
  la $a0, msg
  syscall
  add $a0, $t1, $zero
  li $v0, 1
  syscall

  li   $v0, 10
  syscall
# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
tier:
  li $v0, 1
  slti $t0, $a0, 101
  bne $t0, $zero, finish

  li $v0, 2
  slti $t0, $a0, 151
  bne $t0, $zero, finish

  li $v0, 3
  slti $t0, $a0, 201
  bne $t0, $zero, finish

  li $v0, 4
  # >>> xac dinh bac theo Bang 2
finish:
  jr   $ra