CC      = gcc
ASFLAGS = -m32 -g -c
LDFLAGS = -m32 -no-pie -g

LIB_SRC = irvine32.S
LIB_OBJ = irvine32.o

TARGET  = program
SRC     = $(TARGET).S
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
