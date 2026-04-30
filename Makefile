CC ?= gcc
TARGET = ropnvml
SRC = ropnvml.c

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) -o $@ $< -Wall

clean:
	rm -f $(TARGET)
