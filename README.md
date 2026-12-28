# bare-bones-os

A minimal 32-bit x86 kernel that boots with GRUB and prints a message, in C and assembly.

**Created:** September 2026  
**Last changed:** September 2026

## About

My first step into operating system development, following the [Bare Bones](https://wiki.osdev.org/Bare_Bones) tutorial from the OSDev Wiki.

| File | What it does |
|---|---|
| `boot/boot.asm` | Multiboot header, sets up a 16 KiB stack and calls the kernel |
| `src/kernel.c` | Writes text straight into VGA memory at `0xB8000` |
| `linker.ld` | Places the kernel at 2 MiB, with the Multiboot header first |
| `isodir/boot/grub/grub.cfg` | GRUB menu entry |

## Tools and libraries

- An `i686-elf` GCC cross-compiler ([how to build one](https://wiki.osdev.org/GCC_Cross-Compiler))
- NASM
- GRUB (`grub-mkrescue`) and xorriso
- QEMU, to run it

## Building

```
make clean
make
```

Run `make clean` first, because it also creates the `build` folder.

## Usage

```
$ ./run.sh
```

Press Enter at the GRUB menu. The kernel prints `Hello, Kernel!` and halts.

## To do

- Scrolling when the screen is full.

## Known bugs

- A newline on the last row moves the cursor off the screen, because only full lines wrap back to the top.

## License

No license, because most of the code comes from the tutorial.

Code by [sewmo](https://github.com/sewmo). Claude wrote this README and set up the repository.
