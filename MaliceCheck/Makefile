ifndef PS5_PAYLOAD_SDK
$(error PS5_PAYLOAD_SDK is undefined)
endif
include $(PS5_PAYLOAD_SDK)/toolchain/prospero.mk

MaliceCheck.elf: source/main.c
	$(CC) -std=gnu17 -O2 -Wall -Wextra -o $@ source/main.c -lkernel_sys

clean:
	rm -f MaliceCheck.elf

.PHONY: clean
