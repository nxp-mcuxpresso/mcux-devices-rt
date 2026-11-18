# CLOCK

## [1.3.2]

- Bug Fixes
  - Replaced volatile compound assignments with explicit assignments to avoid IAR 10.10.1 Pe3012 while preserving existing register update behavior.

## [1.3.1]
- Improvements
  - Removed CGUANA_FsmOn and CGUANA_FsmOff functions, use POWER_EnableRunClockSource and POWER_DisableRunClockSource instead.
  - Adding DIVIDER_PRESENT check for clock root DIV configuration
  - Removing STARTING_MODE related code which is no longer supported by HW
  - Removing unsupported clock root definitions

## [1.3.0]
- New Features
  - Add CLOCK_IsFroTunerLocked() to poll FRO tuner lock status (CGUAD_FROTUNER_CTRL_STS).
  - Add CLOCK_EnableFroTunerLockedIrq() and CLOCK_DisableFroTunerLockedIrq() to control
    the FROTUNER_FROxxM_LOCKED_IRQ interrupt enable in CGUAD_IRQ_EN.
  - Add CLOCK_GetFroTunerLockedIrqFlag() and CLOCK_ClearFroTunerLockedIrqFlag() to read
    and clear the sticky lock flag in CGUAD_IRQ_FLAG / CGUAD_IRQ_FLAG_CLEAR.
  - Remove depreciated FRO192M/FRO12M configuration paramters

## [1.2.0]
- New Features
  - Add clock_cguana_sxosc_gm_t enum for SXOSC GM selection.
  - Enhance kCLOCK_SRC_SXOSC clock freq calculation considering the DIV2_EN bit setting.
  - CLOCK_InitFro192M / CLOCK_InitFro12M: remove hidden register write.
  - Update modeSel enum comment to match reference manual description.

## [1.1.0]
- New Features
  - Add CLOCK_MeasureRootClockFreq() to measure the real root clock frequency.
  - Add CLOCK_MeasureClockSrcFreq() to measure the real clock source frequency.

## [1.0.0]

- Initial version.
