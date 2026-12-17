# RIFQEN LABS - SoC build
#
# Layout:
#   main.v     top-level
#   cpu/       CPU RTL
#   gpu/       GPU RTL
#   common/    shared RTL (bus, memory, packages, ...)
#   verify/    testbenches
#   builds/    all generated output
#
# Usage:
#   make lint                 lint the design with Verilator
#   make sim TB=tb_main       build and run verify/tb_main.v (Verilator >= 5)
#   make iverilog TB=tb_main  build and run with Icarus Verilog instead
#   make wave                 open the VCD in GTKWave
#   make clean

TOP     ?= main
TB      ?= tb_main

BUILD   := builds
SRC_DIRS := cpu gpu common
INC     := $(addprefix -I,$(SRC_DIRS) .)

# Package files must be compiled first, so put common/*pkg* ahead of the rest.
PKG_SRCS := $(sort $(wildcard common/*pkg*.sv common/*pkg*.v))
ALL_RTL  := $(foreach d,$(SRC_DIRS),$(wildcard $(d)/*.v $(d)/*.sv))
RTL      := $(PKG_SRCS) $(filter-out $(PKG_SRCS),$(ALL_RTL)) main.v
TB_SRC   := $(firstword $(wildcard verify/$(TB).v verify/$(TB).sv))

VERILATOR ?= verilator
IVERILOG  ?= iverilog
VVP       ?= vvp

VFLAGS_LINT := --lint-only -Wall --top-module $(TOP) $(INC)
VFLAGS_SIM  := --binary --timing --trace -Wno-fatal --top-module $(TB) \
               --Mdir $(BUILD)/obj_$(TB) -o V$(TB) $(INC) -Iverify

.PHONY: all lint sim iverilog wave clean dirs info

all: lint

dirs:
	@mkdir -p $(BUILD)

info:
	@echo "TOP      = $(TOP)"
	@echo "TB       = $(TB_SRC)"
	@echo "RTL files:"; for f in $(RTL); do echo "  $$f"; done

lint: dirs
	$(VERILATOR) $(VFLAGS_LINT) $(RTL)

sim: dirs
	@test -n "$(TB_SRC)" || { echo "No testbench verify/$(TB).v found"; exit 1; }
	$(VERILATOR) $(VFLAGS_SIM) $(RTL) $(TB_SRC)
	cd $(BUILD) && clear && ./obj_$(TB)/V$(TB)

iverilog: dirs
	@test -n "$(TB_SRC)" || { echo "No testbench verify/$(TB).v found"; exit 1; }
	$(IVERILOG) -g2012 -o $(BUILD)/$(TB).vvp $(INC) -Iverify $(RTL) $(TB_SRC)
	cd $(BUILD) && clear && $(VVP) $(TB).vvp

wave:
	gtkwave $(BUILD)/*.vcd &

clean:
	rm -rf $(BUILD)