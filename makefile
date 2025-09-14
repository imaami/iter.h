# Build flag helper
override __prepend = override $1 := $(strip $(filter-out $($1),$2) $($1))
override prepend = $(eval $(call __prepend,$(strip $1),$(strip $2)))

# Output executable without leading dirname
override EXE := test

# Source files relative to source directory
override SRC := test.c

# Prepend default build flags to variables
$(call prepend,CPPFLAGS,-Wall -Wextra -Wpedantic)
$(call prepend,CFLAGS,-O2)

# Don't change anything below this comment

override OUT := $(if $O,$(O:/=),out)/
override DEP := $(SRC:%=$(OUT)%.d)
override OBJ := $(SRC:%=$(OUT)%.o)

.PHONY: $(EXE) clean run-test
$(EXE): $(OUT)$(EXE)
clean:; $(RM) $(OUT)$(EXE) $(OBJ)
run-test: | $(OUT)$(EXE); $|

$(OUT)$(EXE) $(OBJ): | $(OUT)

$(OUT)$(EXE): $(OBJ)
	$(CC) $(CPPFLAGS) $(CFLAGS) -MMD -o $@ $^

$(OUT)%.c.o: %.c
	$(CC) $(CPPFLAGS) $(CFLAGS) -MMD -c -o $@ $<

$(OUT):; mkdir -p $@

-include $(DEP)
