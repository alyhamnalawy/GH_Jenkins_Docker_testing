CC = gcc
CFLAGS = -Wall -Wextra -std=c11 -I$(SRC_DIR)

SRC_DIR = src
BUILD_DIR = build
TARGET = app.exe

SRCS = $(SRC_DIR)/main.c $(SRC_DIR)/math_ops.c $(SRC_DIR)/greeter.c
OBJS = $(BUILD_DIR)/main.o $(BUILD_DIR)/math_ops.o $(BUILD_DIR)/greeter.o

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJS)

$(BUILD_DIR)/main.o: $(SRC_DIR)/main.c $(SRC_DIR)/math_ops.h $(SRC_DIR)/greeter.h | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $(SRC_DIR)/main.c -o $(BUILD_DIR)/main.o

$(BUILD_DIR)/math_ops.o: $(SRC_DIR)/math_ops.c $(SRC_DIR)/math_ops.h | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $(SRC_DIR)/math_ops.c -o $(BUILD_DIR)/math_ops.o

$(BUILD_DIR)/greeter.o: $(SRC_DIR)/greeter.c $(SRC_DIR)/greeter.h | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $(SRC_DIR)/greeter.c -o $(BUILD_DIR)/greeter.o

ifeq ($(OS),Windows_NT)

$(BUILD_DIR):
	if not exist $(BUILD_DIR) mkdir $(BUILD_DIR)

clean:
	if exist $(BUILD_DIR) rmdir /S /Q $(BUILD_DIR)
	if exist $(TARGET) del /Q $(TARGET)
else
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

clean:
	rm -rf $(BUILD_DIR) $(TARGET)
endif

.PHONY: all clean