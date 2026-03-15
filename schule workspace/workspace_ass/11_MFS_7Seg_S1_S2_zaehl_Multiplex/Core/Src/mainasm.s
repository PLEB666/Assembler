.syntax unified
.equ L152,1
.include "../Core/Src/regs.s"
.global mainasm

// SOS Unterprogram Blatt 12

mainasm:
.equ taster, 0b0010

/* Aufgabe 1-3 mit button
main:
	ldr R1, =GPIOA
	ldr R2, =GPIOB
	mov R3, #0b00000000	//Alle LEDs an
	mov R4, #0b11111111 //Alle LEDs aus
	strb R4, [R1,ODR]
	strb R4, [R2,ODR]

	schalter:
		ldrb R7, [R1,IDR]
		tst R7, taster
	bne schalter

	schleife:
		bl SOS_kurz
		bl SOS_lang
		bl SOS_kurz
		bl SOS_pause
	b schalter
	*/
main:
	ldr R1, =GPIOA
	ldr R2, =GPIOB
	mov R3, #0b00000000	//Alle LEDs an
	mov R4, #0b11111111 //Alle LEDs aus
	strb R4, [R1,ODR]
	strb R4, [R2,ODR]

	schalter:
		ldrb R7, [R1,IDR]
		tst R7, taster
	bne schalter

	schleife:
		ldr R0, =hadc
		BL HAL_ADC_Start	// AD-Wandler starten

		ldr R0, =hadc
		BL HAL_ADC_GetValue	// Werte des AD-Wandlers lesen
	//SOS Unterprogramme verändern

		bl SOS_kurz
		bl SOS_lang
		bl SOS_kurz
		bl SOS_pause
	b schalter

	SOS_kurz:
	push {R1,R2,R3,R4,LR}
	mov R0, #500
	strb R3, [R1,ODR]
	strb R3, [R2,ODR]
	bl wait_ms
	strb R4, [R1,ODR]
	strb R4, [R2,ODR]
	bl wait_ms
	strb R3, [R1,ODR]
	strb R3, [R2,ODR]
	bl wait_ms
	strb R4, [R1,ODR]
	strb R4, [R2,ODR]
	bl wait_ms
	strb R3, [R1,ODR]
	strb R3, [R2,ODR]
	bl wait_ms
	strb R4, [R1,ODR]
	strb R4, [R2,ODR]
	bl wait_ms
	pop {R1,R2,R3,R4,LR}
	Bx lr

	SOS_lang:
	push {R1,R2,R3,R4,LR}
	mov R0, #1500
	strb R3, [R1,ODR]
	strb R3, [R2,ODR]
	bl wait_ms
	strb R4, [R1,ODR]
	strb R4, [R2,ODR]
	bl wait_ms
	strb R3, [R1,ODR]
	strb R3, [R2,ODR]
	bl wait_ms
	strb R4, [R1,ODR]
	strb R4, [R2,ODR]
	bl wait_ms
	strb R3, [R1,ODR]
	strb R3, [R2,ODR]
	bl wait_ms
	strb R4, [R1,ODR]
	strb R4, [R2,ODR]
	bl wait_ms
	pop {R1,R2,R3,R4,LR}
	Bx lr

	SOS_pause:
	push {R1,R2,R3,R4,LR}
	mov R0, #3000
	bl wait_ms
	pop {R1,R2,R3,R4,LR}
	Bx lr

.end




