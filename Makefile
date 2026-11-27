BIN := network-scanner
SRC_DIR := src

SRCS := $(shell find $(SRC_DIR) -name '*.c')
OBJS := $(SRCS:.c=.o)

CC := clang
CFLAGS := -std=c23 -Wall -Wextra -O2
LDLIBS :=

.PHONY: clean format tidy

$(BIN): $(OBJS)
	$(CC) $^ -o $@ $(LDLIBS)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

compile_commands.json: $(SRCS)
	bear -- make $(BIN)

format:
	clang-format -i $(SRCS) $(SRC_DIR)/*.h

tidy: compile_commands.json
	clang-tidy -p . $(SRCS)

clean:
	rm -rf $(OBJS) $(BIN) compile_commands.json
