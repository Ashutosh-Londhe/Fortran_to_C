# Makefile (link with g++)

FC     = gfortran
CXX    = g++
CXXFLAGS = -O2 -Wall
FFLAGS   = -O2 -Wall -fallow-mismatch-argument

OBJS = kernels.o fortran_main.o
TARGET = myprog

all: $(TARGET)

kernels.o: kernels.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

fortran_main.o: fortran_main.F90
	$(FC) $(FFLAGS) -c $< -o $@

$(TARGET): $(OBJS)
	$(FC) $(OBJS) -o $@

clean:
	rm -f $(OBJS) $(TARGET)

