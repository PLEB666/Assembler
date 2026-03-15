.syntax unified
.equ L152,1
.include "../Core/Src/regs.s"
.global mainasm
mainasm:
.equ TasterA1, 0b0010

main:
ldr R1, =AnzeigeA
ldr R2, =AnzeigeB
ldr R3, =GPIOA
ldr R4, =GPIOB
mov R5, #6			//Anzahl Zuschauer
schleife:
	ldrb R7, [R3, IDR]
	tst R7, TasterA1
	beq gedrueckt

	ldrb R8, [R1,R5]
	ldrb R9, [R2,R5]

	strb R8, [R3,ODR]
	strb R9, [R4,ODR]
	
	b schleife
gedrueckt:
add R5, #1

b schleife

voll:
strb R8, [R3,ODR]
strb R9, [R4,ODR]
b voll

AnzeigeA:
	.byte 0b11111111, 0b11011111, 0b10111111, 0b10011111, 0b01111111, 0b01011111, 0b00111111, 0b00011111, 0b11111111, 0b11011111, 0b10111111, 0b10011111, 0b01111111, 0b01011111, 0b00111111, 0b00011111

AnzeigeB:
	.byte 0b11111111, 0b11111111, 0b11111111, 0b11111111, 0b11111111, 0b11111111, 0b11111111, 0b11111111, 0b10111111, 0b10111111, 0b10111111, 0b10111111, 0b10111111, 0b10111111, 0b10111111, 0b10111111


.end
