CXXFLAGS += -std=c++17
SOURCES := $(wildcard src/*.cpp src/*/*.cpp src/*/*.hpp)

.PHONY: all
all: build/dijkstraHeap build/dijkstraFibonacci

build/dijkstraHeap: src/heap/dijkstraHeap.cpp $(SOURCES) | build
	$(CXX) $(CXXFLAGS) $< -o $@

build/dijkstraFibonacci: src/fibonacciHeap/dijkstraFibonacci.cpp $(SOURCES) | build
	$(CXX) $(CXXFLAGS) $< -o $@

build:
	mkdir -p build
