#include <riscv.h>
	.data
QS__vtable:
	.word QS__Start
	.word QS__Sort
	.word QS__Print
	.word QS__Init

	.text
	.align	4
	.globl	main
main:
main_framesize=4
	addi	sp,	sp,	-main_framesize
	sw	ra,	-4+main_framesize(sp)
L0:
	li	a0,	2
	la	a1,	QS__vtable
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
	.globl	QS__Start
QS__Start:
QS__Start_framesize=16
	addi	sp,	sp,	-QS__Start_framesize
	sw	ra,	-16+QS__Start_framesize(sp)
	sw	s1,	-12+QS__Start_framesize(sp)
	sw	s2,	-8+QS__Start_framesize(sp)
	sw	s3,	-4+QS__Start_framesize(sp)
	mv	s3,	s4
	mv	s2,	s5
	mv	s1,	a0
L3:
	mv	a2,	zero
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L4:
	lw	a2,	-4(a0)
	lw	a2,	12(a2)
	jalr	a2
	// Call sink
	mv	a2,	a0
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L5:
	lw	a1,	-4(a0)
	lw	a1,	8(a1)
	jalr	a1
	// Call sink
	mv	a2,	a0
	li	a0,	9999
	call	_printint
	// Call sink
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L6:
	lw	a0,	4(a0)
	addi	a2,	a0,	-1
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L7:
	mv	a1,	zero
	lw	a3,	-4(a0)
	lw	a3,	4(a3)
	jalr	a3
	// Call sink
	mv	a2,	a0
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L8:
	lw	a1,	-4(a0)
	lw	a1,	8(a1)
	jalr	a1
	// Call sink
	mv	a2,	a0
	mv	a0,	zero
	j	L9
L9:
	mv	s5,	s2
	mv	s4,	s3
	lw	s3,	-4+QS__Start_framesize(sp)
	lw	s2,	-8+QS__Start_framesize(sp)
	lw	s1,	-12+QS__Start_framesize(sp)
	lw	ra,	-16+QS__Start_framesize(sp)
	// return from QS__Start
	addi	sp,	sp,	QS__Start_framesize
	jr	ra
	.text
	.align	4
	.globl	QS__Sort
QS__Sort:
QS__Sort_framesize=24
	addi	sp,	sp,	-QS__Sort_framesize
	sw	ra,	-24+QS__Sort_framesize(sp)
	sw	s1,	-20+QS__Sort_framesize(sp)
	sw	s2,	-16+QS__Sort_framesize(sp)
	sw	s3,	-12+QS__Sort_framesize(sp)
	sw	s4,	-8+QS__Sort_framesize(sp)
	sw	s5,	-4+QS__Sort_framesize(sp)
	mv	s5,	s6
	mv	s4,	s7
	mv	s3,	a0
	mv	s2,	a2
L10:
	mv	a4,	zero
	mv	s1,	zero
	mv	a3,	zero
	mv	a0,	zero
	mv	a2,	zero
	mv	a0,	zero
	mv	a0,	zero
	mv	a0,	zero
	mv	a2,	zero
	blt	a1,	s2,	L11
L12:
	mv	a0,	zero
L13:
	mv	a0,	zero
	j	L14
L11:
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L15:
	lw	a3,	0(a0)
	mv	a0,	s2
	beq	a3,	zero,	_BADPTR
L16:
	blt	a0,	zero,	_BADSUB
L17:
	lw	a4,	-4(a3)
	bge	a0,	a4,	_BADSUB
L18:
	sll	a0,	a0,	2
	add	a0,	a3,	a0
	lw	a4,	0(a0)
	addi	a0,	a1,	-1
	mv	s1,	a0
	mv	a3,	s2
	li	a0,	1
L19:
	bne	a0,	zero,	L20
L21:
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L22:
	lw	a0,	0(a0)
	beq	a0,	zero,	_BADPTR
L23:
	blt	a3,	zero,	_BADSUB
L24:
	lw	a4,	-4(a0)
	bge	a3,	a4,	_BADSUB
L25:
	sll	a3,	a3,	2
	add	a3,	a0,	a3
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L26:
	lw	a4,	0(a0)
	mv	a0,	s1
	beq	a4,	zero,	_BADPTR
L27:
	blt	a0,	zero,	_BADSUB
L28:
	lw	a5,	-4(a4)
	bge	a0,	a5,	_BADSUB
L29:
	sll	a0,	a0,	2
	add	a0,	a4,	a0
	lw	a0,	0(a0)
	sw	a0,	0(a3)
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L30:
	lw	a3,	0(a0)
	mv	a0,	s1
	beq	a3,	zero,	_BADPTR
L31:
	blt	a0,	zero,	_BADSUB
L32:
	lw	a4,	-4(a3)
	bge	a0,	a4,	_BADSUB
L33:
	sll	a0,	a0,	2
	add	a3,	a3,	a0
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L34:
	lw	a4,	0(a0)
	mv	a0,	s2
	beq	a4,	zero,	_BADPTR
L35:
	blt	a0,	zero,	_BADSUB
L36:
	lw	a5,	-4(a4)
	bge	a0,	a5,	_BADSUB
L37:
	sll	a0,	a0,	2
	add	a0,	a4,	a0
	lw	a0,	0(a0)
	sw	a0,	0(a3)
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L38:
	lw	a3,	0(a0)
	mv	a0,	s2
	beq	a3,	zero,	_BADPTR
L39:
	blt	a0,	zero,	_BADSUB
L40:
	lw	a4,	-4(a3)
	bge	a0,	a4,	_BADSUB
L41:
	sll	a0,	a0,	2
	add	a0,	a3,	a0
	sw	a2,	0(a0)
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L42:
	addi	a2,	s1,	-1
	lw	a3,	-4(a0)
	lw	a3,	4(a3)
	jalr	a3
	// Call sink
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L43:
	addi	a1,	s1,	1
	mv	a2,	s2
	lw	a3,	-4(a0)
	lw	a3,	4(a3)
	jalr	a3
	// Call sink
	j	L13
L20:
	li	a0,	1
L44:
	bne	a0,	zero,	L45
L46:
	li	a0,	1
L47:
	bne	a0,	zero,	L48
L49:
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L50:
	lw	a2,	0(a0)
	mv	a0,	s1
	beq	a2,	zero,	_BADPTR
L51:
	blt	a0,	zero,	_BADSUB
L52:
	lw	a5,	-4(a2)
	bge	a0,	a5,	_BADSUB
L53:
	sll	a0,	a0,	2
	add	a0,	a2,	a0
	lw	a2,	0(a0)
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L54:
	lw	a5,	0(a0)
	mv	a0,	s1
	beq	a5,	zero,	_BADPTR
L55:
	blt	a0,	zero,	_BADSUB
L56:
	lw	a6,	-4(a5)
	bge	a0,	a6,	_BADSUB
L57:
	sll	a0,	a0,	2
	add	a5,	a5,	a0
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L58:
	lw	a0,	0(a0)
	beq	a0,	zero,	_BADPTR
L59:
	blt	a3,	zero,	_BADSUB
L60:
	lw	a6,	-4(a0)
	bge	a3,	a6,	_BADSUB
L61:
	sll	a6,	a3,	2
	add	a0,	a0,	a6
	lw	a0,	0(a0)
	sw	a0,	0(a5)
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L62:
	lw	a0,	0(a0)
	beq	a0,	zero,	_BADPTR
L63:
	blt	a3,	zero,	_BADSUB
L64:
	lw	a5,	-4(a0)
	bge	a3,	a5,	_BADSUB
L65:
	sll	a5,	a3,	2
	add	a0,	a0,	a5
	sw	a2,	0(a0)
	addi	a0,	s1,	1
	blt	a3,	a0,	L66
L67:
	li	a0,	1
L68:
	j	L19
L45:
	addi	a0,	s1,	1
	mv	s1,	a0
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L69:
	lw	a2,	0(a0)
	mv	a0,	s1
	beq	a2,	zero,	_BADPTR
L70:
	blt	a0,	zero,	_BADSUB
L71:
	lw	a5,	-4(a2)
	bge	a0,	a5,	_BADSUB
L72:
	sll	a0,	a0,	2
	add	a0,	a2,	a0
	lw	a0,	0(a0)
	blt	a0,	a4,	L73
L74:
	mv	a0,	zero
L75:
	j	L44
L73:
	li	a0,	1
	j	L75
L48:
	addi	a3,	a3,	-1
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L76:
	lw	a0,	0(a0)
	beq	a0,	zero,	_BADPTR
L77:
	blt	a3,	zero,	_BADSUB
L78:
	lw	a2,	-4(a0)
	bge	a3,	a2,	_BADSUB
L79:
	sll	a2,	a3,	2
	add	a0,	a0,	a2
	lw	a0,	0(a0)
	blt	a4,	a0,	L80
L81:
	mv	a0,	zero
L82:
	j	L47
L80:
	li	a0,	1
	j	L82
L66:
	mv	a0,	zero
	j	L68
L14:
	mv	s7,	s4
	mv	s6,	s5
	lw	s5,	-4+QS__Sort_framesize(sp)
	lw	s4,	-8+QS__Sort_framesize(sp)
	lw	s3,	-12+QS__Sort_framesize(sp)
	lw	s2,	-16+QS__Sort_framesize(sp)
	lw	s1,	-20+QS__Sort_framesize(sp)
	lw	ra,	-24+QS__Sort_framesize(sp)
	// return from QS__Sort
	addi	sp,	sp,	QS__Sort_framesize
	jr	ra
	.text
	.align	4
	.globl	QS__Print
QS__Print:
QS__Print_framesize=20
	addi	sp,	sp,	-QS__Print_framesize
	sw	ra,	-20+QS__Print_framesize(sp)
	sw	s1,	-16+QS__Print_framesize(sp)
	sw	s2,	-12+QS__Print_framesize(sp)
	sw	s3,	-8+QS__Print_framesize(sp)
	sw	s4,	-4+QS__Print_framesize(sp)
	mv	s4,	s5
	mv	s3,	s6
	mv	s2,	a0
L83:
	mv	s1,	zero
	mv	s1,	zero
L84:
	mv	a1,	s1
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L85:
	lw	a0,	4(a0)
	blt	a1,	a0,	L86
L87:
	mv	a0,	zero
	j	L88
L86:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L89:
	lw	a1,	0(a0)
	mv	a0,	s1
	beq	a1,	zero,	_BADPTR
L90:
	blt	a0,	zero,	_BADSUB
L91:
	lw	a2,	-4(a1)
	bge	a0,	a2,	_BADSUB
L92:
	sll	a0,	a0,	2
	add	a0,	a1,	a0
	lw	a0,	0(a0)
	call	_printint
	// Call sink
	addi	a0,	s1,	1
	mv	s1,	a0
	j	L84
L88:
	mv	s6,	s3
	mv	s5,	s4
	lw	s4,	-4+QS__Print_framesize(sp)
	lw	s3,	-8+QS__Print_framesize(sp)
	lw	s2,	-12+QS__Print_framesize(sp)
	lw	s1,	-16+QS__Print_framesize(sp)
	lw	ra,	-20+QS__Print_framesize(sp)
	// return from QS__Print
	addi	sp,	sp,	QS__Print_framesize
	jr	ra
	.text
	.align	4
	.globl	QS__Init
QS__Init:
QS__Init_framesize=20
	addi	sp,	sp,	-QS__Init_framesize
	sw	ra,	-20+QS__Init_framesize(sp)
	sw	s1,	-16+QS__Init_framesize(sp)
	sw	s2,	-12+QS__Init_framesize(sp)
	sw	s3,	-8+QS__Init_framesize(sp)
	sw	s4,	-4+QS__Init_framesize(sp)
	mv	s4,	s5
	mv	s3,	s6
	mv	s2,	a0
L93:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L94:
	sw	a1,	4(a0)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L95:
	addi	a0,	a0,	0
	mv	s1,	a0
	mv	a0,	a1
	call	_new
	// Call sink
	sw	a0,	0(s1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L96:
	lw	a0,	0(a0)
	beq	a0,	zero,	_BADPTR
L97:
	blt	zero,	zero,	_BADSUB
L98:
	lw	a1,	-4(a0)
	bge	zero,	a1,	_BADSUB
L99:
	sll	a1,	zero,	2
	add	a1,	a0,	a1
	li	a0,	20
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L100:
	lw	a0,	0(a0)
	li	a1,	1
	beq	a0,	zero,	_BADPTR
L101:
	blt	a1,	zero,	_BADSUB
L102:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L103:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	7
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L104:
	lw	a0,	0(a0)
	li	a1,	2
	beq	a0,	zero,	_BADPTR
L105:
	blt	a1,	zero,	_BADSUB
L106:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L107:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	12
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L108:
	lw	a0,	0(a0)
	li	a1,	3
	beq	a0,	zero,	_BADPTR
L109:
	blt	a1,	zero,	_BADSUB
L110:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L111:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	18
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L112:
	lw	a0,	0(a0)
	li	a1,	4
	beq	a0,	zero,	_BADPTR
L113:
	blt	a1,	zero,	_BADSUB
L114:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L115:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	2
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L116:
	lw	a0,	0(a0)
	li	a1,	5
	beq	a0,	zero,	_BADPTR
L117:
	blt	a1,	zero,	_BADSUB
L118:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L119:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	11
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L120:
	lw	a0,	0(a0)
	li	a1,	6
	beq	a0,	zero,	_BADPTR
L121:
	blt	a1,	zero,	_BADSUB
L122:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L123:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	6
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L124:
	lw	a0,	0(a0)
	li	a1,	7
	beq	a0,	zero,	_BADPTR
L125:
	blt	a1,	zero,	_BADSUB
L126:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L127:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	9
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L128:
	lw	a0,	0(a0)
	li	a1,	8
	beq	a0,	zero,	_BADPTR
L129:
	blt	a1,	zero,	_BADSUB
L130:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L131:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	19
	sw	a0,	0(a1)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L132:
	lw	a0,	0(a0)
	li	a1,	9
	beq	a0,	zero,	_BADPTR
L133:
	blt	a1,	zero,	_BADSUB
L134:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L135:
	sll	a1,	a1,	2
	add	a1,	a0,	a1
	li	a0,	5
	sw	a0,	0(a1)
	mv	a0,	zero
	j	L136
L136:
	mv	s6,	s3
	mv	s5,	s4
	lw	s4,	-4+QS__Init_framesize(sp)
	lw	s3,	-8+QS__Init_framesize(sp)
	lw	s2,	-12+QS__Init_framesize(sp)
	lw	s1,	-16+QS__Init_framesize(sp)
	lw	ra,	-20+QS__Init_framesize(sp)
	// return from QS__Init
	addi	sp,	sp,	QS__Init_framesize
	jr	ra
