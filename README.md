# irvine32-linux
This project aims to allow Kip Irvine's irvine32.lib functions to work on linux with lib32-glibc

New files should be written *your_program*.S (make sure the .S is upper case),
where *your_program* is the name you chose for your file
and placed within this directory to use the Makefile commands

---

The commands for running this is
```bash
make TARGET=your_program
make run TARGET=your_program
make clean 
```

---

The top of your assembly file should have
```asm
.extern function_name
```
for each function you wish to call

---

This requires the 32-bit GNU libc and gcc, which defaults to 64-bit on most systems.
Use your package manager (apt, pacman, dnf...) to find the correct libraries and install
them before running your programs.
