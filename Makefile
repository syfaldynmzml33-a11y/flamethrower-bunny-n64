BUILD_DIR = build
ROM_NAME = flamethrower_bunny

include $(N64_INST)/include/n64.mk

N64_ROM_TITLE = "FLAMETHROWER BUNNY"
SRCS = src/main.c
OBJS = $(SRCS:%.c=$(BUILD_DIR)/%.o)

CFLAGS += -O2 -Wall -Wextra

all: $(ROM_NAME).z64

$(ROM_NAME).z64: N64_ROM_TITLE = "FLAMETHROWER BUNNY"
$(ROM_NAME).z64: $(BUILD_DIR)/$(ROM_NAME).elf

$(BUILD_DIR)/$(ROM_NAME).elf: $(OBJS)

clean:
	rm -rf $(BUILD_DIR) $(ROM_NAME).z64

.PHONY: all clean
