.equ NUM_ACCOUNTS, 0x0000
.equ CLOCK_SLOT, 0x0060 // u64 (8 bytes)
.equ MAX_SLOT_HEIGHT, 0x2898
.globl entrypoint
entrypoint:
  ldxdw r2, [r1+MAX_SLOT_HEIGHT]    // Store target slot height
  ldxdw r1, [r1+CLOCK_SLOT]     // Load current slot height from account data
  jle r1, r2, end    // If current slot <= max slot, success
  lddw r0, 1         // Otherwise, set error code
  exit
end:
  exit