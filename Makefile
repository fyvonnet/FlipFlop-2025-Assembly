all: day01 day02 day03 day04 day05 day06 day07-dfs day07-fact

day01: day01.o misc.o stdio.o
	ld -g -o day01 day01.o misc.o stdio.o

day02: day02.o misc.o stdio.o
	ld -g -o day02 day02.o misc.o stdio.o

day03: day03.o misc.o stdio.o memory.o redblacktree.o quicksort.o
	ld -g -o day03 day03.o misc.o stdio.o memory.o redblacktree.o quicksort.o

day04: day04.o misc.o stdio.o quicksort.o
	ld -g -o day04 day04.o misc.o stdio.o quicksort.o

day05: day05.o misc.o stdio.o
	ld -g -o day05 day05.o misc.o stdio.o

day06: day06.o misc.o stdio.o
	ld -g -o day06 day06.o misc.o stdio.o

day07-dfs: day07-dfs.o misc.o stdio.o
	ld -g -o day07-dfs day07-dfs.o misc.o stdio.o

day07-fact: day07-fact.o misc.o stdio.o
	ld -g -o day07-fact day07-fact.o misc.o stdio.o

%.o: %.asm
	as -march=rv64imafdcv -g $< -o $@
