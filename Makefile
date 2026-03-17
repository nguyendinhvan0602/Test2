CC = gcc
CFLAGS = -Wall -g

all: test

test: test1.o test2.o
	$(CC) test1.o test2.o -o test

test1.o: test1.c
	$(CC) $(CFLAGS) -c test1.c

test2.o: test2.c
	$(CC) $(CFLAGS) -c test2.c

clean:
	rm -f *.o test
