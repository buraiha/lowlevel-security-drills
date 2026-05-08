CC := gcc
CFLAGS := -g -O0 -Wall -Wextra -Wpedantic
BUILD := build

.PHONY: all clean dirs run-day01 run-day02 run-day03-short run-day03-long run-day05 run-day06-short run-day06-long run-day13-long checksec

all: dirs \
	$(BUILD)/day01_stack \
	$(BUILD)/day02_pointer_array \
	$(BUILD)/day03_strcpy \
	$(BUILD)/day05_frame \
	$(BUILD)/day06_overwrite_var \
	$(BUILD)/day13_safe_copy

dirs:
	mkdir -p $(BUILD)

$(BUILD)/day01_stack: src/day01_stack/day01_stack.c | dirs
	$(CC) $(CFLAGS) $< -o $@

$(BUILD)/day02_pointer_array: src/day02_pointer_array/day02_pointer_array.c | dirs
	$(CC) $(CFLAGS) $< -o $@

$(BUILD)/day03_strcpy: src/day03_strcpy/day03_strcpy.c | dirs
	$(CC) $(CFLAGS) $< -o $@

$(BUILD)/day05_frame: src/day05_frame/day05_frame.c | dirs
	$(CC) $(CFLAGS) $< -o $@

$(BUILD)/day06_overwrite_var: src/day06_overwrite_var/day06_overwrite_var.c | dirs
	$(CC) $(CFLAGS) $< -o $@

$(BUILD)/day13_safe_copy: src/day13_safe_copy/day13_safe_copy.c | dirs
	$(CC) $(CFLAGS) $< -o $@

run-day01: $(BUILD)/day01_stack
	./$(BUILD)/day01_stack

run-day02: $(BUILD)/day02_pointer_array
	./$(BUILD)/day02_pointer_array

run-day03-short: $(BUILD)/day03_strcpy
	./$(BUILD)/day03_strcpy AAAA

run-day03-long: $(BUILD)/day03_strcpy
	./$(BUILD)/day03_strcpy $$(python3 -c 'print("A"*64)')

run-day05: $(BUILD)/day05_frame
	./$(BUILD)/day05_frame

run-day06-short: $(BUILD)/day06_overwrite_var
	./$(BUILD)/day06_overwrite_var short

run-day06-long: $(BUILD)/day06_overwrite_var
	./$(BUILD)/day06_overwrite_var $$(python3 -c 'print("A"*64)')

run-day13-long: $(BUILD)/day13_safe_copy
	./$(BUILD)/day13_safe_copy $$(python3 -c 'print("A"*64)')

checksec: all
	bash scripts/checksec_basic.sh $(BUILD)/*

clean:
	rm -rf $(BUILD)
