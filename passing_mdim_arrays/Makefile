# Compiler setup
FC = gfortran
CXX = g++
FFLAGS = -O3
CXXFLAGS = -O3
TARGET = array_passing

OBJS = fortran_main.o c_kernel.o

all: $(TARGET)

$(TARGET): $(OBJS)
	$(FC) -o $@ $(OBJS)

fortran_main.o: fortran_main.F90
	$(FC) $(FFLAGS) -c $< -o $@

c_kernel.o: c_kernel.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(TARGET)
