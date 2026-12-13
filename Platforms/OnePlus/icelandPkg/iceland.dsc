##
#
#  Copyright (c) 2011 - 2022, ARM Limited. All rights reserved.
#  Copyright (c) 2014, Linaro Limited. All rights reserved.
#  Copyright (c) 2015 - 2020, Intel Corporation. All rights reserved.
#  Copyright (c) 2018, Bingxing Wang. All rights reserved.
#  Copyright (c) Microsoft Corporation.
#
#  SPDX-License-Identifier: BSD-2-Clause-Patent
#
##

################################################################################
#
# Defines Section - statements that will be processed to create a Makefile.
#
################################################################################
[Defines]
  PLATFORM_NAME                  = iceland
  PLATFORM_GUID                  = 7C1A2F4B-63E5-4E9A-9F2D-1A6C3B8E5D71
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION              = 0x00010005
  OUTPUT_DIRECTORY               = Build/icelandPkg
  SUPPORTED_ARCHITECTURES        = AARCH64
  BUILD_TARGETS                  = RELEASE|DEBUG
  SKUID_IDENTIFIER               = DEFAULT
  FLASH_DEFINITION               = icelandPkg/iceland.fdf
  USE_CUSTOM_DISPLAY_DRIVER      = 0

  #
  # 0 = SM8850-AC
  # 1 = SM8850-5-AC
  # 2 = SM8850-1-AD
  #
  SOC_TYPE                       = 0

!include KaanapaliPkg/KaanapaliPkg.dsc.inc

[PcdsFixedAtBuild]
  #
  # DDR Memory
  #
  gArmTokenSpaceGuid.PcdSystemMemoryBase|0x80000000

  #
  # UEFI Stack
  #
  gArmPlatformTokenSpaceGuid.PcdCPUCoresStackBase|0xC6E0D000
  gArmPlatformTokenSpaceGuid.PcdCPUCorePrimaryStackSize|0x40000

  #
  # SMBIOS
  #
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemManufacturer|"OnePlus"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemModel|"Pad 3 Pro"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"iceland"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"OPD2513"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"OPD2513"
  #
  # iceland = OnePlus Pad 3 Pro (OPD2513), SM8850P variant of the Kaanapali SoC.
  # NOTE: KaanapaliPkg only defines SM8850-AC / SM8850-5-AC / SM8850-1-AD via SOC_TYPE.
  #       SOC_TYPE=0 (SM8850-AC) is used as the starting point; verify against SM8850P PCDs.
  #
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosProcessorPartNumber|"SM8850P"

  #
  # Simple Frame Buffer
  #
  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferWidth|3392
  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferHeight|2400
  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferColorDepth|32
  # TODO(iceland): FD base/size come from Resources/Configs/iceland.toml (0xC6900000/0x300000, same as pma120/infiniti).
  # TODO(iceland): PcdCPUCoresStackBase 0xC6E0D000 stays below 4 GiB and is reachable on the 12 GB unit; verify in UEFI log.

  #
  # Platform PEI
  #
  gQcomPkgTokenSpaceGuid.PcdPlatformType|"LA"

[LibraryClasses]
  #
  # Memory Libraries
  #
  MemoryMapLib|icelandPkg/Library/MemoryMapLib/MemoryMapLib.inf

  #
  # QCOM Libraries
  #
  ConfigurationMapLib|icelandPkg/Library/ConfigurationMapLib/ConfigurationMapLib.inf

[Components]
  #
  # ACPI Tables
  #
  #iceland/AcpiTables.inf
