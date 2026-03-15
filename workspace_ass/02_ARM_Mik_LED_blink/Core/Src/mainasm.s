.syntax unified
.equ L152,1
.include "../Core/Src/regs.s"
.global mainasm
mainasm:


main:
	ldr R1, =GPIOC
	ldr R2, =GPIOA
	mov R6, #0b01000000		//rot
	mov R7, #0b10000000		//gelb
	mov R8, #0b00010000		//gruen
	mov R9, #0b11000000		//rot-gelb
	schleife:
		strb R3,[R2,IDR]
		tst R3, #0b0010
		beq gedrueckt
		ldrb R8, [R1,ODR]
		b schleife
	gedrueckt:
		strb R7, [R1,ODR]
		mov R0, #1000
		bl wait_ms

		strb R6, [R1,ODR]
		mov R0, #5000
		bl wait_ms

		strb R9, [R1,ODR]
		mov R0, #1000
		bl wait_ms

		strb R8, [R1,ODR]

		b schleife

.end
