.syntax unified
.equ L152,1
.include "../Core/Src/regs.s"
.global mainasm

// Unterprograme zum Zahlen zerlegen

mainasm:

.equ Einerstelle,Bit12
.equ Zehnerstelle,Bit13
.equ Hunderterstelle,Bit14
.equ Tausenderstelle,Bit15

main:
	BL MFS_serial_init
	ldr R11, =Zahlen
	mov R10, #1000
	mov R9, #100
	mov R8, #10

	mov R1, #2345		//Zahl

	BL UP_tausender
	BL UP_hunderter
	BL UP_zehner
	BL UP_einer

	//Zahlen vorbereiten für MFS
	ldrb R3,[R11,R3]
	ldrb R4,[R11,R4]
	ldrb R5,[R11,R5]
	ldrb R6,[R11,R6]

	ADD R3, Tausenderstelle
	ADD R4, Hunderterstelle
	ADD R5, Zehnerstelle
	ADD R6, Einerstelle

schleife:
	MOV R0, R3
	BL MFS_sendWord
	MOV R0, R4
	BL MFS_sendWord
	MOV R0, R5
	BL MFS_sendWord
	MOV R0, R6
	BL MFS_sendWord
b schleife

	UP_tausender:
	push {R0,R10,LR}
		UDIV R3, R1, R10	//Tausenderstelle R3
		MUL R0, R3, R10
		SUB R1, R0
	pop {R0,R10,LR}
	Bx lr


	UP_hunderter:
	push {R0,R9,LR}
		UDIV R4, R1, R9		//Hunderterstelle R4
		MUL R0, R4, R9
		SUB R1, R0
	pop {R0,R9,LR}
	Bx lr

	UP_zehner:
	push {R0,R8,LR}
		UDIV R5, R1, R8		//Zehnerstelle R5
		MUL R0, R5, R8
		SUB R1, R0
	pop {R0,R8,LR}
	Bx lr

	UP_einer:
	push {LR}
		mov R6, R1			//Einerstelle R6
	pop {LR}
	Bx lr




Zahlen:
	.byte 0b00000011, 0b10011111, 0b00100101, 0b00001101, 0b10011001, 0b01001001, 0b01000001, 0b00011111, 0b00000001, 0b00001001

.end
