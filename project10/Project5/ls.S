#include <riscv.h>
	.data
LS__vtable:
	.word LS__Start
	.word LS__Print
	.word LS__Search
	.word LS__Init

	.text
	.align	4
	.globl	main
main:
main_framesize=4
	addi	sp,	sp,	-main_framesize
	sw	ra,	-4+main_framesize(sp)
L0:
	li	a0,	2
	la	a1,	LS__vtable
	call	_new
	// Call sink
	beq	a0,	zero,	_BADPTR
L1:
	li	a1,	10
	lw	a2,	-4(a0)
	lw	a2,	0(a2)
	jalr	a2
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	zero
	j	L2
L2:
	lw	ra,	-4+main_framesize(sp)
	// return from main
	addi	sp,	sp,	main_framesize
	jr	ra
	.text
	.align	4
	.globl	LS__Start
LS__Start:
LS__Start_framesize=16
	addi	sp,	sp,	-LS__Start_framesize
	sw	ra,	-16+LS__Start_framesize(sp)
	sw	s1,	-12+LS__Start_framesize(sp)
	sw	s2,	-8+LS__Start_framesize(sp)
	sw	s3,	-4+LS__Start_framesize(sp)
	mv	s3,	s4
	mv	s2,	s5
	mv	s1,	a0
L3:
	mv	a0,	zero
	mv	a0,	zero
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L4:
	lw	a2,	-4(a0)
	lw	a2,	12(a2)
	jalr	a2
	// Call sink
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L5:
	lw	a1,	-4(a0)
	lw	a1,	4(a1)
	jalr	a1
	// Call sink
	li	a0,	9999
	call	_printint
	// Call sink
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L6:
	li	a1,	8
	lw	a2,	-4(a0)
	lw	a2,	8(a2)
	jalr	a2
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L7:
	li	a1,	12
	lw	a2,	-4(a0)
	lw	a2,	8(a2)
	jalr	a2
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L8:
	li	a1,	17
	lw	a2,	-4(a0)
	lw	a2,	8(a2)
	jalr	a2
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L9:
	li	a1,	50
	lw	a2,	-4(a0)
	lw	a2,	8(a2)
	jalr	a2
	// Call sink
	call	_printint
	// Call sink
	li	a0,	55
	j	L10
L10:
	mv	s5,	s2
	mv	s4,	s3
	lw	s3,	-4+LS__Start_framesize(sp)
	lw	s2,	-8+LS__Start_framesize(sp)
	lw	s1,	-12+LS__Start_framesize(sp)
	lw	ra,	-16+LS__Start_framesize(sp)
	// return from LS__Start
	addi	sp,	sp,	LS__Start_framesize
	jr	ra
	.text
	.align	4
	.globl	LS__Print
LS__Print:
LS__Print_framesize=20
	addi	sp,	sp,	-LS__Print_framesize
	sw	ra,	-20+LS__Print_framesize(sp)
	sw	s1,	-16+LS__Print_framesize(sp)
	sw	s2,	-12+LS__Print_framesize(sp)
	sw	s3,	-8+LS__Print_framesize(sp)
	sw	s4,	-4+LS__Print_framesize(sp)
	mv	s4,	s5
	mv	s3,	s6
	mv	s2,	a0
L11:
	mv	s1,	zero
	li	a0,	1
	mv	s1,	a0
L12:
	mv	a1,	s1
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L13:
	lw	a0,	4(a0)
	blt	a1,	a0,	L14
L15:
	mv	a0,	zero
	j	L16
L14:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L17:
	lw	a1,	0(a0)
	mv	a0,	s1
	beq	a1,	zero,	_BADPTR
L18:
	blt	a0,	zero,	_BADSUB
L19:
	lw	a2,	-4(a1)
	bge	a0,	a2,	_BADSUB
L20:
	sll	a0,	a0,	2
	add	a0,	a1,	a0
	lw	a0,	0(a0)
	call	_printint
	// Call sink
	addi	a0,	s1,	1
	mv	s1,	a0
	j	L12
L16:
	mv	s6,	s3
	mv	s5,	s4
	lw	s4,	-4+LS__Print_framesize(sp)
	lw	s3,	-8+LS__Print_framesize(sp)
	lw	s2,	-12+LS__Print_framesize(sp)
	lw	s1,	-16+LS__Print_framesize(sp)
	lw	ra,	-20+LS__Print_framesize(sp)
	// return from LS__Print
	addi	sp,	sp,	LS__Print_framesize
	jr	ra
	.text
	.align	4
	.globl	LS__Search
LS__Search:
LS__Search_framesize=0
	mv	a2,	a0
L21:
	mv	a3,	zero
	mv	a0,	zero
	mv	a0,	zero
	mv	a4,	zero
	mv	a5,	zero
	li	a3,	1
	mv	a0,	zero
	mv	a0,	zero
L22:
	beq	a2,	zero,	_BADPTR
L23:
	lw	a4,	4(a2)
	blt	a3,	a4,	L24
L25:
	j	L26
L24:
	beq	a2,	zero,	_BADPTR
L27:
	lw	a4,	0(a2)
	beq	a4,	zero,	_BADPTR
L28:
	blt	a3,	zero,	_BADSUB
L29:
	lw	a5,	-4(a4)
	bge	a3,	a5,	_BADSUB
L30:
	sll	a5,	a3,	2
	add	a4,	a4,	a5
	lw	a4,	0(a4)
	addi	a5,	a1,	1
	blt	a4,	a1,	L31
L32:
	blt	a4,	a5,	L33
L34:
L35:
L36:
	addi	a3,	a3,	1
	j	L22
L31:
	j	L36
L33:
	li	a0,	1
	li	a0,	1
	beq	a2,	zero,	_BADPTR
L37:
	lw	a3,	4(a2)
	j	L35
L26:
	// return from LS__Search
	jr	ra
	.text
	.align	4
	.globl	LS__Init
LS__Init:
LS__Init_framesize=20
	addi	sp,	sp,	-LS__Init_framesize
	sw	ra,	-20+LS__Init_framesize(sp)
	sw	s1,	-16+LS__Init_framesize(sp)
	sw	s2,	-12+LS__Init_framesize(sp)
	sw	s3,	-8+LS__Init_framesize(sp)
	sw	s4,	-4+LS__Init_framesize(sp)
	mv	s4,	s5
	mv	s3,	s6
	mv	s2,	a0
L38:
	mv	a2,	zero
	mv	a3,	zero
	mv	a4,	zero
	mv	a5,	zero
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L39:
	sw	a1,	4(a0)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L40:
	addi	a0,	a0,	0
	mv	s1,	a0
	mv	a0,	a1
	call	_new
	// Call sink
	sw	a0,	0(s1)
	li	a2,	1
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L41:
	lw	a0,	4(a0)
	addi	a3,	a0,	1
L42:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L43:
	lw	a0,	4(a0)
	blt	a2,	a0,	L44
L45:
	mv	a0,	zero
	j	L46
L44:
	sll	a4,	a2,	1
	addi	a5,	a3,	-3
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L47:
	lw	a0,	0(a0)
	beq	a0,	zero,	_BADPTR
L48:
	blt	a2,	zero,	_BADSUB
L49:
	lw	a1,	-4(a0)
	bge	a2,	a1,	_BADSUB
L50:
	sll	a1,	a2,	2
	add	a1,	a0,	a1
	add	a0,	a4,	a5
	sw	a0,	0(a1)
	addi	a2,	a2,	1
	addi	a3,	a3,	-1
	j	L42
L46:
	mv	s6,	s3
	mv	s5,	s4
	lw	s4,	-4+LS__Init_framesize(sp)
	lw	s3,	-8+LS__Init_framesize(sp)
	lw	s2,	-12+LS__Init_framesize(sp)
	lw	s1,	-16+LS__Init_framesize(sp)
	lw	ra,	-20+LS__Init_framesize(sp)
	// return from LS__Init
	addi	sp,	sp,	LS__Init_framesize
	jr	ra
