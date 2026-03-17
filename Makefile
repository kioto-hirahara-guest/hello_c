CC		= gcc
LD		= gcc
CFLAGS	= -Wall
SRCS	= main.c
OBJS	= $(SRCS:.c=.o)
TARGET  = hello

.c.o:
	$(CC) -c $< -o $@

all : $(TARGET)

$(TARGET): $(OBJS)
	$(LD) $(OBJS) -o $@

clean:
	-rm -fr $(OBJS) $(TARGET)
