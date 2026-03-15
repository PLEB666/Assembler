.syntax unified
.equ L152,1
.include "../Core/Src/regs.s"
.global mainasm
mainasm:
.equ ledPA5, Bit5
.equ tasterPC13, Bit13

main:
	ldr R1, =GPIOA
	ldr R2, =GPIOC
	mov R3, ledPA5
	mov R4, #0b0
	schleife:
		ldrb R5, [R2,IDR]
		tst R5, 0b0010000000000000
		bne gedrueckt
		strb R4, [R1,ODR]
		b schleife
	gedrueckt:
		strb R3, [R1,ODR]
		b schleife



.end
