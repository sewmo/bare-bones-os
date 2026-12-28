CC = i686-elf-gcc
AS = nasm

CFLAGS = -std=gnu99 -ffreestanding -O2 -Wall -Wextra
LDFLAGS = -ffreestanding -O2 -nostdlib

SRC = $(wildcard src/*.c)
OBJ = $(patsubst src/%.c, build/%.o, $(SRC))

BOOT_SRC = boot/boot.asm
BOOT_OBJ = build/boot.o

TARGET = bare-bones-os

all: $(TARGET)

$(TARGET): $(BOOT_OBJ) $(OBJ)
	$(CC) -T linker.ld -o $@ $(LDFLAGS) $^ -lgcc
	cp $@ ./isodir/boot/$@
	grub-mkrescue -o $@.iso isodir

$(BOOT_OBJ): $(BOOT_SRC)
	$(AS) -f elf32 $< -o $@

build/%.o: src/%.c
	$(CC) -c $< -o $@ $(CFLAGS)

-include $(OBJ:.o=.d)

clean:
	rm -rf build $(TARGET) $(TARGET).iso
	mkdir -p build
