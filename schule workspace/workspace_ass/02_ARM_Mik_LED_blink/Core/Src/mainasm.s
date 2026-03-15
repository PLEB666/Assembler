.syntax unified
.equ L152,1
.include "../Core/Src/regs.s"
.global mainasm
mainasm:

.equ LEDd1, 0b11011111
.equ LEDd2, 0b10111111
.equ LEDd3, 0b01111111
.equ LEDd4, 0b10111111

.equ TasterA1, 0b0010
.equ TasterA2, 0b00010000
.equ TasterA3, 0b0001


main:
	mov R0, #1000
	LDR R1, =AnzeigeA
	LDR R2, =AnzeigeB
	LDR R3, =GPIOA
	LDR R4, =GPIOB
	mov R9, #0
	over:
		ldrb R10, [R4,IDR]
		tst R10, TasterA3
		bne over
	schleife:
		LDRB R6, [R1,R9]
		LDRB R7, [R2,R9]
		STRB R6, [R3,ODR]
		STRB R7, [R4,ODR]
		bl wait_ms
		SUB R9, #1
		cmp R9, #16
		beq over
	b schleife

AnzeigeA:
	.byte 0b11111111, 0b11011111, 0b10111111, 0b10011111, 0b01111111, 0b01011111, 0b00111111, 0b00011111, 0b11111111, 0b11011111, 0b10111111, 0b10011111, 0b01111111, 0b01011111, 0b00111111, 0b00011111

AnzeigeB:
	.byte 0b11111111, 0b11111111, 0b11111111, 0b11111111, 0b11111111, 0b11111111, 0b11111111, 0b11111111, 0b10111111, 0b10111111, 0b10111111, 0b10111111, 0b10111111, 0b10111111, 0b10111111, 0b10111111


.end
