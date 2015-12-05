	.set	noreorder
        .type   exit, @function
exit:	.global	exit
	.text
        syscall 0
	b	exit
	nop
