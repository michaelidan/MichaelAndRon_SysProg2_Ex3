# Emails: ronavraham1999@gmail.com_michael9090124@gmail.com

CXX      ?= g++
CXXFLAGS ?= -std=gnu++17 -O2 -Wall -Wextra -Wpedantic -Iinclude -Itests

OBJS := src/Game.o src/Player.o

.PHONY: all run gui Gui test valgrind clean

all: Main
	@echo "Built Main."
	@echo "Run demo: make run"
	@echo "GUI (optional): make gui"
	@echo "Tests: make test"

src/Game.o: src/Game.cpp include/Game.hpp include/Player.hpp include/Role.hpp
	$(CXX) $(CXXFLAGS) -c -o $@ $<

src/Player.o: src/Player.cpp include/Player.hpp include/Role.hpp
	$(CXX) $(CXXFLAGS) -c -o $@ $<

Main: src/Main.cpp $(OBJS)
	$(CXX) $(CXXFLAGS) -o $@ $^

run: Main
	./Main

tests/test_runner: tests/test_core.cpp $(OBJS) tests/doctest/doctest.h
	$(CXX) $(CXXFLAGS) -o $@ tests/test_core.cpp $(OBJS)

test: tests/test_runner
	./tests/test_runner

gui: Gui

Gui: src/GuiMain.cpp $(OBJS)
	@echo "Attempting to build GUI..."
	@set -e; \
	$(CXX) $(CXXFLAGS) -o $@ $^ -lsfml-graphics -lsfml-window -lsfml-system 2>/tmp/gui_err.$$ || true; \
	if [ -x ./Gui ]; then \
	  echo "GUI built: ./Gui"; \
	else \
	  echo "GUI skipped (SFML not available). To enable: sudo apt install libsfml-dev"; \
	  rm -f ./Gui; \
	fi; \
	rm -f /tmp/gui_err.$$

valgrind: Main
	valgrind --leak-check=full --error-exitcode=1 ./Main

clean:
	rm -f src/Game.o src/Player.o Main Gui tests/test_runner
	rm -rf logs
