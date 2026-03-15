.syntax unified
.equ L152,1
.include "../Core/Src/regs.s"
.global mainasm

// Stack debug

mainasm:

main:
	ldr R2, =0x11223344
	push {R2}
	mov R1, 0b11001100
	push {R1}
	pop {R1}
	mov R5, R1
	ldr R5, =GPIOA
	push {R5}
	ldr R6, =GPIOB
	push {R6}
	ldr R7, =GPIOC
	push {R7}
	pop {R2,R5,R6,R7}


.end
