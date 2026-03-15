.syntax unified
.equ L152,1
.include "../Core/Src/regs.s"
.global mainasm
mainasm:

// Ram Aufgaben

.equ allestellen, 0b1111000000000000

main:
	ldr R0, =0x20000000
	ldr R1, =1
	schleife:
		str R1, [R0, R1]
		add R1, #1
		cmp R1, 256
		beq done
	b schleife
	done:
	b done




.end

