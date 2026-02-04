CC=gcc
CFLAGS=-O3 -Iinc/ -Wall -DLE_ARCH
LDFLAGS=-lpng -lz -lvfw32 -Llib/ -liberty
OBJS=avs2bdnxml.o auto_split.o palletize.o sup.o sort.o ass.o
EXE=avs2bdnxml.exe

%.o: %.c %.h Makefile
	$(CC) -c $< $(CFLAGS)

$(EXE): $(OBJS) $(ASMOBJS)
	$(CC) -o $(EXE) $(OBJS) $(ASMOBJS) $(LDFLAGS)

all: $(EXE)

dist: clean all
	strip -s $(EXE)
	upx-ucl --best $(EXE)
	rm -f $(OBJS) $(ASMOBJS)

.phony clean:
	rm -f $(EXE) $(OBJS) $(ASMOBJS)

