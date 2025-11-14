section .multiboot_header
align 8
MB2_MAGIC     equ 0xe85250d6
MB2_ARCH      equ 0
MB2_LENGTH    equ mb2_end - mb2_start
MB2_CHECKSUM  equ 0 - (MB2_MAGIC + MB2_ARCH + MB2_LENGTH)

mb2_start:
    dd MB2_MAGIC
    dd MB2_ARCH
    dd MB2_LENGTH
    dd MB2_CHECKSUM

    dw 0
    dw 0
    dd 8
mb2_end:
