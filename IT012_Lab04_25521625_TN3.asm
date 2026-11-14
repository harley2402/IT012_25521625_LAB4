# Ho va ten: Nguyen Tien Tai
# MSSV: 25521625
# Ma nguon 8 – dien nang tung thang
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

.text
.globl main
main:
  la   $s0, reading     # $s0 = dia chi nen reading
  la   $s1, usage       # $s1 = dia chi nen usage
  addi $s2, $zero, 0    # i = 0
  addi $s3, $zero, 12   # n = 12 thang
Loop:
  # >>> thoat neu i == n
  beq $s2, $s3, Phase2
  # >>> tinh dia chi reading[i]
  sll $t1, $s2, 2
  addi $t2, $t1, 4
  add $t1, $t1, $s0
  add $t2, $t2, $s0
  # >>> $t3 = reading[i], $t4 = reading[i+1]
  lw $t3, 0($t1)
  lw $t4, 0($t2)
  # >>> $t5 = $t4 - $t3 (dien nang thang i+1)
  sub $t5, $t4, $t3
  # >>> tinh dia chi usage[i], luu $t5 vao usage[i]
  sll $t6, $s2, 2
  add $t6, $t6, $s1
  sw $t5, 0($t6)
  # >>> in “Thang “, i+1, “: ", $t5, xuong dong
  li $v0, 4
  la $a0, m1
  syscall
  li $v0, 1
  addi $a0, $s2, 1
  syscall
  li $v0, 4
  la $a0, m2
  syscall
  li $v0, 1
  add $a0, $t5, $zero
  syscall
  li $v0, 4
  la $a0, nl
  syscall
  # >>> i = i + 1, quay lai Loop
  addi $s2, $s2, 1
  j Loop
Phase2:
  addi $s2, $zero, 0    # i = 0
  addi $s4, $zero, 0
  lw $s5, 0($s1)
  addi $s6, $s2, 1
Loop2:
  beq $s2, $s3, Done
  sll $t1, $s2, 2
  add $t1, $t1, $s1
  lw $t2, 0($t1)
  add $s4, $s4, $t2 # tinh tong
  slt $t3, $s5, $t2
  beq $t3, $zero, Continue
  add $s5, $t2, $zero
  addi $s6, $s2, 1
  Continue:
  addi $s2, $s2, 1
  j Loop2
Done:
  li $v0, 4
  la $a0, mt
  syscall
  li $v0, 1
  add $a0, $s4, $zero
  syscall
  li $v0, 4
  la $a0, nl
  syscall
  li $v0, 4
  la $a0, mm
  syscall
  li $v0, 1
  add $a0, $s6, $zero
  syscall
  li $v0, 4
  la $a0, lp
  syscall
  li $v0, 1
  add $a0, $s5, $zero
  syscall
  li $v0, 4
  la $a0, rp
  syscall
  li $v0, 4
  la $a0, nl
  syscall
  li   $v0, 10
  syscall
