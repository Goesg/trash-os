all: os.bin
os.bin: boot.asm
	nasm -f bin boot.asm -o os.bin
run: os.bin
	qemu-system-i386 -drive format=raw,file=os.bin
clean:
	rm -f os.bin
