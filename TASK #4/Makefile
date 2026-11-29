# Toolchain
CC = arm-none-eabi-gcc

# Compiler flags (optimization level is added per target)
CFLAGS = -mcpu=cortex-m4 -mthumb -mfpu=fpv4-sp-d16 -mfloat-abi=hard

# Source files
SRCS = Task4.c
HEADERS = Task4.h funct.h

# Output directory
ASM_DIR = Assembly

# Assembly outputs at O0 and O2
ASMS_O0 = $(patsubst %.c,$(ASM_DIR)/%_O0.s,$(SRCS))
ASMS_O2 = $(patsubst %.c,$(ASM_DIR)/%_O2.s,$(SRCS))

# Default target
.PHONY: all clean
all: $(ASMS_O0) $(ASMS_O2)

# Generate assembly at O0
$(ASM_DIR)/%_O0.s: %.c $(HEADERS) | $(ASM_DIR)
	$(CC) $(CFLAGS) -O0 -S $< -o $@

# Generate assembly at O2
$(ASM_DIR)/%_O2.s: %.c $(HEADERS) | $(ASM_DIR)
	$(CC) $(CFLAGS) -O2 -S $< -o $@

$(ASM_DIR):
	mkdir -p $@

# Clean generated files
clean:
	rm -f $(ASMS_O0) $(ASMS_O2)
