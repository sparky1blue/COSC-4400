#include <riscv.h>
	.data
BBS__vtable:
	.word BBS__Start
	.word BBS__Sort
	.word BBS__Print
	.word BBS__Init

	.text
	.align	4
	.globl	main
main:
main_framesize=4
	addi	sp,	sp,	-main_framesize
	sw	ra,	-4+main_framesize(sp)
L0:
	li	a0,	2
	la	a1,	BBS__vtable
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
	.globl	BBS__Start
BBS__Start:
BBS__Start_framesize=16
	addi	sp,	sp,	-BBS__Start_framesize
	sw	ra,	-16+BBS__Start_framesize(sp)
	sw	s1,	-12+BBS__Start_framesize(sp)
	sw	s2,	-8+BBS__Start_framesize(sp)
	sw	s3,	-4+BBS__Start_framesize(sp)
	mv	s3,	s4
	mv	s2,	s5
	mv	s1,	a0
L3:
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
	lw	a1,	8(a1)
	jalr	a1
	// Call sink
	li	a0,	99999
	call	_printint
	// Call sink
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L6:
	lw	a1,	-4(a0)
	lw	a1,	4(a1)
	jalr	a1
	// Call sink
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L7:
	lw	a1,	-4(a0)
	lw	a1,	8(a1)
	jalr	a1
	// Call sink
	mv	a0,	zero
	j	L8
L8:
	mv	s5,	s2
	mv	s4,	s3
	lw	s3,	-4+BBS__Start_framesize(sp)
	lw	s2,	-8+BBS__Start_framesize(sp)
	lw	s1,	-12+BBS__Start_framesize(sp)
	lw	ra,	-16+BBS__Start_framesize(sp)
	// return from BBS__Start
	addi	sp,	sp,	BBS__Start_framesize
	jr	ra
	.text
	.align	4
	.globl	BBS__Sort
BBS__Sort:
BBS__Sort_framesize=0
L9:
	mv	a1,	zero
	mv	a2,	zero
	mv	a3,	zero
	mv	a4,	zero
	mv	a3,	zero
	mv	a3,	zero
	mv	a5,	zero
	mv	a4,	zero
	beq	a0,	zero,	_BADPTR
L10:
	lw	a1,	4(a0)
	addi	a1,	a1,	-1
	addi	a2,	zero,	-1
L11:
	blt	a2,	a1,	L12
L13:
	mv	a0,	zero
	j	L14
L12:
	li	a5,	1
L15:
	addi	a3,	a1,	1
	blt	a5,	a3,	L16
L17:
	addi	a1,	a1,	-1
	j	L11
L16:
	addi	a3,	a5,	-1
	beq	a0,	zero,	_BADPTR
L18:
	lw	a4,	0(a0)
	beq	a4,	zero,	_BADPTR
L19:
	blt	a3,	zero,	_BADSUB
L20:
	lw	a6,	-4(a4)
	bge	a3,	a6,	_BADSUB
L21:
	sll	a3,	a3,	2
	add	a3,	a4,	a3
	lw	a3,	0(a3)
	beq	a0,	zero,	_BADPTR
L22:
	lw	a4,	0(a0)
	beq	a4,	zero,	_BADPTR
L23:
	blt	a5,	zero,	_BADSUB
L24:
	lw	a6,	-4(a4)
	bge	a5,	a6,	_BADSUB
L25:
	sll	a6,	a5,	2
	add	a4,	a4,	a6
	lw	a4,	0(a4)
	blt	a4,	a3,	L26
L27:
L28:
	addi	a5,	a5,	1
	j	L15
L26:
	addi	a3,	a5,	-1
	beq	a0,	zero,	_BADPTR
L29:
	lw	a4,	0(a0)
	beq	a4,	zero,	_BADPTR
L30:
	blt	a3,	zero,	_BADSUB
L31:
	lw	a6,	-4(a4)
	bge	a3,	a6,	_BADSUB
L32:
	sll	a6,	a3,	2
	add	a4,	a4,	a6
	lw	a4,	0(a4)
	beq	a0,	zero,	_BADPTR
L33:
	lw	a6,	0(a0)
	beq	a6,	zero,	_BADPTR
L34:
	blt	a3,	zero,	_BADSUB
L35:
	lw	a7,	-4(a6)
	bge	a3,	a7,	_BADSUB
L36:
	sll	a3,	a3,	2
	add	a3,	a6,	a3
	beq	a0,	zero,	_BADPTR
L37:
	lw	a6,	0(a0)
	beq	a6,	zero,	_BADPTR
L38:
	blt	a5,	zero,	_BADSUB
L39:
	lw	a7,	-4(a6)
	bge	a5,	a7,	_BADSUB
L40:
	sll	a7,	a5,	2
	add	a6,	a6,	a7
	lw	a6,	0(a6)
	sw	a6,	0(a3)
	beq	a0,	zero,	_BADPTR
L41:
	lw	a3,	0(a0)
	beq	a3,	zero,	_BADPTR
L42:
	blt	a5,	zero,	_BADSUB
L43:
	lw	a6,	-4(a3)
	bge	a5,	a6,	_BADSUB
L44:
	sll	a6,	a5,	2
	add	a3,	a3,	a6
	sw	a4,	0(a3)
	j	L28
L14:
	// return from BBS__Sort
	jr	ra
	.text
	.align	4
	.globl	BBS__Print
BBS__Print:
BBS__Print_framesize=20
	addi	sp,	sp,	-BBS__Print_framesize
	sw	ra,	-20+BBS__Print_framesize(sp)
	sw	s1,	-16+BBS__Print_framesize(sp)
	sw	s2,	-12+BBS__Print_framesize(sp)
	sw	s3,	-8+BBS__Print_framesize(sp)
	sw	s4,	-4+BBS__Print_framesize(sp)
	mv	s4,	s5
	mv	s3,	s6
	mv	s2,	a0
L45:
	mv	s1,	zero
	mv	s1,	zero
L46:
	mv	a1,	s1
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L47:
	lw	a0,	4(a0)
	blt	a1,	a0,	L48
L49:
	mv	a0,	zero
	j	L50
L48:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L51:
	lw	a1,	0(a0)
	mv	a0,	s1
	beq	a1,	zero,	_BADPTR
L52:
	blt	a0,	zero,	_BADSUB
L53:
	lw	a2,	-4(a1)
	bge	a0,	a2,	_BADSUB
L54:
	sll	a0,	a0,	2
	add	a0,	a1,	a0
	lw	a0,	0(a0)
	call	_printint
	// Call sink
	addi	a0,	s1,	1
	mv	s1,	a0
	j	L46
L50:
	mv	s6,	s3
	mv	s5,	s4
	lw	s4,	-4+BBS__Print_framesize(sp)
	lw	s3,	-8+BBS__Print_framesize(sp)
	lw	s2,	-12+BBS__Print_framesize(sp)
	lw	s1,	-16+BBS__Print_framesize(sp)
	lw	ra,	-20+BBS__Print_framesize(sp)
	// return from BBS__Print
	addi	sp,	sp,	BBS__Print_framesize
	jr	ra
	.text
	.align	4
	.globl	BBS__Init
BBS__Init:
BBS__Init_framesize=20
	addi	sp,	sp,	-BBS__Init_framesize
	sw	ra,	-20+BBS__Init_framesize(sp)
	sw	s1,	-16+BBS__Init_framesize(sp)
	sw	s2,	-12+BBS__Init_framesize(sp)
	sw	s3,	-8+BBS__Init_framesize(sp)
	sw	s4,	-4+BBS__Init_framesize(sp)
	mv	s4,	s5
	mv	s3,	s6
	mv	s2,	a0
L55:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L56:
	sw	a1,	4(a0)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L57:
	addi	a0,	a0,	0
	mv	s1,	a0
	mv	a0,	a1
	call	_new
	// Call sink
	sw	a0,	0(s1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L58:
	lw	a0,	0(a0)
	beq	a0,	zero,	_BADPTR
L59:
	blt	zero,	zero,	_BADSUB
L60:
	lw	a1,	-4(a0)
	bge	zero,	a1,	_BADSUB
L61:
	sll	a1,	zero,	2
	add	a1,	a0,	a1
	li	a0,	20
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L62:
	lw	a0,	0(a0)
	li	a1,	1
	beq	a0,	zero,	_BADPTR
L63:
	blt	a1,	zero,	_BADSUB
L64:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L65:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	7
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L66:
	lw	a0,	0(a0)
	li	a1,	2
	beq	a0,	zero,	_BADPTR
L67:
	blt	a1,	zero,	_BADSUB
L68:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L69:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	12
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L70:
	lw	a0,	0(a0)
	li	a1,	3
	beq	a0,	zero,	_BADPTR
L71:
	blt	a1,	zero,	_BADSUB
L72:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L73:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	18
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L74:
	lw	a0,	0(a0)
	li	a1,	4
	beq	a0,	zero,	_BADPTR
L75:
	blt	a1,	zero,	_BADSUB
L76:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L77:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	2
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L78:
	lw	a0,	0(a0)
	li	a1,	5
	beq	a0,	zero,	_BADPTR
L79:
	blt	a1,	zero,	_BADSUB
L80:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L81:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	11
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L82:
	lw	a0,	0(a0)
	li	a1,	6
	beq	a0,	zero,	_BADPTR
L83:
	blt	a1,	zero,	_BADSUB
L84:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L85:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	6
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L86:
	lw	a0,	0(a0)
	li	a1,	7
	beq	a0,	zero,	_BADPTR
L87:
	blt	a1,	zero,	_BADSUB
L88:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L89:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	9
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L90:
	lw	a0,	0(a0)
	li	a1,	8
	beq	a0,	zero,	_BADPTR
L91:
	blt	a1,	zero,	_BADSUB
L92:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L93:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	19
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L94:
	lw	a0,	0(a0)
	li	a1,	9
	beq	a0,	zero,	_BADPTR
L95:
	blt	a1,	zero,	_BADSUB
L96:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L97:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	5
	sw	a0,	0(a1)
	mv	a0,	zero
	j	L98
L98:
	mv	s6,	s3
	mv	s5,	s4
	lw	s4,	-4+BBS__Init_framesize(sp)
	lw	s3,	-8+BBS__Init_framesize(sp)
	lw	s2,	-12+BBS__Init_framesize(sp)
	lw	s1,	-16+BBS__Init_framesize(sp)
	lw	ra,	-20+BBS__Init_framesize(sp)
	// return from BBS__Init
	addi	sp,	sp,	BBS__Init_framesize
	jr	ra
