.syntax unified
.equ L152,1
.include "../Core/Src/regs.s"
.global mainasm
mainasm:
.equ Einerstelle,Bit12

main:
ldr R1, =0x20004000		//Adresse Ram
mov R2, #0				//Offset und Zahl
ldr R3, =Zahlen			//Adresse Zahlen Tabelle
mov R8, #0
schleife:
	ldrb R5, [R3,R2]	//Zahl aus Zahlen Tabelle rausholen
	str R2, [R1, R2]	//Zahl im Ram schreiben
	add R2, #1
	cmp R2, 10
	beq anzeigen
	b schleife
anzeigen:
	ldrb R0, [R1,R2]
	add R0, Einerstelle
	BL MFS_sendWord
	mov R0, #500
	BL wait_ms
	sub R2, #1
	cmp R2, #0
	beq done
	b anzeigen
done:
	ldrb R0, [R1,R2]
	add R0, Einerstelle
	BL MFS_sendWord
b done


Zahlen:
	.byte 0b00000011, 0b10011111, 0b00100101, 0b00001101, 0b10011001, 0b01001001, 0b01000001, 0b00011111, 0b00000001, 0b00001001
.end

