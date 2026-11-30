# Ma nguon 4 -- thu tuc long nhau (co loi)
.data
m1: .asciiz "Dien nang: "
nl: .asciiz "\n"
.text
.globl main
main:
  li   $a0, 1000
  li   $a1, 1095
  jal  report
  li   $v0, 10
  syscall
# report: in dien nang cua mot thang
report:
  addi $sp, $sp, -4
  sw $ra, 0($sp)
  
  jal  usage            # $v0 = dien nang
  add  $t0, $v0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  
  lw $ra, 0($sp)
  addi $sp, $sp, 4
  jr   $ra
usage:
  sub  $v0, $a1, $a0
  jr   $ra
  
year_report:
  addi $sp, $sp, -24
  sw $ra, 20($sp)
  sw $s0, 0($sp)
  sw $s1, 4($sp)
  sw $s2, 8($sp)
  sw $s3, 12($sp)
  sw $s4, 16($sp)

# Than thu tuc

  lw $ra, 20($sp)
  lw $s0, 0($sp)
  lw $s1, 4($sp)
  lw $s2, 8($sp)
  lw $s3, 12($sp)
  lw $s4, 16($sp)
  addi $sp, $sp, 24
  jr $ra