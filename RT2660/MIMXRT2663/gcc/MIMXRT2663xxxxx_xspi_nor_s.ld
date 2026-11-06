/*
** ###################################################################
**     Processors:          MIMXRT2663AHP8A_cm85
**                          MIMXRT2663AVV8A_cm85
**                          MIMXRT2663CHPAA_cm85
**                          MIMXRT2663CVVAA_cm85
**                          MIMXRT2663DHPAA_cm85
**                          MIMXRT2663DVVAA_cm85
**                          MIMXRT2663XHP8A_cm85
**                          MIMXRT2663XHPAA_cm85
**                          MIMXRT2663XVV8A_cm85
**                          MIMXRT2663XVVAA_cm85
**
**     Compiler:            GNU C Compiler
**     Reference manual:    iMXRT2660RM Rev.1, 10/2026
**     Version:             rev. 1.0, 2026-11-02
**     Build:               b261103
**
**     Abstract:
**         Linker file for the GNU C Compiler
**
**     Copyright 2016 Freescale Semiconductor, Inc.
**     Copyright 2016-2026 NXP
**     SPDX-License-Identifier: BSD-3-Clause
**
**     http:                 www.nxp.com
**     mail:                 support@nxp.com
**
** ###################################################################
*/

ENTRY(Reset_Handler)

/* ========================== Hardware addresses ========================== */
/* ======================================================================== */
m_flash_s_size         = 0x00400000;
m_flash_ns_size        = 0x00400000;
m_itcm_s_size          = 0x00020000;
m_itcm_ns_size         = 0x00020000;
m_dtcm_s_size          = 0x00020000;
m_dtcm_ns_size         = 0x00020000;
m_sram_s_size          = 0x00060000;  /* SRAM0 256 KB: secure. SRAM1 + SRAM2 (512 KB) belong to the non-secure image */
m_sram_ns_size         = 0x00060000;

m_flash_start          = 0x70000000;
m_flash_size           = m_flash_s_size;
m_itcm_start           = 0x10000000;
m_itcm_size            = m_itcm_s_size;
m_dtcm_start           = 0x30000000;
m_dtcm_size            = m_dtcm_s_size;
m_sram_start           = 0x32000000;
m_sram_size            = m_sram_s_size;
m_veneer_size          = 0x00001000;  /* NSC veneer table, 4 KB aligned */

/*
** The veneers live at the top of the SECURE ITCM half (0x10000000 + 128 KB - 4 KB),
** loaded from Flash and copied to the ITCM by the startup code.
*/
m_veneer_start         = m_itcm_start + m_itcm_s_size - m_veneer_size;

/* ========================== Offsets and sizes =========================== */
/* ======================================================================== */
m_fcb_offset           = 0x400;
m_fcb_size             = 0x300;
m_xmcd_offset          = 0xA00;
m_xmcd_size            = 0x300;
m_container_offset     = 0x1000;
m_container_size       = 0x9000;
m_vector_table_size    = 0x600;
m_app_image_offset     = 0xC000;
m_ncache_alloc_size    = 0x20000;
m_dataext_alloc_size   = 0x10000;   /* opt-in overflow area at the start of SRAM0 */
m_heap_offset          = 0x10000;   /* heap sits between DATAEXT and NCACHE */

/* ====================== Region start/end addresses ====================== */
/* ======================================================================== */
m_fcb_start            = m_flash_start + m_fcb_offset;
m_xmcd_start           = m_flash_start + m_xmcd_offset;
m_container_start      = m_flash_start + m_container_offset;
m_text_start           = m_flash_start + m_app_image_offset;
m_text_size            = m_flash_s_size - m_app_image_offset - 1;
m_ncache_start         = m_sram_start + m_sram_size - m_ncache_alloc_size;
m_dataext_start        = m_sram_start;
m_dataext_size         = m_dataext_alloc_size;

_size_cstack_          = DEFINED(__stack_size__) ? __stack_size__ : 0x1000;
_size_heap_            = DEFINED(__heap_size__)  ? __heap_size__  : 0x1000;
m_rvt_offset           = DEFINED(__ram_vector_table__) ? m_vector_table_size : 0;

m_stack_start          = m_dtcm_start + m_dtcm_size - _size_cstack_;
m_stack_size           = _size_cstack_;
m_heap_size            = _size_heap_;
m_heap_start           = DEFINED(__heap_noncacheable__)
                         ? (m_ncache_start + m_ncache_alloc_size - _size_heap_)
                         : (m_sram_start + m_heap_offset);
m_ncache_size          = m_ncache_alloc_size
                         - (DEFINED(__heap_noncacheable__) ? _size_heap_ : 0);

m_qacode_start         = m_itcm_start + m_rvt_offset;
m_qacode_size          = m_itcm_size - m_rvt_offset - m_veneer_size;
m_qadata_start         = m_dtcm_start;
m_qadata_size          = m_dtcm_size - _size_cstack_;

/* ================ Target specific CODE / DATA addresses ================= */
/* ======================================================================== */
m_code_start           = m_text_start + m_vector_table_size;
m_code_size            = m_text_size - m_vector_table_size;
m_data_start           = m_dtcm_start;
m_data_size            = m_dtcm_size - _size_cstack_;

/* ====================== Provided symbol fallbacks ======================= */
/* ======================================================================== */
/* .text executes from Flash, so __TEXT_ROM / __text_start__ / __text_end__ stay 0 and the startup
   copy of .text is a no-op. */
PROVIDE(__text_root_start__ = 0);
PROVIDE(__text_root_end__   = 0);
PROVIDE(__TEXT_ROM          = 0);
PROVIDE(__VENEER_ROM        = 0);
PROVIDE(__text_start__      = 0);
PROVIDE(__text_end__        = 0);

/* ============================ Memory regions ============================ */
/* ======================================================================== */
MEMORY
{
  m_fcb_data       (RX) : ORIGIN = m_fcb_start,        LENGTH = m_fcb_size
  m_xmcd_data      (RX) : ORIGIN = m_xmcd_start,       LENGTH = m_xmcd_size
  m_container_data (RX) : ORIGIN = m_container_start,  LENGTH = m_container_size
  m_interrupts     (RX) : ORIGIN = m_text_start,                       LENGTH = m_vector_table_size
  m_text           (RX) : ORIGIN = m_text_start + m_vector_table_size, LENGTH = m_text_size - m_vector_table_size
  m_veneer_table   (RX) : ORIGIN = m_veneer_start,                     LENGTH = m_veneer_size
  m_rvt            (RX) : ORIGIN = m_itcm_start,                       LENGTH = m_rvt_offset
  m_qacode         (RWX): ORIGIN = m_qacode_start,                     LENGTH = m_qacode_size
  m_data           (RW) : ORIGIN = m_data_start,                       LENGTH = m_data_size
  m_ncache         (RW) : ORIGIN = m_ncache_start,                     LENGTH = m_ncache_size
  m_heap           (RW) : ORIGIN = m_heap_start,                       LENGTH = m_heap_size
  m_stack          (RW) : ORIGIN = m_stack_start,                      LENGTH = m_stack_size
  m_dataext        (RW) : ORIGIN = m_dataext_start,                    LENGTH = m_dataext_size
}

REGION_ALIAS("m_qadata", m_data)

/* =============================== Sections =============================== */
/* ======================================================================== */
SECTIONS
{
  /* ------------ Boot headers (Flash: FCB / XMCD / Container) ------------ */
  .fcb       : { KEEP(*(.boot_hdr.fcb)) }        > m_fcb_data
  .xmcd      : { KEEP(*(.boot_hdr.xmcd_data)) }  > m_xmcd_data
  .container : { KEEP(*(.boot_hdr.container)) }  > m_container_data

  /* ------------------------ Vector table (Flash) ------------------------ */
  .interrupts :
  {
    . = ALIGN(4);
    __Vectors = .;
    KEEP(*(.isr_vector))
    . = ALIGN(4);
  } > m_interrupts

  /*  RAM vector table (ITCM share, reserved when __ram_vector_table__)  */
  .ram_vector_table (NOLOAD) :
  {
    . = ALIGN(4);
  } > m_rvt

  /* Startup code, placed first in Flash right after the vector table. */
  .text_root :
  {
    . = ALIGN(4);
    __text_root_start__ = .;
    KEEP(*(.text.startup))
    KEEP(*(.text.startup.*))
    KEEP(*(.text.__libc_init_array))
    KEEP(*(.text.__libc_fini_array))
    KEEP(*(.init))
    KEEP(*(.fini))
    . = ALIGN(4);
    __text_root_end__ = .;
  } > m_text

  /* ---- Main code (executes from Flash) -------------------------------- */
  .text : ALIGN(4)
  {
    *(.text)
    *(.text*)
    *(.rodata)
    *(.rodata*)
    *(.glue_7) *(.glue_7t) *(.eh_frame)
    *(.ARM.extab* .gnu.linkonce.armextab.*)
    __exidx_start = .;
    *(.ARM.exidx*)
    __exidx_end = .;
    . = ALIGN(4);
  } > m_text

  /* ----- Non-secure-callable veneers (SG stubs), 32 B aligned NSC region ---- */
  .gnu.sgstubs : ALIGN(32)
  {
    _start_sg = .;
    *(.gnu.sgstubs*)
    . = ALIGN(32);
  } > m_veneer_table AT > m_text
  /* The table runs from the ITCM (VMA) but the ITCM is volatile: the SG stubs need a Flash load
     image (LMA) and the startup copies them to the ITCM, like .qacode.
     ld appends the CMSE veneers to this output section after the statements inside it are
     evaluated, so an in-section "_end_sg = ." would equal _start_sg and the startup copy would be
     empty. Derive the end from the final section size instead. */
  _end_sg = ADDR(.gnu.sgstubs) + SIZEOF(.gnu.sgstubs);
  __VENEER_ROM = LOADADDR(.gnu.sgstubs);

  /* ---- C runtime init/fini (Flash-resident function-pointer arrays) ---- */
  .ctors :
  {
    __CTOR_LIST__ = .;
    KEEP(*crtbegin.o(.ctors))
    KEEP(*crtbegin?.o(.ctors))
    KEEP(*(EXCLUDE_FILE(*crtend?.o *crtend.o) .ctors))
    KEEP(*(SORT(.ctors.*)))
    KEEP(*(.ctors))
    __CTOR_END__ = .;
  } > m_text
  .dtors :
  {
    __DTOR_LIST__ = .;
    KEEP(*crtbegin.o(.dtors))
    KEEP(*crtbegin?.o(.dtors))
    KEEP(*(EXCLUDE_FILE(*crtend?.o *crtend.o) .dtors))
    KEEP(*(SORT(.dtors.*)))
    KEEP(*(.dtors))
    __DTOR_END__ = .;
  } > m_text
  .preinit_array :
  {
    PROVIDE_HIDDEN (__preinit_array_start = .);
    KEEP(*(.preinit_array*))
    PROVIDE_HIDDEN (__preinit_array_end = .);
  } > m_text
  .init_array :
  {
    PROVIDE_HIDDEN (__init_array_start = .);
    KEEP(*(SORT(.init_array.*)))
    KEEP(*(.init_array*))
    PROVIDE_HIDDEN (__init_array_end = .);
  } > m_text
  .fini_array :
  {
    PROVIDE_HIDDEN (__fini_array_start = .);
    KEEP(*(SORT(.fini_array.*)))
    KEEP(*(.fini_array*))
    PROVIDE_HIDDEN (__fini_array_end = .);
  } > m_text
  __etext = .;

  /* -------- QuickAccess: fast-execute code (VMA=ITCM, LMA=Flash) -------- */
  .qacode : ALIGN(4)
  {
    __qacode_start__ = .;
    *(CodeQuickAccess)
    /* Non-secure entry functions */
    *(.nsc_entry_code .nsc_entry_code.*)
    . = ALIGN(4);
    __qacode_end__ = .;
  } > m_qacode AT > m_text
  __QACODE_ROM = LOADADDR(.qacode);

  .app_qacode : ALIGN(4)
  {
    __app_qacode_start__ = .;
    /* *libfoo.a:flash.o(.text .text*) */
    . = ALIGN(4);
    __app_qacode_end__ = .;
  } > m_qacode AT > m_text
  __APP_QACODE_ROM = LOADADDR(.app_qacode);

  /* -------- QuickAccess: fast-access data (VMA=DTCM, LMA=Flash) --------- */
  .qadata : ALIGN(4)
  {
    __qadata_start__ = .;
    *(DataQuickAccess)
    . = ALIGN(4);
    __qadata_end__ = .;
  } > m_qadata AT > m_text
  __QADATA_ROM = LOADADDR(.qadata);

  /* ---- Standard RW data (VMA=DTCM, LMA=Flash, scatter-copied) ---------- */
  .data : ALIGN(4)
  {
    __data_start__ = .;
    *(.data)
    *(.data*)
    KEEP(*(.jcr*))
    . = ALIGN(4);
    __data_end__ = .;
  } > m_data AT > m_text
  __DATA_ROM = LOADADDR(.data);

  /* ---- Cache-line-aligned data (32B aligned, for D-cache-safe DMA) ----- */
  .cacheline_data : ALIGN(32)
  {
    __cacheline_data_start__ = .;
    *(CacheLineData.init)
    . = ALIGN(32);
    __cacheline_data_end__ = .;
  } > m_data AT > m_text
  __CACHELINE_ROM = LOADADDR(.cacheline_data);

  .cacheline_bss (NOLOAD) : ALIGN(32)
  {
    __cacheline_bss_start__ = .;
    *(CacheLineData)
    . = ALIGN(32);
    __cacheline_bss_end__ = .;
  } > m_data

  /* -- Non-cacheable data (framebuffer / DMA / shared with peripherals) -- */
  .ncache.init : ALIGN(4)
  {
    __noncache_data_start__ = .;
    *(NonCacheable.init)
    . = ALIGN(4);
    __noncache_data_end__ = .;
  } > m_ncache AT > m_text
  __NDATA_ROM = LOADADDR(.ncache.init);

  .ncache (NOLOAD) :
  {
    . = ALIGN(4);
    __noncache_bss_start__ = .;
    *(NonCacheable)
    . = ALIGN(4);
    __noncache_bss_end__ = .;
  } > m_ncache

  /* -------- BSS (zero-init) and no-init (retained across reset) --------- */
  .bss :
  {
    . = ALIGN(4);
    __bss_start__ = .;
    *(.bss)
    *(.bss*)
    *(COMMON)
    . = ALIGN(4);
    __bss_end__ = .;
  } > m_data

  .noinit (NOLOAD) :
  {
    . = ALIGN(4);
    __noinit_start__ = .;
    *(.noinit)
    *(.noinit*)
    . = ALIGN(4);
    __noinit_end__ = .;
  } > m_data

  /* --------- Heap and Stack (both in dedicated MEMORY regions) ---------- */
  .heap (NOLOAD) :
  {
    . = ALIGN(8);
    __HeapBase  = .;
    PROVIDE(end = .);
    . += _size_heap_;
    __HeapLimit = .;
  } > m_heap

  .stack (NOLOAD) :
  {
    . = ALIGN(8);
    __StackLimit = .;
    . += _size_cstack_;
    __StackTop   = .;
  } > m_stack
  PROVIDE(__stack      = __StackTop);
  PROVIDE(__stack_size = _size_cstack_);

  /* ---- DATAEXT: user overflow region (SRAM share, opt-in) -------------- */
  .dataext.init : ALIGN(4)
  {
    __dataext_data_start__ = .;
    /* user: add wildcards for initialized data going to m_dataext */
    . = ALIGN(4);
    __dataext_data_end__ = .;
  } > m_dataext AT > m_text
  __DATAEXT_ROM = LOADADDR(.dataext.init);

  .dataext (NOLOAD) :
  {
    . = ALIGN(4);
    __dataext_bss_start__ = .;
    /* user: add wildcards for zero-init data going to m_dataext */
    . = ALIGN(4);
    __dataext_bss_end__ = .;
  } > m_dataext

  /* ----------------- Image sentinel + overflow ASSERTs ------------------ */
  .image_end :
  {
    __image_end = .;
  } > m_text

  text_data_end = __image_end;
  text_end      = ORIGIN(m_text) + LENGTH(m_text);
  ASSERT(text_data_end <= text_end, "region m_text overflowed with text and data")

  ASSERT(m_veneer_start >= 0x10000000 && m_veneer_start + m_veneer_size <= 0x20000000,
         "NSC veneer table must live in 0x10000000-0x1FFFFFFF (IDAU: SAU-NSC-able quadrant)")
  ASSERT(m_veneer_start >= m_qacode_start + m_qacode_size, "veneer table overlaps the secure ITCM code")

  ASSERT(_size_cstack_ > 0,
         "__stack_size__ must be > 0")
  ASSERT(_size_cstack_ < m_dtcm_size,
         "__stack_size__ must be less than the DTCM share")
  ASSERT((_size_cstack_ & 7) == 0,
         "__stack_size__ must be 8-byte aligned")
  ASSERT(m_data_size > 0,
         "m_data region has no room (check __stack_size__)")
  ASSERT((_size_heap_ & 7) == 0,
         "__heap_size__ must be 8-byte aligned")
  ASSERT(DEFINED(__heap_noncacheable__) || (m_heap_offset + _size_heap_ <= m_sram_size - m_ncache_alloc_size),
         "__heap_size__ too large; heap would overlap NCACHE")
  ASSERT(!DEFINED(__heap_noncacheable__) || _size_heap_ < m_ncache_alloc_size,
         "__heap_size__ too large; heap carve-out would exhaust m_ncache")

  /* -------------------- ELF metadata (non-loadable) --------------------- */
  .ARM.attributes 0 : { *(.ARM.attributes) }
}

/* =========================== Exported symbols =========================== */
/* ======================================================================== */
__VECTOR_TABLE                = ORIGIN(m_interrupts);
__VECTOR_RAM                  = DEFINED(__ram_vector_table__) ? ORIGIN(m_rvt) : ORIGIN(m_interrupts);
__RAM_VECTOR_TABLE_SIZE_BYTES = LENGTH(m_rvt);
__NCACHE_REGION_START         = ORIGIN(m_ncache);
__NCACHE_REGION_SIZE          = m_ncache_alloc_size;
__CONTAINER_IMG_OFFSET        = m_app_image_offset - m_container_offset;
__CONTAINER_IMG_LOAD_ADDR     = ORIGIN(m_interrupts);
__CONTAINER_IMG_ENTRY_ADDR    = ORIGIN(m_interrupts);
__CONTAINER_IMG_SIZE          = text_data_end - __VECTOR_TABLE;