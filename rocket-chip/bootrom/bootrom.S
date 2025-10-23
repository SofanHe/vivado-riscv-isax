#l  define DRAM_BASE 0x80000000
#l  define IO_BASE 0x60000000
#l  define MSTATUS_FS          0x00006000
#l  define MSTATUS_XS          0x00018000

.equ MSTATUS_FS, 0x00006000
.equ MSTATUS_XS, 0x00018000
.equ DRAM_BASE, 0x80000000
.equ IO_BASE, 0x60000000

.section .text.start
.globl _start
_start:
  li  x1, 0
  li  x2, 0
  li  x3, 0
  li  x4, 0
  li  x5, 0
  li  x6, 0
  li  x7, 0
  li  x8, 0
  li  x9, 0
  li  x10,0
  li  x11,0
  li  x12,0
  li  x13,0
  li  x14,0
  li  x15,0
  li  x16,0
  li  x17,0
  li  x18,0
  li  x19,0
  li  x20,0
  li  x21,0
  li  x22,0
  li  x23,0
  li  x24,0
  li  x25,0
  li  x26,0
  li  x27,0
  li  x28,0
  li  x29,0
  li  x30,0
  li  x31,0

  # enable FPU and accelerator if present
  li t0, MSTATUS_FS | MSTATUS_XS
  csrs mstatus, t0
  la t0, _hang
  csrw mtvec, t0

#ifdef __riscv_flen
  # initialize FPU if we have one
  # fssr    x0
  fscsr x0
  fmv.s.x f0, x0
  fmv.s.x f1, x0
  fmv.s.x f2, x0
  fmv.s.x f3, x0
  fmv.s.x f4, x0
  fmv.s.x f5, x0
  fmv.s.x f6, x0
  fmv.s.x f7, x0
  fmv.s.x f8, x0
  fmv.s.x f9, x0
  fmv.s.x f10,x0
  fmv.s.x f11,x0
  fmv.s.x f12,x0
  fmv.s.x f13,x0
  fmv.s.x f14,x0
  fmv.s.x f15,x0
  fmv.s.x f16,x0
  fmv.s.x f17,x0
  fmv.s.x f18,x0
  fmv.s.x f19,x0
  fmv.s.x f20,x0
  fmv.s.x f21,x0
  fmv.s.x f22,x0
  fmv.s.x f23,x0
  fmv.s.x f24,x0
  fmv.s.x f25,x0
  fmv.s.x f26,x0
  fmv.s.x f27,x0
  fmv.s.x f28,x0
  fmv.s.x f29,x0
  fmv.s.x f30,x0
  fmv.s.x f31,x0
#endif

  li s0, IO_BASE
  j _loop


.section .text
_hang:
  j _start

_loop:
  ld s1, 0(s0)
  beqz s1, _loop
  # init status vector
  li s2, 1
  sd s2, 8(s0)
  sd x0, 0(s0)
  # jump to 0x8000_0000
  fence.i
  li ra, DRAM_BASE
  jalr ra, ra, 0
  # clear busy bit
  li s0, IO_BASE
  sd x0, 8(s0)
  j _loop
