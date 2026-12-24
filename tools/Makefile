# Compiler settings
CC = gcc
CC_WIN = x86_64-w64-mingw32-gcc
CFLAGS = -g -Wall
LIBS =
LIBS_WIN =

# Source and object files
OBJS = asm.o util.o main.o
SIM_OBJS = sim.o util.o io.o

# Output directories
BUILDDIR = build
OBJDIR = $(BUILDDIR)/obj

# Default target: Linux assembler and simulator
all: linux

linux: $(BUILDDIR)/asm $(BUILDDIR)/sim

windows: $(BUILDDIR)/asm.exe $(BUILDDIR)/sim.exe

$(BUILDDIR)/asm: $(addprefix $(OBJDIR)/, $(OBJS)) | $(BUILDDIR)
	$(CC) $(CFLAGS) -o $@ $^ $(LIBS)

$(BUILDDIR)/sim: $(addprefix $(OBJDIR)/, $(SIM_OBJS)) | $(BUILDDIR)
	$(CC) $(CFLAGS) -o $@ $^ $(LIBS)

$(BUILDDIR)/asm.exe: $(addprefix $(OBJDIR)/win_, $(OBJS)) | $(BUILDDIR)
	$(CC_WIN) $(CFLAGS) -o $@ $^ $(LIBS_WIN)

$(BUILDDIR)/sim.exe: $(addprefix $(OBJDIR)/win_, $(SIM_OBJS)) | $(BUILDDIR)
	$(CC_WIN) $(CFLAGS) -o $@ $^ $(LIBS_WIN)

$(BUILDDIR) $(OBJDIR):
	mkdir -p $@

# Compile source files for Linux
$(OBJDIR)/%.o: %.c | $(OBJDIR)
	$(CC) -c $(CFLAGS) $< -o $@
	@$(CC) -MM $(CFLAGS) $< > $(OBJDIR)/$*.d
	@sed -e 's|.*:|$(OBJDIR)/$*.o:|' < $(OBJDIR)/$*.d > $(OBJDIR)/$*.d.tmp
	@sed -e 's/.*://' -e 's/\\$$//' < $(OBJDIR)/$*.d | fmt -1 | sed -e 's/^ *//' -e 's/$$/:/' >> $(OBJDIR)/$*.d.tmp
	@mv -f $(OBJDIR)/$*.d.tmp $(OBJDIR)/$*.d
	@rm -f $(OBJDIR)/$*.d

# Compile source files for Windows
$(OBJDIR)/win_%.o: %.c | $(OBJDIR)
	$(CC_WIN) -c $(CFLAGS) $< -o $@
	@$(CC_WIN) -MM $(CFLAGS) $< > $(OBJDIR)/win_$*.d
	@sed -e 's|.*:|$(OBJDIR)/win_$*.o:|' < $(OBJDIR)/win_$*.d > $(OBJDIR)/win_$*.d.tmp
	@sed -e 's/.*://' -e 's/\\$$//' < $(OBJDIR)/win_$*.d | fmt -1 | sed -e 's/^ *//' -e 's/$$/:/' >> $(OBJDIR)/win_$*.d.tmp
	@mv -f $(OBJDIR)/win_$*.d.tmp $(OBJDIR)/win_$*.d
	@rm -f $(OBJDIR)/win_$*.d

clean:
	/bin/rm -rf $(BUILDDIR)

-include $(addprefix $(OBJDIR)/, $(OBJS:.o=.d))
-include $(addprefix $(OBJDIR)/win_, $(OBJS:.o=.d))
-include $(addprefix $(OBJDIR)/, $(SIM_OBJS:.o=.d))
-include $(addprefix $(OBJDIR)/win_, $(SIM_OBJS:.o=.d))
