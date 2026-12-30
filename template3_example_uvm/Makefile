#=============================================================================
# Makefile - template3_example UVM verification (QuestaSim)
#
#   make compile                  compile only
#   make test TEST=<name> SEED=n  one test, batch mode
#   make gui  TEST=<name>         one test in the GUI, with waveforms
#   make regress [SEED=n]         all tests + merged coverage
#   make cov                      open the merged coverage
#   make clean / make fresh
#
# Needs: GNU make, and QuestaSim's tools on the PATH.
#=============================================================================

TEST  ?= template3_example_test_random
SEED  ?= 1

# All the tests executed by "make regress" - add new tests here
TESTS := template3_example_test_reg_access template3_example_test_random

VLIB   ?= vlib
VLOG   ?= vlog
VSIM   ?= vsim
VCOVER ?= vcover

TOP       := template3_example_tb_top
VLOG_OPTS := -sv -timescale 1ns/1ps
VSIM_OPTS  = -coverage -voptargs=+acc -sv_seed $(SEED)
INCDIRS   := +incdir+. +incdir+EXT +incdir+ENV +incdir+TEST +incdir+RBUS +incdir+RAL
INCDIRS   += +incdir+APB

# Add your RTL files here, e.g. DUT := rtl/top.sv rtl/fifo.sv
DUT :=

run_batch = $(VSIM) -c $(VSIM_OPTS) -l logs/$(1).log work.$(TOP) +UVM_TESTNAME=$(1) -do "coverage save -onexit logs/$(1).ucdb; run -all; quit -f"

.PHONY: help compile test gui regress cov clean fresh $(TESTS)
.NOTPARALLEL:

help:
	@echo "make compile                      compile only"
	@echo "make test TEST=<name> [SEED=n]    one test, batch mode"
	@echo "make gui  TEST=<name> [SEED=n]    one test, GUI + waves"
	@echo "make regress [SEED=n]             all tests, batch mode"
	@echo "make cov                          open merged coverage"
	@echo "make clean / make fresh"

logs:
	mkdir logs

work/_info:
	$(VLIB) work

compile: work/_info | logs
ifneq ($(strip $(DUT)),)
	$(VLOG) $(VLOG_OPTS) +cover=bcesft $(DUT) -l logs/compile_dut.log
endif
	$(VLOG) $(VLOG_OPTS) $(INCDIRS) $(TOP).sv -l logs/compile_tb.log

test: compile
	$(call run_batch,$(TEST))

$(TESTS): compile
	$(call run_batch,$@)

regress: $(TESTS)
	$(VCOVER) merge logs/merged.ucdb $(TESTS:%=logs/%.ucdb)

gui: compile
	$(VSIM) -gui -onfinish stop -uvmcontrol=all $(VSIM_OPTS) -l logs/$(TEST)_gui.log work.$(TOP) +UVM_TESTNAME=$(TEST) -do "add wave -r /$(TOP)/*; run -all"

cov:
	$(VSIM) -viewcov logs/merged.ucdb

clean:
	$(VSIM) -c -do "file delete -force work logs transcript vsim.wlf; quit -f"

fresh:
	$(MAKE) clean
	$(MAKE) regress
