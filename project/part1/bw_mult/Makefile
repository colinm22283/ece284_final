BUILD_DIR=build

IN_FILE=bw_mult.sv
OUT_FILE=bw_mult.v

TB_FILE=bw_mult_tb.sv

CONC=$(shell nproc)

VFLAGS+=--threads 1 -j $(CONC)
VFLAGS+=--timing
VFLAGS+=--trace-max-array 2000
VFLAGS+=--trace-max-width 0
VFLAGS+=--report-unoptflat

.PHONY: all
all: $(OUT_FILE)

.PHONY: clean
clean:
	rm -rf $(BUILD_DIR)

$(OUT_FILE): $(IN_FILE)
	sv2v $(IN_FILE) > $(OUT_FILE)

.PHONY: run
run: build
	./$(BUILD_DIR)/out

.PHONY: build
build: $(BUILD_DIR)/out

$(BUILD_DIR)/out: $(BUILD_DIR)/sim.cpp $(IN_FILE) $(TB_FILE)
	verilator \
		$(VFLAGS) \
		--trace-fst \
		--trace-structs \
		--cc \
		--exe \
		--build \
		--top-module bw_mult_tb \
		--Mdir $(BUILD_DIR) \
		-o out \
		$(BUILD_DIR)/sim.cpp \
		$(IN_FILE) \
		$(TB_FILE)

$(BUILD_DIR)/sim.cpp:
	mkdir -p $(@D)
	
	echo '#include "Vbw_mult_tb.h"' > $@
	echo '#include "verilated.h"' >> $@
	echo '#include "verilated_fst_c.h"' >> $@
	echo 'int main(int argc, char** argv) {' >> $@
	echo 'VerilatedContext* contextp = new VerilatedContext;' >> $@
	echo 'VerilatedFstC* tfp = nullptr;' >> $@
	echo 'Verilated::traceEverOn(true);' >> $@
	echo 'tfp = new VerilatedFstC;' >> $@
	echo 'contextp->commandArgs(argc, argv);' >> $@
	echo 'Vbw_mult_tb* top = new Vbw_mult_tb{contextp};' >> $@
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

