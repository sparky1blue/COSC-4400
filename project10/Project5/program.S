#include <riscv.h>
	.data
BS__vtable:
	.word BS__Start
	.word BS__Search
	.word BS__Div
	.word BS__Compare
	.word BS__Print
	.word BS__Init

	.text
	.align	4
	.globl	main
main:
main_framesize=4
	addi	sp,	sp,	-main_framesize
	sw	ra,	-4+main_framesize(sp)
L0:
	li	a0,	2
	la	a1,	BS__vtable
	call	_new
	// Call sink
	beq	a0,	zero,	_BADPTR
L1:
	li	a1,	20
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
	.globl	BS__Start
BS__Start:
BS__Start_framesize=16
	addi	sp,	sp,	-BS__Start_framesize
	sw	ra,	-16+BS__Start_framesize(sp)
	sw	s1,	-12+BS__Start_framesize(sp)
	sw	s2,	-8+BS__Start_framesize(sp)
	sw	s3,	-4+BS__Start_framesize(sp)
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
	lw	a2,	20(a2)
	jalr	a2
	// Call sink
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L5:
	lw	a1,	-4(a0)
	lw	a1,	16(a1)
	jalr	a1
	// Call sink
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L6:
	li	a1,	8
	lw	a2,	-4(a0)
	lw	a2,	4(a2)
	jalr	a2
	// Call sink
	bne	a0,	zero,	L7
L8:
	mv	a0,	zero
	call	_printint
	// Call sink
L9:
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L10:
	li	a1,	19
	lw	a2,	-4(a0)
	lw	a2,	4(a2)
	jalr	a2
	// Call sink
	bne	a0,	zero,	L11
L12:
	mv	a0,	zero
	call	_printint
	// Call sink
L13:
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L14:
	li	a1,	20
	lw	a2,	-4(a0)
	lw	a2,	4(a2)
	jalr	a2
	// Call sink
	bne	a0,	zero,	L15
L16:
	mv	a0,	zero
	call	_printint
	// Call sink
L17:
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L18:
	li	a1,	21
	lw	a2,	-4(a0)
	lw	a2,	4(a2)
	jalr	a2
	// Call sink
	bne	a0,	zero,	L19
L20:
	mv	a0,	zero
	call	_printint
	// Call sink
L21:
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L22:
	li	a1,	37
	lw	a2,	-4(a0)
	lw	a2,	4(a2)
	jalr	a2
	// Call sink
	bne	a0,	zero,	L23
L24:
	mv	a0,	zero
	call	_printint
	// Call sink
L25:
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L26:
	li	a1,	38
	lw	a2,	-4(a0)
	lw	a2,	4(a2)
	jalr	a2
	// Call sink
	bne	a0,	zero,	L27
L28:
	mv	a0,	zero
	call	_printint
	// Call sink
L29:
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L30:
	li	a1,	39
	lw	a2,	-4(a0)
	lw	a2,	4(a2)
	jalr	a2
	// Call sink
	bne	a0,	zero,	L31
L32:
	mv	a0,	zero
	call	_printint
	// Call sink
L33:
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L34:
	li	a1,	50
	lw	a2,	-4(a0)
	lw	a2,	4(a2)
	jalr	a2
	// Call sink
	bne	a0,	zero,	L35
L36:
	mv	a0,	zero
	call	_printint
	// Call sink
L37:
	li	a0,	999
	j	L38
L7:
	li	a0,	1
	call	_printint
	// Call sink
	j	L9
L11:
	li	a0,	1
	call	_printint
	// Call sink
	j	L13
L15:
	li	a0,	1
	call	_printint
	// Call sink
	j	L17
L19:
	li	a0,	1
	call	_printint
	// Call sink
	j	L21
L23:
	li	a0,	1
	call	_printint
	// Call sink
	j	L25
L27:
	li	a0,	1
	call	_printint
	// Call sink
	j	L29
L31:
	li	a0,	1
	call	_printint
	// Call sink
	j	L33
L35:
	li	a0,	1
	call	_printint
	// Call sink
	j	L37
L38:
	mv	s5,	s2
	mv	s4,	s3
	lw	s3,	-4+BS__Start_framesize(sp)
	lw	s2,	-8+BS__Start_framesize(sp)
	lw	s1,	-12+BS__Start_framesize(sp)
	lw	ra,	-16+BS__Start_framesize(sp)
	// return from BS__Start
	addi	sp,	sp,	BS__Start_framesize
	jr	ra
	.text
	.align	4
	.globl	BS__Search
BS__Search:
BS__Search_framesize=32
	addi	sp,	sp,	-BS__Search_framesize
	sw	ra,	-32+BS__Search_framesize(sp)
	sw	s1,	-28+BS__Search_framesize(sp)
	sw	s2,	-24+BS__Search_framesize(sp)
	sw	s3,	-20+BS__Search_framesize(sp)
	sw	s4,	-16+BS__Search_framesize(sp)
	sw	s5,	-12+BS__Search_framesize(sp)
	sw	s6,	-8+BS__Search_framesize(sp)
	sw	s7,	-4+BS__Search_framesize(sp)
	mv	s7,	s8
	mv	s6,	s9
	mv	s5,	a0
	mv	s4,	a1
L39:
	mv	a0,	zero
	mv	s3,	zero
	mv	s2,	zero
	mv	a0,	zero
	mv	a1,	zero
	mv	s1,	zero
	mv	s1,	zero
	mv	a0,	zero
	mv	a0,	s5
	beq	a0,	zero,	_BADPTR
L40:
	lw	a0,	0(a0)
	beq	a0,	zero,	_BADPTR
L41:
	lw	a0,	-4(a0)
	mv	s3,	a0
	addi	a0,	s3,	-1
	mv	s3,	a0
	mv	s2,	zero
	li	a0,	1
L42:
	bne	a0,	zero,	L43
L44:
	mv	a0,	s5
	beq	a0,	zero,	_BADPTR
L45:
	mv	a1,	s1
	mv	a2,	s4
	lw	a3,	-4(a0)
	lw	a3,	12(a3)
	jalr	a3
	// Call sink
	bne	a0,	zero,	L46
L47:
	mv	a0,	zero
L48:
	j	L49
L43:
	add	a1,	s2,	s3
	mv	a0,	s5
	beq	a0,	zero,	_BADPTR
L50:
	lw	a2,	-4(a0)
	lw	a2,	8(a2)
	jalr	a2
	// Call sink
	mv	a1,	a0
	mv	a0,	s5
	beq	a0,	zero,	_BADPTR
L51:
	lw	a0,	0(a0)
	beq	a0,	zero,	_BADPTR
L52:
	blt	a1,	zero,	_BADSUB
L53:
	lw	a2,	-4(a0)
	bge	a1,	a2,	_BADSUB
L54:
	sll	a2,	a1,	2
	add	a0,	a0,	a2
	lw	a0,	0(a0)
	mv	s1,	a0
	blt	s4,	s1,	L55
L56:
	addi	a0,	a1,	1
	mv	s2,	a0
L57:
	mv	a0,	s5
	beq	a0,	zero,	_BADPTR
L58:
	mv	a1,	s1
	mv	a2,	s4
	lw	a3,	-4(a0)
	lw	a3,	12(a3)
	jalr	a3
	// Call sink
	bne	a0,	zero,	L59
L60:
	li	a0,	1
L61:
	blt	s3,	s2,	L62
L63:
L64:
	j	L42
L55:
	addi	a0,	a1,	-1
	mv	s3,	a0
	j	L57
L59:
	mv	a0,	zero
	j	L61
L62:
	mv	a0,	zero
	j	L64
L46:
	li	a0,	1
	j	L48
L49:
	mv	s9,	s6
	mv	s8,	s7
	lw	s7,	-4+BS__Search_framesize(sp)
	lw	s6,	-8+BS__Search_framesize(sp)
	lw	s5,	-12+BS__Search_framesize(sp)
	lw	s4,	-16+BS__Search_framesize(sp)
	lw	s3,	-20+BS__Search_framesize(sp)
	lw	s2,	-24+BS__Search_framesize(sp)
	lw	s1,	-28+BS__Search_framesize(sp)
	lw	ra,	-32+BS__Search_framesize(sp)
	// return from BS__Search
	addi	sp,	sp,	BS__Search_framesize
	jr	ra
	.text
	.align	4
	.globl	BS__Div
BS__Div:
BS__Div_framesize=0
L65:
	mv	a0,	zero
	mv	a2,	zero
	mv	a3,	zero
	mv	a0,	zero
	mv	a2,	zero
	addi	a3,	a1,	-1
L66:
	blt	a2,	a3,	L67
L68:
	j	L69
L67:
	addi	a0,	a0,	1
	addi	a2,	a2,	2
	j	L66
L69:
	// return from BS__Div
	jr	ra
	.text
	.align	4
	.globl	BS__Compare
BS__Compare:
BS__Compare_framesize=0
L70:
	mv	a0,	zero
	mv	a0,	zero
	mv	a0,	zero
	addi	a0,	a2,	1
	blt	a1,	a2,	L71
L72:
	blt	a1,	a0,	L73
L74:
	mv	a0,	zero
L75:
L76:
	j	L77
L71:
	mv	a0,	zero
	j	L76
L73:
	li	a0,	1
	j	L75
L77:
	// return from BS__Compare
	jr	ra
	.text
	.align	4
	.globl	BS__Print
BS__Print:
BS__Print_framesize=20
	addi	sp,	sp,	-BS__Print_framesize
	sw	ra,	-20+BS__Print_framesize(sp)
	sw	s1,	-16+BS__Print_framesize(sp)
	sw	s2,	-12+BS__Print_framesize(sp)
	sw	s3,	-8+BS__Print_framesize(sp)
	sw	s4,	-4+BS__Print_framesize(sp)
	mv	s4,	s5
	mv	s3,	s6
	mv	s2,	a0
L78:
	mv	s1,	zero
	li	a0,	1
	mv	s1,	a0
L79:
	mv	a1,	s1
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L80:
	lw	a0,	4(a0)
	blt	a1,	a0,	L81
L82:
	li	a0,	99999
	call	_printint
	// Call sink
	mv	a0,	zero
	j	L83
L81:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L84:
	lw	a1,	0(a0)
	mv	a0,	s1
	beq	a1,	zero,	_BADPTR
L85:
	blt	a0,	zero,	_BADSUB
L86:
	lw	a2,	-4(a1)
	bge	a0,	a2,	_BADSUB
L87:
	sll	a0,	a0,	2
	add	a0,	a1,	a0
	lw	a0,	0(a0)
	call	_printint
	// Call sink
	addi	a0,	s1,	1
	mv	s1,	a0
	j	L79
L83:
	mv	s6,	s3
	mv	s5,	s4
	lw	s4,	-4+BS__Print_framesize(sp)
	lw	s3,	-8+BS__Print_framesize(sp)
	lw	s2,	-12+BS__Print_framesize(sp)
	lw	s1,	-16+BS__Print_framesize(sp)
	lw	ra,	-20+BS__Print_framesize(sp)
	// return from BS__Print
	addi	sp,	sp,	BS__Print_framesize
	jr	ra
	.text
	.align	4
	.globl	BS__Init
BS__Init:
BS__Init_framesize=20
	addi	sp,	sp,	-BS__Init_framesize
	sw	ra,	-20+BS__Init_framesize(sp)
	sw	s1,	-16+BS__Init_framesize(sp)
	sw	s2,	-12+BS__Init_framesize(sp)
	sw	s3,	-8+BS__Init_framesize(sp)
	sw	s4,	-4+BS__Init_framesize(sp)
	mv	s4,	s5
	mv	s3,	s6
	mv	s2,	a0
L88:
	mv	a2,	zero
	mv	a3,	zero
	mv	a4,	zero
	mv	a5,	zero
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L89:
	sw	a1,	4(a0)
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L90:
	addi	a0,	a0,	0
	mv	s1,	a0
	mv	a0,	a1
	call	_new
	// Call sink
	sw	a0,	0(s1)
	li	a2,	1
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L91:
	lw	a0,	4(a0)
	addi	a3,	a0,	1
L92:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L93:
	lw	a0,	4(a0)
	blt	a2,	a0,	L94
L95:
	mv	a0,	zero
	j	L96
L94:
	sll	a5,	a2,	1
	addi	a4,	a3,	-3
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L97:
	lw	a0,	0(a0)
	beq	a0,	zero,	_BADPTR
L98:
	blt	a2,	zero,	_BADSUB
L99:
	lw	a1,	-4(a0)
	bge	a2,	a1,	_BADSUB
L100:
	sll	a1,	a2,	2
	add	a1,	a0,	a1
	add	a0,	a5,	a4
	sw	a0,	0(a1)
	addi	a2,	a2,	1
	addi	a3,	a3,	-1
	j	L92
L96:
	mv	s6,	s3
	mv	s5,	s4
	lw	s4,	-4+BS__Init_framesize(sp)
	lw	s3,	-8+BS__Init_framesize(sp)
	lw	s2,	-12+BS__Init_framesize(sp)
	lw	s1,	-16+BS__Init_framesize(sp)
	lw	ra,	-20+BS__Init_framesize(sp)
	// return from BS__Init
	addi	sp,	sp,	BS__Init_framesize
	jr	ra
