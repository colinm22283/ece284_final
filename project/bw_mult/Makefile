BUILD_DIR=build

IN_FILES=bw_mult/bw_mult.v src_verilog/*.v
TB_FILE=core_tb.v

CONC=$(shell nproc)

VFLAGS+=--threads 1 -j $(CONC)
VFLAGS+=--timing
VFLAGS+=--trace-max-array 2000
VFLAGS+=--trace-max-width 0
VFLAGS+=--report-unoptflat
VFLAGS+=-Wno-WIDTHEXPAND
VFLAGS+=-Wno-WIDTHTRUNC
VFLAGS+=-Wno-TIMESCALEMOD

.PHONY: all
all: run

.PHONY: run
run: build
	./$(BUILD_DIR)/out

.PHONY: build
build: $(BUILD_DIR)/out

$(BUILD_DIR)/out: $(BUILD_DIR)/sim.cpp $(IN_FILES) $(TB_FILE)
	verilator \
		$(VFLAGS) \
		--trace-fst \
		--trace-structs \
		--cc \
		--exe \
		--build \
		--top-module core_tb \
		--Mdir $(BUILD_DIR) \
		-o out \
		$(BUILD_DIR)/sim.cpp \
		$(IN_FILES) \
		$(TB_FILE)

$(BUILD_DIR)/sim.cpp:
	mkdir -p $(@D)
	
	echo '#include "Vcore_tb.h"' > $@
	echo '#include "verilated.h"' >> $@
	echo '#include "verilated_fst_c.h"' >> $@
	echo 'int main(int argc, char** argv) {' >> $@
	echo 'VerilatedContext* contextp = new VerilatedContext;' >> $@
	echo 'VerilatedFstC* tfp = nullptr;' >> $@
	echo 'Verilated::traceEverOn(true);' >> $@
	echo 'tfp = new VerilatedFstC;' >> $@
	echo 'contextp->commandArgs(argc, argv);' >> $@
	echo 'Vcore_tb* top = new Vcore_tb{contextp};' >> $@
	echo 'top->trace(tfp, 99);' >> $@
	echo 'tfp->open("$(BUILD_DIR)/out.fst");' >> $@
	echo 'while (!contextp->gotFinish()) {' >> $@
	echo 'top->eval();' >> $@
	echo 'tfp->dump(contextp->time());' >> $@
	echo 'contextp->timeInc(1);' >> $@
	echo '}' >> $@
	echo 'tfp->close();' >> $@
	echo 'delete top;' >> $@
	echo 'delete contextp;' >> $@
	echo 'return 0;' >> $@
	echo '}' >> $@

