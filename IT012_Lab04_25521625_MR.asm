# Ho va ten: Nguyen Tien Tai
# MSSV: 25521625
# Phan bac dien nang
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
bac:	 .asciiz "Bac "
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48
cnt:	 .word 0, 0, 0, 0
.text
.globl main
main:
  la   $s0, reading     # $s0 = dia chi nen reading
  la   $s1, usage       # $s1 = dia chi nen usage
  la   $s4, cnt	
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
  # >>> i = i + 1, quay lai Loop
  addi $s2, $s2, 1
  j Loop
Phase2:
  addi $s2, $zero, 0    # i = 0
Loop2:
  beq $s2, $s3, Phase3
  sll $t1, $s2, 2
  add $t1, $t1, $s1
  lw $t2, 0($t1)
  
  addi $t3, $zero, 1
  slti $t4, $t2, 101
  beq $t4, $t3, Bac1
  slti $t4, $t2, 151
  beq $t4, $t3, Bac2
  slti $t4, $t2, 201
  beq $t4, $t3, Bac3
  j Bac4
  Bac1: 
  add $t5, $s4, 0
  j End
  Bac2:
  add $t5, $s4, 4
  j End
  Bac3:
  add $t5, $s4, 8
  j End
  Bac4:
  add $t5, $s4, 12
  j End
  End:
  lw $t6, ($t5)
  addi $t6, $t6, 1
  sw $t6, ($t5)
  addi $s2, $s2, 1
  j Loop2
Phase3:
  addi $s2, $zero, 0    # i = 0
  addi $s7, $zero, 4	# n = 3
Loop3:
  beq $s2, $s7, Done
  sll $t1, $s2, 2
  add $t1, $t1, $s4
  lw $t2, 0($t1)
  li $v0, 4
  la $a0, bac
  syscall
  addi $t3, $s2, 1
  li $v0, 1
  add $a0, $t3, $zero 
  syscall
  li $v0, 4
  la $a0, m2
  syscall
  li $v0, 1
  add $a0, $t2, $zero
  syscall
  li $v0, 4
  la $a0, nl
  syscall
  
  addi $s2, $s2, 1
  j Loop3
 Done:
  li   $v0, 10
  syscall
