CC=g++
CFLAGS=-Wall -Wextra -lm

MAIN_C=$(wildcard main.c)
MAIN_CPP=$(wildcard main.cpp)
SRCS_C=$(wildcard ./src/*.c)
SRCS_CPP=$(wildcard ./src/*.cpp)

OBJS_C=$(SRCS_C:./src/%.c=./temp/%.o) 
OBJS_CPP=$(SRCS_CPP:./src/%.cpp=./temp/%.o)

build: ./bin/program

./bin/program: $(OBJS_C) $(OBJS_CPP) $(MAIN_C:%.c=./temp/%.o) $(MAIN_CPP:%.cpp=./temp/%.o)
	mkdir -p bin
	$(CC) $(CFLAGS) $^ -o ./bin/program

./temp/%.o: ./src/%.cpp
	mkdir -p temp
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

./temp/%.o: ./src/%.c
	mkdir -p temp
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

$(MAIN_C:%.c=./temp/%.o): $(MAIN_C)
	mkdir -p temp
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

$(MAIN_CPP:%.cpp=./temp/%.o): $(MAIN_CPP)
	mkdir -p temp
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

-include $(wildcard ./temp/*.d)

clean:
	rm -rf ./temp
	rm -rf ./bin

run: ./bin/program
	./bin/program