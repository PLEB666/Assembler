.syntax unified
.equ L152,1
.include "../Core/Src/regs.s"
.global mainasm
mainasm:

.equ ZahlT, Bit15
.equ ZahlH, Bit14
.equ ZahlZ, Bit13
.equ ZahlE, Bit12

.equ Zahl1bis4, 0b1111000000000000
.equ ZahlEundZ, 0b0011000000000000

.equ Taster,Bit1

main:
	/* Aufgabe 3
	LDR R1, =Zahlen
	LDRB R0,[R1,#9]
	ADD R0, ZahlE
	schleife:
		BL MFS_sendWord
		b schleife
	*/

	/* Aufgabe 4
	LDR R1, =Zahlen
	reset:
		mov R3, #0
	schleife:
		ldrb R0,[R1,R3]
		ADD R0, ZahlE
		bl MFS_sendWord
		mov R0, #500
		bl wait_ms
		ADD R3, #1
		cmp R3, #10
		beq reset
		b schleife
	*/
	/* Aufgabe 5+6
	LDR R1, =Zahlen
	LDR R2, =GPIOA
	reset:
		mov R3, #0
	schleife:
		ldrb R0,[R1,R3]
		ADD R0, ZahlE
		bl MFS_sendWord
		ldrb R7,[R2, IDR]
		tst R7, #0b0010
		beq add
		b schleife
	add:
		ADD R3, #1
		cmp R3, #10
		beq reset
	gedrueckt:
		ldrb R7,[R2, IDR]
		tst R7, #0b0010
		bne schleife
		b gedrueckt
	*/
	//Aufgabe 7

// Hochzähler mit zahlzerlegen im unterprogramme
/*
.equ Einerstelle,Bit12
.equ Zehnerstelle,Bit13
.equ Hunderterstelle,Bit14
.equ Tausenderstelle,Bit15

.equ allestelen,0b1111000000000000

	LDR R2, =Zahlen
	mov R7, #0			//Zahl
	mov R10, #1000
	mov R9, #100
	mov R8, #10

	schleifezähler:
		mov R11, #0		//reset timer

		bl zahlzerlegen
		bl zahlzeigen

		add R7, #1
		mov R1, R7
	b schleifezähler

zahlzerlegen:
push {R10, LR}
	UDIV R3, R1, R10	//Tausenderstelle R3
	MUL R0, R3, R10
	SUB R1, R0

	UDIV R4, R1, R9		//Hunderterstelle R4
	MUL R0, R4, R9
	SUB R1, R0

	UDIV R5, R1, R8		//Zehnerstelle R5
	MUL R0, R5, R8
	SUB R1, R0

	mov R6, R1			//Einerstelle R6

	//Zahlen vorbereiten für MFS
	ldrb R3,[R2,R3]
	ldrb R4,[R2,R4]
	ldrb R5,[R2,R5]
	ldrb R6,[R2,R6]

	ADD R3, Tausenderstelle
	ADD R4, Hunderterstelle
	ADD R5, Zehnerstelle
	ADD R6, Einerstelle
pop {R10, LR}
Bx lr


zahlzeigen:
push {R3,R4,R5,R6,R11,LR}
	schleife:
		MOV R0, R3
		BL MFS_sendWord
		MOV R0, R4
		BL MFS_sendWord
		MOV R0, R5
		BL MFS_sendWord
		MOV R0, R6
		BL MFS_sendWord

		add R11, #1
	cmp R11, #1024
	bne schleife
pop {R3,R4,R5,R6,R11,LR}
Bx lr
*/



Zahlen:
	.byte 0b00000011, 0b10011111, 0b00100101, 0b00001101, 0b10011001, 0b01001001, 0b01000001, 0b00011111, 0b00000001, 0b00001001

.end
