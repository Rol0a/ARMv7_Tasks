
# Toolchain
CC = arm-none-eabi-gcc
OBJDUMP = arm-none-eabi-objdump
NM = arm-none-eabi-nm

# Optimization level (default O0)
OPT ?= 0

# Compiler flags
CFLAGS = -mcpu=cortex-m4 -mthumb -mfpu=fpv4-sp-d16 -mfloat-abi=hard -O$(OPT)

# Linker flags
LDFLAGS = --specs=nosys.specs -Wl,-Map=app_O$(OPT).map

# Source files
SRCS = Task1.c functions.c
HEADERS = functions.h Task1.h

# Output files
OBJS = $(SRCS:.c=_O$(OPT).o)
ASMS = $(SRCS:.c=_O$(OPT).s)
PREPROCESSED = $(SRCS:.c=_O$(OPT).i)
ELF = app_O$(OPT).elf

# Default target
.PHONY: all disasm symbols clean
all: $(ELF) $(ASMS) $(PREPROCESSED)

# Generate assembly
%_O$(OPT).s: %.c $(HEADERS)
	$(CC) $(CFLAGS) -S $< -o $@

# Generate object files
%_O$(OPT).o: %.c $(HEADERS)
	$(CC) $(CFLAGS) -c $< -o $@

# Generate preprocessed files
%_O$(OPT).i: %.c $(HEADERS)
	$(CC) $(CFLAGS) -E $< -o $@

# Link ELF
$(ELF): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) $(LDFLAGS) -o $@

# Disassemble
disasm: all
	$(foreach obj,$(OBJS),$(OBJDUMP) -drz $(obj) > $(obj:.o=.dis);)
	$(OBJDUMP) -drz $(ELF) > app_O$(OPT).dis

# Symbol table
symbols: all
	$(NM) -n $(ELF) > symbols_O$(OPT).txt

# Clean generated files
clean:
	rm -f *_O0.o *_O0.s *_O0.i *_O0.elf *_O0.map *_O0.dis
	rm -f *_O2.o *_O2.s *_O2.i *_O2.elf *_O2.map *_O2.dis
	rm -f symbols_O0.txt symbols_O2.txt
