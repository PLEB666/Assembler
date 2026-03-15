.syntax unified
.equ L152,1
.include "../Core/Src/regs.s"
.global mainasm
mainasm:

/*
    Ampel Program
*/

main:
	ldr R1, =GPIOC
	ldr R2, =GPIOA
	mov R5, #0b00000000		//nichts
	mov R6, #0b01000000		//rot
	mov R7, #0b10000000		//gelb
	mov R8, #0b10000000		//gruen
	mov R9, #0b11000000		//rot-gelb
	schleife:
		strb R8, [R2,ODR]
		strb R5, [R1,ODR]
		ldrb R3,[R1,IDR]
		tst R3, #0b0100
		bne gedrueckt
		b schleife
	gedrueckt:
		strb R5, [R2,ODR]
		strb R7, [R1,ODR]
		mov R0, #1000
		bl wait_ms

		strb R6, [R1,ODR]
		mov R0, #5000
		bl wait_ms

		strb R9, [R1,ODR]
		mov R0, #1000
		bl wait_ms

		b schleife

.end
