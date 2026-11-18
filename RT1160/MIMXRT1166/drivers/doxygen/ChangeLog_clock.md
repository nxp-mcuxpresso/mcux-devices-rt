# CLOCK

## [2.2.6]

- Bug Fixes
  - Replaced volatile compound assignments with explicit assignments to avoid IAR 10.10.1 Pe3012 while preserving existing register update behavior.

## [2.2.5]

- Bug Fixes
  - Fixed CLOCK_GetPllFreq() reporting a wrong AUDIO/VIDEO PLL frequency when the
    fractional numerator is negative. The 30-bit numerator is a two's complement
    number; it was read as unsigned and is now sign-extended.

## [2.2.4]

- Bug Fixes
  - Fixed CLOCK_SetClockOutput1/2 truncating a divider of 256 to divide-by-1. The
    uint8_t clock_root_config_t.div field dropped the value; the 32-bit divider is
    now written to the CCM CLOCK_ROOT DIV field directly (DIV = divider - 1), so a
    divider of 256 correctly yields divide-by-256.

## [2.2.3]

- Bug Fixes
  - Fixed CERT-C INT30-C unsigned-wrap MSG violations in clock root divider APIs.

## [2.2.2]

- Bug Fixes
  - Fixed CERT-C INT30-C unsigned-wrap and INT31-C narrowing-cast MSG violations in
    CLOCK_CalcPllSpreadSpectrum (uint64 widening + 16-bit mask), CLOCK_InitSysPll2 (bool ssEnable
    via ternary), CLOCK_GetPfdFreq (uint64 intermediate + 32-bit mask), CLOCK_OSC_SetOsc16MConfig
    (bool casts via ternary), CLOCK_OSC_SetLocked1MHzCount (signed int32 diff arithmetic),
    CLOCK_GetPllFreq (uint64 widening for ARM PLL postDiv/divSelect math), CLOCK_OSC_TrimOscRc400M
    (bool bypass via ternary), CLOCK_EnableUsbhs{0,1}PhyPllClock (uint16 multiplier mask), and in
    CLOCK_ControlGate / CLOCK_ROOT_ConfigSetPoint / CLOCK_SetClockOutput{1,2} on enum-to-uint and
    bool-to-uint casts.

## [2.2.1]

- Bug Fixes
  - Fixed logical issue in CLOCK_InitPfd() for PFD gate status check of PLL2/PLL3.

## [2.2.0]

- New Features
  - Added APIs to set/get CLKO1/O2.

## [2.1.6]

- Bug Fixes
  - Fix an issue in CLOCK_InitArmPll() of wrong bitmask used

## [2.1.5]

- Bug Fixes
  - Fix clock_pll_post_div_t value.

## [2.1.4]

- Improvements
  - Move s_clockSourceName array to c from header.

## [2.1.3]

- Improvements
  - Toggle hold_ring_off during arm pll initialization.

## [2.1.2]

- Bug Fixes
  - Fixed bug in XBARA_CLOCKS macro define.
  - Fixed bug in CLOCK_InitSysPll1() function.

## [2.1.1]

- Bug Fixes
  - Fixed bug in CLOCK_InitArmPll() function.
  - Fixed bug clock root divider set to cut off at 255.

## [2.1.0]

- New Features

  - Added CLOCK_DeinitPfd() function.

- Bug Fixes

  - Fixed violations of MISRA C-2012 rule 10.4.
  - Fixed bug in XBARA_CLOCKS macro define.

## [2.0.0]

- initial version.
