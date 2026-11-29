# Builds the Final program by default. "make m1" builds the Milestone 1 menu.
CXX = g++
CXXFLAGS = -std=c++11 -Wall -Wextra -pedantic -Iinclude
SOURCES = src/main.cpp src/StringUtils.cpp src/HashTable.cpp src/Facility.cpp \
          src/CampusGraph.cpp src/DepartmentTree.cpp src/DataLoader.cpp

campus: $(SOURCES)
	$(CXX) $(CXXFLAGS) $(SOURCES) -o campus

m1: $(SOURCES)
	$(CXX) $(CXXFLAGS) -DMILESTONE1_MENU $(SOURCES) -o campus

clean:
	rm -f campus campus.exe

.PHONY: m1 clean
