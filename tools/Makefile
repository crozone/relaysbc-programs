# Compiler settings
CC_LINUX = gcc
CC_WIN = x86_64-w64-mingw32-gcc
CFLAGS = -g -Wall
LIBS_LINUX =
LIBS_WIN = -lws2_32  # For Windows, if needed (e.g., for socket functions)

# Source and object files
OBJS = asm.o util.o main.o
SIM_OBJS = sim.o util.o io.o

# Output directory
BUILD_DIR = ./build/tools

# Default target: build both Linux and Windows binaries
all: linux windows

# Linux binaries
linux: $(BUILD_DIR)/asm $(BUILD_DIR)/sim

$(BUILD_DIR)/asm: $(addprefix $(BUILD_DIR)/, $(OBJS))
	@mkdir -p $(BUILD_DIR)
	$(CC_LINUX) $(CFLAGS) -o $@ $^ $(LIBS_LINUX)

$(BUILD_DIR)/sim: $(addprefix $(BUILD_DIR)/, $(SIM_OBJS))
	@mkdir -p $(BUILD_DIR)
	$(CC_LINUX) $(CFLAGS) -o $@ $^ $(LIBS_LINUX)

# Windows binaries
windows: $(BUILD_DIR)/asm.exe $(BUILD_DIR)/sim.exe

$(BUILD_DIR)/asm.exe: $(addprefix $(BUILD_DIR)/win_, $(OBJS))
	@mkdir -p $(BUILD_DIR)
	$(CC_WIN) $(CFLAGS) -o $@ $^ $(LIBS_WIN)

$(BUILD_DIR)/sim.exe: $(addprefix $(BUILD_DIR)/win_, $(SIM_OBJS))
	@mkdir -p $(BUILD_DIR)
	$(CC_WIN) $(CFLAGS) -o $@ $^ $(LIBS_WIN)

# Compile source files for Linux
$(BUILD_DIR)/%.o: %.c
	@mkdir -p $(BUILD_DIR)
	$(CC_LINUX) -c $(CFLAGS) $< -o $@
	@$(CC_LINUX) -MM $(CFLAGS) $< > $(BUILD_DIR)/$*.d
	@sed -e 's|.*:|$(BUILD_DIR)/$*.o:|' < $(BUILD_DIR)/$*.d > $(BUILD_DIR)/$*.d.tmp
	@sed -e 's/.*://' -e 's/\\$$//' < $(BUILD_DIR)/$*.d | fmt -1 | sed -e 's/^ *//' -e 's/$$/:/' >> $(BUILD_DIR)/$*.d.tmp
	@mv -f $(BUILD_DIR)/$*.d.tmp $(BUILD_DIR)/$*.d
	@rm -f $(BUILD_DIR)/$*.d

# Compile source files for Windows
$(BUILD_DIR)/win_%.o: %.c
	@mkdir -p $(BUILD_DIR)
	$(CC_WIN) -c $(CFLAGS) $< -o $@
	@$(CC_WIN) -MM $(CFLAGS) $< > $(BUILD_DIR)/win_$*.d
	@sed -e 's|.*:|$(BUILD_DIR)/win_$*.o:|' < $(BUILD_DIR)/win_$*.d > $(BUILD_DIR)/win_$*.d.tmp
	@sed -e 's/.*://' -e 's/\\$$//' < $(BUILD_DIR)/win_$*.d | fmt -1 | sed -e 's/^ *//' -e 's/$$/:/' >> $(BUILD_DIR)/win_$*.d.tmp
	@mv -f $(BUILD_DIR)/win_$*.d.tmp $(BUILD_DIR)/win_$*.d
	@rm -f $(BUILD_DIR)/win_$*.d

# Clean up
clean:
	/bin/rm -rf $(BUILD_DIR)

# Include dependency files
-include $(addprefix $(BUILD_DIR)/, $(OBJS:.o=.d))
-include $(addprefix $(BUILD_DIR)/win_, $(OBJS:.o=.d))
-include $(addprefix $(BUILD_DIR)/, $(SIM_OBJS:.o=.d))
-include $(addprefix $(BUILD_DIR)/win_, $(SIM_OBJS:.o=.d))