.syntax unified
.equ L152,1
.include "../Core/Src/regs.s"
.global mainasm
mainasm:


main:
	/*Aufgabe 1
	ldr R1, =GPIOA
	ldr R2, =GPIOB
	mov R0, #1000
	mov R5, #0b11011111		//Led D1 an
	mov R6, #0b11111111		//Alle Leds aus
	strb R6, [R2,ODR]
	schleife:
		strb R5, [R1,ODR]
		bl wait_ms
		strb R6, [R1,ODR]
		bl wait_ms
	b schleife
	*/
	/*Aufgabe 2
	ldr R1, =GPIOA
	ldr R2, =GPIOB
	mov R0, #1000
	mov R5, #0b11011111		//Led D1 an
	mov R6, #0b10111111		//Led D2/D4 an
	mov R7, #0b01111111		//Led D3 an
	mov R9, #0b11111111		//Alle Leds aus
	schleife:
		strb R9, [R2,ODR]	//Led D4 aus
		strb R5, [R1,ODR]	//Led D1 an
		bl wait_ms
		strb R6, [R1,ODR]	//Led D2 an
		bl wait_ms
		strb R7, [R1,ODR]	//Led D3 an
		bl wait_ms
		strb R9, [R1,ODR]	//Led D1-3 aus
		strb R6, [R2,ODR]	//Led D4 an
		bl wait_ms
	b schleife
	*/
	/* Aufgabe 3
	ldr R1, =GPIOA
	ldr R2, =GPIOB
	mov R5, #0b00011111		//Led D1-4 an
	mov R6, #0b11111111		//Alle Leds aus
	schleife:
		ldrb R10, [R1, IDR]
		tst R10, #0b0010
		beq gedrueckt
		strb R6, [R1,ODR]
		strb R6, [R2,ODR]
	b schleife
	gedrueckt:
		strb R5, [R1,ODR]
		strb R5, [R2,ODR]
	b schleife
	*/
	/* Aufgabe 4
	ldr R1, =GPIOA
	ldr R2, =GPIOB
	mov R5, #0b11011111		//Led D1 an
	mov R6, #0b10111111		//Led D2/D4 an
	mov R7, #0b01111111		//Led D3 an
	mov R9, #0b11111111		//Alle Leds aus

	strb R9, [R2,ODR]
	schleife:
		ldrb R10, [R1,IDR]
		tst R10, #0b0010
		beq tasterd1
		tst R10, #0b10000
		beq tasterd2
		ldrb R10, [R2,IDR]
		tst R10, #0b1
		beq tasterd3
		strb R9, [R1,ODR]
		b schleife
	tasterd1:
		strb R5, [R1,ODR]
		b schleife
	tasterd2:
		strb R6, [R1,ODR]
		b schleife
	tasterd3:
		strb R7, [R1,ODR]
		b schleife
	*/



.end
