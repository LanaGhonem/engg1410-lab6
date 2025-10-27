CC = /ucrt64/bin/gcc
CFLAGS = -Wall -std=c99
TARGET = program
OBJS = main.o mathutils.o
LDFLAGS = -Wl,-subsystem,console

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $(TARGET) $(LDFLAGS)

main.o: main.c mathutils.h
mathutils.o: mathutils.c mathutils.h

clean:
	rm -f $(OBJS) $(TARGET)

run:
	./$(TARGET)