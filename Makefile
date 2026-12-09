CC ?= cc
CFLAGS ?= -O2 -Wall
ZLIB_DIR := third_party/zlib
BUILD_DIR := build
# zlib's configure script would normally set this; we build its sources directly.
ZLIB_DEFS := -DHAVE_UNISTD_H

ZLIB_SRCS := adler32.c compress.c crc32.c deflate.c gzclose.c gzlib.c gzread.c \
             gzwrite.c infback.c inffast.c inflate.c inftrees.c trees.c uncompr.c zutil.c
ZLIB_OBJS := $(addprefix $(BUILD_DIR)/zlib/,$(ZLIB_SRCS:.c=.o))

APP := $(BUILD_DIR)/app

.PHONY: all run clean

all: $(APP)

$(APP): $(BUILD_DIR)/main.o $(ZLIB_OBJS)
	$(CC) $(CFLAGS) -o $@ $^

$(BUILD_DIR)/main.o: main.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) $(ZLIB_DEFS) -I$(ZLIB_DIR) -c $< -o $@

# Upstream zlib uses K&R-style definitions, so silence its warnings.
$(BUILD_DIR)/zlib/%.o: $(ZLIB_DIR)/%.c | $(BUILD_DIR)/zlib
	$(CC) $(CFLAGS) -w $(ZLIB_DEFS) -I$(ZLIB_DIR) -c $< -o $@

$(BUILD_DIR) $(BUILD_DIR)/zlib:
	mkdir -p $@

run: $(APP)
	./$(APP)

clean:
	rm -rf $(BUILD_DIR)
