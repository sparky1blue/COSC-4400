#include <riscv.h>
	.data
Element__vtable:
	.word Element__Init
	.word Element__GetAge
	.word Element__GetSalary
	.word Element__GetMarried
	.word Element__Equal
	.word Element__Compare

	.data
List__vtable:
	.word List__Init
	.word List__InitNew
	.word List__Insert
	.word List__SetNext
	.word List__Delete
	.word List__Search
	.word List__GetEnd
	.word List__GetElem
	.word List__GetNext
	.word List__Print

	.data
LL__vtable:
	.word LL__Start

	.text
	.align	4
	.globl	main
main:
main_framesize=4
	addi	sp,	sp,	-main_framesize
	sw	ra,	-4+main_framesize(sp)
L0:
	mv	a0,	zero
	la	a1,	LL__vtable
	call	_new
	// Call sink
	beq	a0,	zero,	_BADPTR
L1:
	lw	a1,	-4(a0)
	lw	a1,	0(a1)
	jalr	a1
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
	.globl	Element__Init
Element__Init:
Element__Init_framesize=0
L3:
	beq	a0,	zero,	_BADPTR
L4:
	sw	a1,	0(a0)
	beq	a0,	zero,	_BADPTR
L5:
	sw	a2,	4(a0)
	beq	a0,	zero,	_BADPTR
L6:
	sw	a3,	8(a0)
	li	a0,	1
	j	L7
L7:
	// return from Element__Init
	jr	ra
	.text
	.align	4
	.globl	Element__GetAge
Element__GetAge:
Element__GetAge_framesize=0
L8:
	beq	a0,	zero,	_BADPTR
L9:
	lw	a0,	0(a0)
	j	L10
L10:
	// return from Element__GetAge
	jr	ra
	.text
	.align	4
	.globl	Element__GetSalary
Element__GetSalary:
Element__GetSalary_framesize=0
L11:
	beq	a0,	zero,	_BADPTR
L12:
	lw	a0,	4(a0)
	j	L13
L13:
	// return from Element__GetSalary
	jr	ra
	.text
	.align	4
	.globl	Element__GetMarried
Element__GetMarried:
Element__GetMarried_framesize=0
L14:
	beq	a0,	zero,	_BADPTR
L15:
	lw	a0,	8(a0)
	j	L16
L16:
	// return from Element__GetMarried
	jr	ra
	.text
	.align	4
	.globl	Element__Equal
Element__Equal:
Element__Equal_framesize=24
	addi	sp,	sp,	-Element__Equal_framesize
	sw	ra,	-24+Element__Equal_framesize(sp)
	sw	s1,	-20+Element__Equal_framesize(sp)
	sw	s2,	-16+Element__Equal_framesize(sp)
	sw	s3,	-12+Element__Equal_framesize(sp)
	sw	s4,	-8+Element__Equal_framesize(sp)
	sw	s5,	-4+Element__Equal_framesize(sp)
	mv	s5,	s6
	mv	s4,	s7
	mv	s3,	a0
	mv	s2,	a1
L17:
	mv	s1,	zero
	mv	a1,	zero
	mv	a1,	zero
	li	a0,	1
	mv	s1,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L18:
	lw	a1,	-4(a0)
	lw	a1,	4(a1)
	jalr	a1
	// Call sink
	mv	a1,	a0
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L19:
	lw	a2,	-4(a0)
	lw	a3,	20(a2)
	mv	a2,	s3
	beq	a2,	zero,	_BADPTR
L20:
	lw	a2,	0(a2)
	jalr	a3
	// Call sink
	bne	a0,	zero,	L21
L22:
	mv	s1,	zero
L23:
	mv	a0,	s1
	j	L24
L21:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L25:
	lw	a1,	-4(a0)
	lw	a1,	8(a1)
	jalr	a1
	// Call sink
	mv	a1,	a0
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L26:
	lw	a2,	-4(a0)
	lw	a3,	20(a2)
	mv	a2,	s3
	beq	a2,	zero,	_BADPTR
L27:
	lw	a2,	4(a2)
	jalr	a3
	// Call sink
	bne	a0,	zero,	L28
L29:
	mv	s1,	zero
L30:
	j	L23
L28:
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L31:
	lw	a0,	8(a0)
	bne	a0,	zero,	L32
L33:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L34:
	lw	a1,	-4(a0)
	lw	a1,	12(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L35
L36:
L37:
L38:
	j	L30
L32:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L39:
	lw	a1,	-4(a0)
	lw	a1,	12(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L40
L41:
	mv	s1,	zero
L42:
	j	L38
L40:
	j	L42
L35:
	mv	s1,	zero
	j	L37
L24:
	mv	s7,	s4
	mv	s6,	s5
	lw	s5,	-4+Element__Equal_framesize(sp)
	lw	s4,	-8+Element__Equal_framesize(sp)
	lw	s3,	-12+Element__Equal_framesize(sp)
	lw	s2,	-16+Element__Equal_framesize(sp)
	lw	s1,	-20+Element__Equal_framesize(sp)
	lw	ra,	-24+Element__Equal_framesize(sp)
	// return from Element__Equal
	addi	sp,	sp,	Element__Equal_framesize
	jr	ra
	.text
	.align	4
	.globl	Element__Compare
Element__Compare:
Element__Compare_framesize=0
L43:
	mv	a0,	zero
	mv	a0,	zero
	mv	a0,	zero
	addi	a0,	a2,	1
	blt	a1,	a2,	L44
L45:
	blt	a1,	a0,	L46
L47:
	mv	a0,	zero
L48:
L49:
	j	L50
L44:
	mv	a0,	zero
	j	L49
L46:
	li	a0,	1
	j	L48
L50:
	// return from Element__Compare
	jr	ra
	.text
	.align	4
	.globl	List__Init
List__Init:
List__Init_framesize=0
L51:
	beq	a0,	zero,	_BADPTR
L52:
	li	a1,	1
	sw	a1,	8(a0)
	li	a0,	1
	j	L53
L53:
	// return from List__Init
	jr	ra
	.text
	.align	4
	.globl	List__InitNew
List__InitNew:
List__InitNew_framesize=0
L54:
	beq	a0,	zero,	_BADPTR
L55:
	sw	a3,	8(a0)
	beq	a0,	zero,	_BADPTR
L56:
	sw	a1,	0(a0)
	beq	a0,	zero,	_BADPTR
L57:
	sw	a2,	4(a0)
	li	a0,	1
	j	L58
L58:
	// return from List__InitNew
	jr	ra
	.text
	.align	4
	.globl	List__Insert
List__Insert:
List__Insert_framesize=24
	addi	sp,	sp,	-List__Insert_framesize
	sw	ra,	-24+List__Insert_framesize(sp)
	sw	s1,	-20+List__Insert_framesize(sp)
	sw	s2,	-16+List__Insert_framesize(sp)
	sw	s3,	-12+List__Insert_framesize(sp)
	sw	s4,	-8+List__Insert_framesize(sp)
	sw	s5,	-4+List__Insert_framesize(sp)
	mv	s5,	s6
	mv	s4,	s7
	mv	a2,	a0
	mv	s3,	a1
L59:
	mv	a0,	zero
	mv	s2,	zero
	mv	s1,	zero
	mv	s2,	a2
	li	a0,	3
	la	a1,	List__vtable
	call	_new
	// Call sink
	mv	s1,	a0
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L60:
	mv	a1,	s3
	mv	a2,	s2
	mv	a3,	zero
	lw	a4,	-4(a0)
	lw	a4,	4(a4)
	jalr	a4
	// Call sink
	mv	a0,	s1
	j	L61
L61:
	mv	s7,	s4
	mv	s6,	s5
	lw	s5,	-4+List__Insert_framesize(sp)
	lw	s4,	-8+List__Insert_framesize(sp)
	lw	s3,	-12+List__Insert_framesize(sp)
	lw	s2,	-16+List__Insert_framesize(sp)
	lw	s1,	-20+List__Insert_framesize(sp)
	lw	ra,	-24+List__Insert_framesize(sp)
	// return from List__Insert
	addi	sp,	sp,	List__Insert_framesize
	jr	ra
	.text
	.align	4
	.globl	List__SetNext
List__SetNext:
List__SetNext_framesize=0
L62:
	beq	a0,	zero,	_BADPTR
L63:
	sw	a1,	4(a0)
	li	a0,	1
	j	L64
L64:
	// return from List__SetNext
	jr	ra
	.text
	.align	4
	.globl	List__Delete
List__Delete:
List__Delete_framesize=44
	addi	sp,	sp,	-List__Delete_framesize
	sw	ra,	-44+List__Delete_framesize(sp)
	sw	s1,	-40+List__Delete_framesize(sp)
	sw	s2,	-36+List__Delete_framesize(sp)
	sw	s3,	-32+List__Delete_framesize(sp)
	sw	s4,	-28+List__Delete_framesize(sp)
	sw	s5,	-24+List__Delete_framesize(sp)
	sw	s6,	-20+List__Delete_framesize(sp)
	sw	s7,	-16+List__Delete_framesize(sp)
	sw	s8,	-12+List__Delete_framesize(sp)
	sw	s9,	-8+List__Delete_framesize(sp)
	sw	s10,	-4+List__Delete_framesize(sp)
	mv	a2,	a0
	mv	s10,	a1
L65:
	mv	s9,	zero
	mv	s8,	zero
	mv	a0,	zero
	mv	s6,	zero
	mv	s5,	zero
	mv	s4,	zero
	mv	s3,	zero
	mv	s7,	zero
	mv	s9,	a2
	mv	s8,	zero
	addi	a0,	zero,	-1
	mv	s7,	a0
	mv	s6,	a2
	mv	s5,	a2
	beq	a2,	zero,	_BADPTR
L66:
	lw	a0,	8(a2)
	mv	s4,	a0
	beq	a2,	zero,	_BADPTR
L67:
	lw	a0,	0(a2)
	mv	s3,	a0
L68:
	bne	s4,	zero,	L69
L70:
	bne	s8,	zero,	L69
L71:
	mv	a0,	s10
	beq	a0,	zero,	_BADPTR
L72:
	mv	a1,	s3
	lw	a2,	-4(a0)
	lw	a2,	16(a2)
	jalr	a2
	// Call sink
	bne	a0,	zero,	L73
L74:
L75:
	bne	s8,	zero,	L76
L77:
	mv	s5,	s6
	mv	a0,	s6
	beq	a0,	zero,	_BADPTR
L78:
	lw	a1,	-4(a0)
	lw	a1,	32(a1)
	jalr	a1
	// Call sink
	mv	s6,	a0
	mv	a0,	s6
	beq	a0,	zero,	_BADPTR
L79:
	lw	a1,	-4(a0)
	lw	a1,	24(a1)
	jalr	a1
	// Call sink
	mv	s4,	a0
	mv	a0,	s6
	beq	a0,	zero,	_BADPTR
L80:
	lw	a1,	-4(a0)
	lw	a1,	28(a1)
	jalr	a1
	// Call sink
	mv	s3,	a0
	li	a0,	1
	mv	s7,	a0
L81:
	j	L68
L73:
	li	a0,	1
	mv	s8,	a0
	blt	s7,	zero,	L82
L83:
	addi	a0,	zero,	-555
	call	_printint
	// Call sink
	mv	a1,	s5
	beq	a1,	zero,	_BADPTR
L84:
	lw	a0,	-4(a1)
	lw	a0,	12(a0)
	mv	s2,	a0
	mv	s1,	a1
	mv	a0,	s6
	beq	a0,	zero,	_BADPTR
L85:
	lw	a1,	-4(a0)
	lw	a1,	32(a1)
	jalr	a1
	// Call sink
	mv	a1,	a0
	mv	a0,	s1
	jalr	s2
	// Call sink
	addi	a0,	zero,	-555
	call	_printint
	// Call sink
L86:
	j	L75
L82:
	mv	a0,	s6
	beq	a0,	zero,	_BADPTR
L87:
	lw	a1,	-4(a0)
	lw	a1,	32(a1)
	jalr	a1
	// Call sink
	mv	s9,	a0
	j	L86
L76:
	j	L81
L69:
	mv	a0,	s9
	j	L88
L88:
	lw	s10,	-4+List__Delete_framesize(sp)
	lw	s9,	-8+List__Delete_framesize(sp)
	lw	s8,	-12+List__Delete_framesize(sp)
	lw	s7,	-16+List__Delete_framesize(sp)
	lw	s6,	-20+List__Delete_framesize(sp)
	lw	s5,	-24+List__Delete_framesize(sp)
	lw	s4,	-28+List__Delete_framesize(sp)
	lw	s3,	-32+List__Delete_framesize(sp)
	lw	s2,	-36+List__Delete_framesize(sp)
	lw	s1,	-40+List__Delete_framesize(sp)
	lw	ra,	-44+List__Delete_framesize(sp)
	// return from List__Delete
	addi	sp,	sp,	List__Delete_framesize
	jr	ra
	.text
	.align	4
	.globl	List__Search
List__Search:
List__Search_framesize=28
	addi	sp,	sp,	-List__Search_framesize
	sw	ra,	-28+List__Search_framesize(sp)
	sw	s1,	-24+List__Search_framesize(sp)
	sw	s2,	-20+List__Search_framesize(sp)
	sw	s3,	-16+List__Search_framesize(sp)
	sw	s4,	-12+List__Search_framesize(sp)
	sw	s5,	-8+List__Search_framesize(sp)
	sw	s6,	-4+List__Search_framesize(sp)
	mv	s6,	s7
	mv	s5,	s8
	mv	s4,	a1
L89:
	mv	s3,	zero
	mv	s2,	zero
	mv	a1,	zero
	mv	s1,	zero
	mv	s3,	zero
	mv	s2,	a0
	beq	a0,	zero,	_BADPTR
L90:
	lw	a1,	8(a0)
	mv	s1,	a1
	beq	a0,	zero,	_BADPTR
L91:
	lw	a1,	0(a0)
L92:
	bne	s1,	zero,	L93
L94:
	mv	a0,	s4
	beq	a0,	zero,	_BADPTR
L95:
	lw	a2,	-4(a0)
	lw	a2,	16(a2)
	jalr	a2
	// Call sink
	bne	a0,	zero,	L96
L97:
L98:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L99:
	lw	a1,	-4(a0)
	lw	a1,	32(a1)
	jalr	a1
	// Call sink
	mv	s2,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L100:
	lw	a1,	-4(a0)
	lw	a1,	24(a1)
	jalr	a1
	// Call sink
	mv	s1,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L101:
	lw	a1,	-4(a0)
	lw	a1,	28(a1)
	jalr	a1
	// Call sink
	mv	a1,	a0
	j	L92
L96:
	li	a0,	1
	mv	s3,	a0
	j	L98
L93:
	mv	a0,	s3
	j	L102
L102:
	mv	s8,	s5
	mv	s7,	s6
	lw	s6,	-4+List__Search_framesize(sp)
	lw	s5,	-8+List__Search_framesize(sp)
	lw	s4,	-12+List__Search_framesize(sp)
	lw	s3,	-16+List__Search_framesize(sp)
	lw	s2,	-20+List__Search_framesize(sp)
	lw	s1,	-24+List__Search_framesize(sp)
	lw	ra,	-28+List__Search_framesize(sp)
	// return from List__Search
	addi	sp,	sp,	List__Search_framesize
	jr	ra
	.text
	.align	4
	.globl	List__GetEnd
List__GetEnd:
List__GetEnd_framesize=0
L103:
	beq	a0,	zero,	_BADPTR
L104:
	lw	a0,	8(a0)
	j	L105
L105:
	// return from List__GetEnd
	jr	ra
	.text
	.align	4
	.globl	List__GetElem
List__GetElem:
List__GetElem_framesize=0
L106:
	beq	a0,	zero,	_BADPTR
L107:
	lw	a0,	0(a0)
	j	L108
L108:
	// return from List__GetElem
	jr	ra
	.text
	.align	4
	.globl	List__GetNext
List__GetNext:
List__GetNext_framesize=0
L109:
	beq	a0,	zero,	_BADPTR
L110:
	lw	a0,	4(a0)
	j	L111
L111:
	// return from List__GetNext
	jr	ra
	.text
	.align	4
	.globl	List__Print
List__Print:
List__Print_framesize=20
	addi	sp,	sp,	-List__Print_framesize
	sw	ra,	-20+List__Print_framesize(sp)
	sw	s1,	-16+List__Print_framesize(sp)
	sw	s2,	-12+List__Print_framesize(sp)
	sw	s3,	-8+List__Print_framesize(sp)
	sw	s4,	-4+List__Print_framesize(sp)
	mv	s4,	s5
	mv	s3,	s6
	mv	a1,	a0
L112:
	mv	s2,	zero
	mv	s1,	zero
	mv	a0,	zero
	mv	s2,	a1
	beq	a1,	zero,	_BADPTR
L113:
	lw	a0,	8(a1)
	mv	s1,	a0
	beq	a1,	zero,	_BADPTR
L114:
	lw	a0,	0(a1)
L115:
	bne	s1,	zero,	L116
L117:
	beq	a0,	zero,	_BADPTR
L118:
	lw	a1,	-4(a0)
	lw	a1,	4(a1)
	jalr	a1
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L119:
	lw	a1,	-4(a0)
	lw	a1,	32(a1)
	jalr	a1
	// Call sink
	mv	s2,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L120:
	lw	a1,	-4(a0)
	lw	a1,	24(a1)
	jalr	a1
	// Call sink
	mv	s1,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L121:
	lw	a1,	-4(a0)
	lw	a1,	28(a1)
	jalr	a1
	// Call sink
	j	L115
L116:
	li	a0,	1
	j	L122
L122:
	mv	s6,	s3
	mv	s5,	s4
	lw	s4,	-4+List__Print_framesize(sp)
	lw	s3,	-8+List__Print_framesize(sp)
	lw	s2,	-12+List__Print_framesize(sp)
	lw	s1,	-16+List__Print_framesize(sp)
	lw	ra,	-20+List__Print_framesize(sp)
	// return from List__Print
	addi	sp,	sp,	List__Print_framesize
	jr	ra
	.text
	.align	4
	.globl	LL__Start
LL__Start:
LL__Start_framesize=24
	addi	sp,	sp,	-LL__Start_framesize
	sw	ra,	-24+LL__Start_framesize(sp)
	sw	s1,	-20+LL__Start_framesize(sp)
	sw	s2,	-16+LL__Start_framesize(sp)
	sw	s3,	-12+LL__Start_framesize(sp)
	sw	s4,	-8+LL__Start_framesize(sp)
	sw	s5,	-4+LL__Start_framesize(sp)
	mv	s5,	s6
	mv	s4,	s7
L123:
	mv	s2,	zero
	mv	s1,	zero
	mv	a0,	zero
	mv	s3,	zero
	mv	s1,	zero
	mv	s3,	zero
	li	a0,	3
	la	a1,	List__vtable
	call	_new
	// Call sink
	mv	s1,	a0
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L124:
	lw	a1,	-4(a0)
	lw	a1,	0(a1)
	jalr	a1
	// Call sink
	mv	s2,	s1
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L125:
	lw	a1,	-4(a0)
	lw	a1,	0(a1)
	jalr	a1
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L126:
	lw	a1,	-4(a0)
	lw	a1,	36(a1)
	jalr	a1
	// Call sink
	li	a0,	3
	la	a1,	Element__vtable
	call	_new
	// Call sink
	mv	s3,	a0
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L127:
	li	a1,	25
	li	a2,	37000
	mv	a3,	zero
	lw	a4,	-4(a0)
	lw	a4,	0(a4)
	jalr	a4
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L128:
	mv	a1,	s3
	lw	a2,	-4(a0)
	lw	a2,	8(a2)
	jalr	a2
	// Call sink
	mv	s2,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L129:
	lw	a1,	-4(a0)
	lw	a1,	36(a1)
	jalr	a1
	// Call sink
	li	a0,	10000000
	call	_printint
	// Call sink
	li	a0,	3
	la	a1,	Element__vtable
	call	_new
	// Call sink
	mv	s3,	a0
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L130:
	li	a1,	39
	li	a2,	42000
	li	a3,	1
	lw	a4,	-4(a0)
	lw	a4,	0(a4)
	jalr	a4
	// Call sink
	mv	s1,	s3
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L131:
	mv	a1,	s3
	lw	a2,	-4(a0)
	lw	a2,	8(a2)
	jalr	a2
	// Call sink
	mv	s2,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L132:
	lw	a1,	-4(a0)
	lw	a1,	36(a1)
	jalr	a1
	// Call sink
	li	a0,	10000000
	call	_printint
	// Call sink
	li	a0,	3
	la	a1,	Element__vtable
	call	_new
	// Call sink
	mv	s3,	a0
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L133:
	li	a1,	22
	li	a2,	34000
	mv	a3,	zero
	lw	a4,	-4(a0)
	lw	a4,	0(a4)
	jalr	a4
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L134:
	mv	a1,	s3
	lw	a2,	-4(a0)
	lw	a2,	8(a2)
	jalr	a2
	// Call sink
	mv	s2,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L135:
	lw	a1,	-4(a0)
	lw	a1,	36(a1)
	jalr	a1
	// Call sink
	li	a0,	3
	la	a1,	Element__vtable
	call	_new
	// Call sink
	mv	s3,	a0
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L136:
	li	a1,	27
	li	a2,	34000
	mv	a3,	zero
	lw	a4,	-4(a0)
	lw	a4,	0(a4)
	jalr	a4
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L137:
	mv	a1,	s1
	lw	a2,	-4(a0)
	lw	a2,	20(a2)
	jalr	a2
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L138:
	mv	a1,	s3
	lw	a2,	-4(a0)
	lw	a2,	20(a2)
	jalr	a2
	// Call sink
	call	_printint
	// Call sink
	li	a0,	10000000
	call	_printint
	// Call sink
	li	a0,	3
	la	a1,	Element__vtable
	call	_new
	// Call sink
	mv	s3,	a0
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L139:
	li	a1,	28
	li	a2,	35000
	mv	a3,	zero
	lw	a4,	-4(a0)
	lw	a4,	0(a4)
	jalr	a4
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L140:
	mv	a1,	s3
	lw	a2,	-4(a0)
	lw	a2,	8(a2)
	jalr	a2
	// Call sink
	mv	s2,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L141:
	lw	a1,	-4(a0)
	lw	a1,	36(a1)
	jalr	a1
	// Call sink
	li	a0,	2220000
	call	_printint
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L142:
	mv	a1,	s1
	lw	a2,	-4(a0)
	lw	a2,	16(a2)
	jalr	a2
	// Call sink
	mv	s2,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L143:
	lw	a1,	-4(a0)
	lw	a1,	36(a1)
	jalr	a1
	// Call sink
	li	a0,	33300000
	call	_printint
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L144:
	mv	a1,	s3
	lw	a2,	-4(a0)
	lw	a2,	16(a2)
	jalr	a2
	// Call sink
	mv	s2,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L145:
	lw	a1,	-4(a0)
	lw	a1,	36(a1)
	jalr	a1
	// Call sink
	li	a0,	44440000
	call	_printint
	// Call sink
	mv	a0,	zero
	j	L146
L146:
	mv	s7,	s4
	mv	s6,	s5
	lw	s5,	-4+LL__Start_framesize(sp)
	lw	s4,	-8+LL__Start_framesize(sp)
	lw	s3,	-12+LL__Start_framesize(sp)
	lw	s2,	-16+LL__Start_framesize(sp)
	lw	s1,	-20+LL__Start_framesize(sp)
	lw	ra,	-24+LL__Start_framesize(sp)
	// return from LL__Start
	addi	sp,	sp,	LL__Start_framesize
	jr	ra
