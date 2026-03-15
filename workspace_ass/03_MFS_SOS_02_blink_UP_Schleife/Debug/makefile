################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (9-2020-q2-update)
################################################################################

-include ../makefile.init

RM := rm -rf

# All of the sources participating in the build are defined here
-include sources.mk
-include Drivers/STM32L1xx_HAL_Driver/Src/subdir.mk
-include Core/Startup/subdir.mk
-include Core/Src/subdir.mk
-include subdir.mk
-include objects.mk

ifneq ($(MAKECMDGOALS),clean)
ifneq ($(strip $(S_DEPS)),)
-include $(S_DEPS)
endif
ifneq ($(strip $(S_UPPER_DEPS)),)
-include $(S_UPPER_DEPS)
endif
ifneq ($(strip $(C_DEPS)),)
-include $(C_DEPS)
endif
endif

-include ../makefile.defs

OPTIONAL_TOOL_DEPS := \
$(wildcard ../makefile.defs) \
$(wildcard ../makefile.init) \
$(wildcard ../makefile.targets) \


BUILD_ARTIFACT_NAME := 03_MFS_SOS_02_blink_UP_Schleife
BUILD_ARTIFACT_EXTENSION := elf
BUILD_ARTIFACT_PREFIX :=
BUILD_ARTIFACT := $(BUILD_ARTIFACT_PREFIX)$(BUILD_ARTIFACT_NAME)$(if $(BUILD_ARTIFACT_EXTENSION),.$(BUILD_ARTIFACT_EXTENSION),)

# Add inputs and outputs from these tool invocations to the build variables 
EXECUTABLES += \
03_MFS_SOS_02_blink_UP_Schleife.elf \

SIZE_OUTPUT += \
default.size.stdout \

OBJDUMP_LIST += \
03_MFS_SOS_02_blink_UP_Schleife.list \

OBJCOPY_BIN += \
03_MFS_SOS_02_blink_UP_Schleife.bin \


# All Target
all: main-build

# Main-build Target
main-build: 03_MFS_SOS_02_blink_UP_Schleife.elf secondary-outputs

# Tool invocations
03_MFS_SOS_02_blink_UP_Schleife.elf: $(OBJS) $(USER_OBJS) C:\Users\birgi\Documents\01_Data\00_Schuljahr_2223\2223_TGIE_Hardware\TI_II\020_Mikrocontroller_Programmierung\vorlage\workspace_ass\03_MFS_SOS_02_blink_UP_Schleife\STM32L152RETX_FLASH.ld makefile objects.list $(OPTIONAL_TOOL_DEPS)
	arm-none-eabi-gcc -o "03_MFS_SOS_02_blink_UP_Schleife.elf" @"objects.list" $(USER_OBJS) $(LIBS) -mcpu=cortex-m3 -T"C:\Users\birgi\Documents\01_Data\00_Schuljahr_2223\2223_TGIE_Hardware\TI_II\020_Mikrocontroller_Programmierung\vorlage\workspace_ass\03_MFS_SOS_02_blink_UP_Schleife\STM32L152RETX_FLASH.ld" --specs=nosys.specs -Wl,-Map="03_MFS_SOS_02_blink_UP_Schleife.map" -Wl,--gc-sections -static --specs=nano.specs -mfloat-abi=soft -mthumb -Wl,--start-group -lc -lm -Wl,--end-group
	@echo 'Finished building target: $@'
	@echo ' '

default.size.stdout: $(EXECUTABLES) makefile objects.list $(OPTIONAL_TOOL_DEPS)
	arm-none-eabi-size  $(EXECUTABLES)
	@echo 'Finished building: $@'
	@echo ' '

03_MFS_SOS_02_blink_UP_Schleife.list: $(EXECUTABLES) makefile objects.list $(OPTIONAL_TOOL_DEPS)
	arm-none-eabi-objdump -h -S $(EXECUTABLES) > "03_MFS_SOS_02_blink_UP_Schleife.list"
	@echo 'Finished building: $@'
	@echo ' '

03_MFS_SOS_02_blink_UP_Schleife.bin: $(EXECUTABLES) makefile objects.list $(OPTIONAL_TOOL_DEPS)
	arm-none-eabi-objcopy  -O binary $(EXECUTABLES) "03_MFS_SOS_02_blink_UP_Schleife.bin"
	@echo 'Finished building: $@'
	@echo ' '

# Other Targets
clean:
	-$(RM) $(SIZE_OUTPUT)$(OBJDUMP_LIST)$(EXECUTABLES)$(OBJS)$(S_DEPS)$(S_UPPER_DEPS)$(C_DEPS)$(OBJCOPY_BIN) 03_MFS_SOS_02_blink_UP_Schleife.elf
	-@echo ' '

secondary-outputs: $(SIZE_OUTPUT) $(OBJDUMP_LIST) $(OBJCOPY_BIN)

fail-specified-linker-script-missing:
	@echo 'Error: Cannot find the specified linker script. Check the linker settings in the build configuration.'
	@exit 2

warn-no-linker-script-specified:
	@echo 'Warning: No linker script specified. Check the linker settings in the build configuration.'

.PHONY: all clean dependents fail-specified-linker-script-missing warn-no-linker-script-specified

-include ../makefile.targets
