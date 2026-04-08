CC      = gcc
ASFLAGS = -g -c
LDFLAGS = -no-pie -g

LIB_SRC = irvine64.s
LIB_OBJ = irvine64.o

TARGET  = program
SRC     = $(TARGET).s
OBJ     = $(TARGET).o

all: $(TARGET)

$(LIB_OBJ): $(LIB_SRC)
	$(CC) $(ASFLAGS) $< -o $@

$(OBJ): $(SRC)
	$(CC) $(ASFLAGS) $< -o $@

$(TARGET): $(OBJ) $(LIB_OBJ)
	$(CC) $(LDFLAGS) $^ -o $@

clean:
	rm -f *.o $(TARGET)

run:
	./$(TARGET)

.PHONY:	all clean run
