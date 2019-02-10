# =====================================================================
# RISC-V Scalar Cryptography Verification Makefile
# RTL Path (Pure Test Body -> Hex) & Spike Path (Wrapper + GPR -> ELF)
# =====================================================================

# Server Toolchain Paths
RISCV_TOOLCHAIN = /home/vv2trainee19/riscv-toolchain
RISCV_PREFIX    = $(RISCV_TOOLCHAIN)/bin/riscv32-unknown-elf

CC      = $(RISCV_PREFIX)-gcc
CC_ENV = env LD_LIBRARY_PATH=/home/vv2trainee19/gcc-10/lib64:/home/vv2trainee19/boost-local/lib:$$LD_LIBRARY_PATH
OBJCOPY = $(RISCV_PREFIX)-objcopy
OBJDUMP = $(RISCV_PREFIX)-objdump
PYTHON  = python3
export LD_LIBRARY_PATH := /home/vv2trainee19/gcc-10/lib64:/home/vv2trainee19/toolchain-deps/install/lib:$(LD_LIBRARY_PATH)

# Server Spike Paths & Environment
SPIKE_HOME = /home/vv2trainee19/riscv-spike-new/install
SPIKE      = $(SPIKE_HOME)/bin/spike
BOOST_LIB  = /home/vv2trainee19/boost-local/lib
GCC10_LIB  = /home/vv2trainee19/gcc-10/lib64
SPIKE_ENV  = env LD_LIBRARY_PATH=$(BOOST_LIB):$(GCC10_LIB):$(SPIKE_HOME)/lib:$$LD_LIBRARY_PATH

# --- Tcl Randomized Crypto Regression Settings ---
TCLSH      ?= tclsh
NUM_TESTS  ?= 5
NUM_INSTS  ?= 30
BASE_SEED  ?= 1000
CHAIN_PROB ?= 40
GEN_TCL = $(DIR_SCRIPTS)/inst_gen.tcl
REG_TAG    := $(shell date +%Y%m%d_%H%M%S)
REG_DIR     = $(ROOT_DIR)/VERIF/reports/latest_regression
REG_REPORT  = $(REG_DIR)/regression_summary.txt

ARCH_FLAGS = -march=rv32im_zbkb_zbkc_zkne_zknh -mabi=ilp32
CFLAGS     = $(ARCH_FLAGS) -nostdlib -nodefaultlibs -L/home/vv2trainee19/gcc-10/lib64 -Wl,-rpath,/home/vv2trainee19/gcc-10/lib64

ROOT_DIR    = /home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif
DIR_TESTS   = $(ROOT_DIR)/VERIF/tests
DIR_SCRIPTS = $(ROOT_DIR)/VERIF/scripts
DIR_BUILD   = $(ROOT_DIR)/VERIF/build
DIR_MEM     = $(ROOT_DIR)/CRYPTO_CORE/MEMORY

# ==============================================================================
# RTL Simulation Configuration
# ==============================================================================
SIM_DIR      := VERIF/sim_out
SIM_MEM_DIR  := VERIF/MEMORY
CORE_MEM_DIR := CRYPTO_CORE/MEMORY
RTL_FLIST    := ../rtl/file_list.f
TB_FILES     := ../tb/crypto_tracer.v ../tb/crypto_top_tb.v
TB_TOP       := tb_top
RTL_LOG      := VERIF/build/rtl_trace.log

TEST ?= crypto_body

.PHONY: all clean compile bin hex gpr_inc elf spike mem_sync rtl_sim clean_sim verify check

# Default 'make' builds both the RTL hex memories and the Spike ELF
all: hex elf

# =====================================================================
# STEP-BY-STEP TARGETS
# =====================================================================

compile: $(DIR_BUILD)/$(TEST).o
bin:     $(DIR_BUILD)/$(TEST).bin
hex:     $(DIR_MEM)/.$(TEST).hex_stamp
gpr_inc: $(DIR_BUILD)/gpr_init.inc
elf:     $(DIR_BUILD)/$(TEST)_spike.elf

spike: $(DIR_BUILD)/$(TEST)_spike.elf
	@echo "[SPIKE]   Running golden reference simulation on: $(TEST)_spike.elf"
	@$(SPIKE_ENV) $(SPIKE) -l --log-commits --isa=RV32I_ZK $< 2> $(DIR_BUILD)/$(TEST)_spike.log
	@echo "[SUCCESS] Spike commit log saved -> $(DIR_BUILD)/$(TEST)_spike.log"

# =====================================================================
# 1. RTL PATH RECIPES (Pure Test Body -> Hex Memories)
# =====================================================================

$(DIR_BUILD)/%.o: $(DIR_TESTS)/%.S
	@mkdir -p $(DIR_BUILD)
	@echo "[CC-RTL]  Compiling pure test body: $(TEST).S"
	@$(CC) $(CFLAGS) -c $< -o $@

$(DIR_BUILD)/%.bin: $(DIR_BUILD)/%.o
	@echo "[OBJCOPY] Extracting raw text binary for RTL..."
	@$(OBJCOPY) -O binary --only-section=.text $< $@

$(DIR_MEM)/.$(TEST).hex_stamp: $(DIR_BUILD)/$(TEST).bin
	@mkdir -p $(DIR_MEM)
	@echo "[PYTHON]  Splitting binary into timestamped RTL hex memories..."
	@$(PYTHON) $(DIR_SCRIPTS)/bin2bytehex.py $< $(DIR_MEM)
	@touch $@

# =====================================================================
# 2. SPIKE PATH RECIPES (gpr.hex + Wrapper + Test + Linker -> ELF)
# =====================================================================

$(DIR_BUILD)/gpr_init.inc: $(DIR_MEM)/gpr.hex
	@mkdir -p $(DIR_BUILD)
	@echo "[PYTHON]  Generating gpr_init.inc from gpr.hex..."
	@$(PYTHON) $(DIR_SCRIPTS)/gpr2inc.py $< $@

$(DIR_BUILD)/%_spike.elf: $(DIR_TESTS)/spike_wrapper.S $(DIR_TESTS)/%.S $(DIR_BUILD)/gpr_init.inc $(DIR_TESTS)/linker.ld
	@mkdir -p $(DIR_BUILD)
	@echo "[CC-SPK]  Building wrapped Spike ELF: $*_spike.elf"
	@$(CC) $(CFLAGS) -DTEST_BODY_INC=\"$(DIR_TESTS)/$*.S\" -I $(DIR_TESTS) -I $(DIR_BUILD) -T $(DIR_TESTS)/linker.ld $< -o $@

clean:
	@echo "[CLEAN]   Removing build files..."
	@rm -rf $(DIR_BUILD) $(DIR_MEM)/.*.hex_stamp

# ==============================================================================
# RTL Simulation Target (Cadence Xcelium)
# ==============================================================================

# 1. Sync active instruction hex files & baseline memories into VERIF/MEMORY
#mem_sync: hex
#	@echo "[MAKE] Syncing active hex files to $(SIM_MEM_DIR)..."
#	@mkdir -p $(SIM_MEM_DIR) $(SIM_DIR) VERIF/build
#	@cp -f $(CORE_MEM_DIR)/current/byte_*.hex $(SIM_MEM_DIR)/
#	@cp -f $(CORE_MEM_DIR)/gpr.hex $(SIM_MEM_DIR)/
#	@cp -f $(CORE_MEM_DIR)/data_memory.hex $(SIM_MEM_DIR)/
mem_sync: hex
	@echo "[MAKE] Syncing active hex files to $(SIM_MEM_DIR)..."
	@mkdir -p $(SIM_MEM_DIR) $(SIM_DIR) VERIF/build
	@cp -f $(CORE_MEM_DIR)/current/byte_0.hex $(SIM_MEM_DIR)/inst0.hex
	@cp -f $(CORE_MEM_DIR)/current/byte_1.hex $(SIM_MEM_DIR)/inst1.hex
	@cp -f $(CORE_MEM_DIR)/current/byte_2.hex $(SIM_MEM_DIR)/inst2.hex
	@cp -f $(CORE_MEM_DIR)/current/byte_3.hex $(SIM_MEM_DIR)/inst3.hex
	@cp -f $(CORE_MEM_DIR)/gpr.hex $(SIM_MEM_DIR)/gpr_spike.hex
	@cp -f $(CORE_MEM_DIR)/data_memory.hex $(SIM_MEM_DIR)/


# 2. Run batch simulation using Cadence Xcelium
rtl_sim: mem_sync
	@echo "[MAKE] Running Cadence Xcelium simulation..."
	@cd $(SIM_DIR) && irun -64bit -sv -timescale 1ns/1ps -define HEX_DIR=\"../MEMORY\" -f $(RTL_FLIST) $(TB_FILES) -top $(TB_TOP)
	@echo "[SUCCESS] RTL Trace generated at $(RTL_LOG)"

# 3. Clean simulation artifacts
clean_sim:
	@rm -rf $(SIM_DIR) $(SIM_MEM_DIR) xcelium.d irun.history irun.log
	@echo "[CLEAN] Removed simulation directories and logs."
# ==============================================================================
# Golden Comparison Targets
# ==============================================================================
SPIKE_LOG   := $(DIR_BUILD)/$(TEST)_spike.log
TEST_BIN    := $(DIR_BUILD)/$(TEST).bin
REPORTS_DIR := $(ROOT_DIR)/VERIF/reports

verify: spike rtl_sim
	@echo "[MAKE] Comparing RTL trace against Spike Golden Model..."
	@$(PYTHON) $(DIR_SCRIPTS)/compare.py $(SPIKE_LOG) $(RTL_LOG) $(TEST_BIN) $(REPORTS_DIR)

check: verify



.PHONY: clean_regress gen_batch regress

clean_regress:
	@echo "[CLEAN]   Wiping previous regression tests, reports, build, and sim files..."
	@rm -rf $(REPORTS_DIR)/* $(DIR_TESTS)/rand_test_*.S $(DIR_BUILD) $(SIM_DIR) $(SIM_MEM_DIR) $(DIR_MEM)/.*.hex_stamp xcelium.d irun.history irun.log

gen_batch: clean_regress
	@mkdir -p $(DIR_TESTS)
	@sh -c ' \
		idx=0; \
		while [ "$$idx" -lt "$(NUM_TESTS)" ]; do \
			out_s="$(DIR_TESTS)/rand_test_$${idx}.S"; \
			$(TCLSH) $(GEN_TCL) "$$out_s" $(NUM_INSTS) $(BASE_SEED) "$$idx" $(CHAIN_PROB); \
			idx=$$((idx + 1)); \
		done \
	'

regress: gen_batch
	@mkdir -p $(REG_DIR)
	@sh -c ' \
		{ \
			echo "=========================================================="; \
			echo "RISC-V Crypto Regression Summary (NUM_TESTS=$(NUM_TESTS), INSTS=$(NUM_INSTS))"; \
			echo "=========================================================="; \
			pass_cnt=0; fail_cnt=0; idx=0; \
			while [ "$$idx" -lt "$(NUM_TESTS)" ]; do \
				tname="rand_test_$${idx}"; \
				tlog="$(REG_DIR)/$${tname}.log"; \
				seed_val=$$(( $(BASE_SEED) + idx )); \
				if $(MAKE) --no-print-directory clean_sim verify TEST="$$tname" > "$$tlog" 2>&1; then \
					echo "[PASS] $$tname (seed=$$seed_val)"; \
					pass_cnt=$$((pass_cnt + 1)); \
				else \
					echo "[FAIL] $$tname (seed=$$seed_val) -> see $$tlog"; \
					fail_cnt=$$((fail_cnt + 1)); \
				fi; \
				idx=$$((idx + 1)); \
			done; \
			echo "----------------------------------------------------------"; \
			echo "TOTAL: $(NUM_TESTS) | PASSED: $$pass_cnt | FAILED: $$fail_cnt"; \
			echo "Report saved to: $(REG_REPORT)"; \
		} | tee "$(REG_REPORT)" \
	'
