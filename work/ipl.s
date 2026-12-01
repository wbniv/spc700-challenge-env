; Blank SPC700 workspace: memory mapping and reset vector only.
; Replace the STOP placeholder with your own implementation.
; This is not a working loader and contains no existing IPL implementation.
.MEMORYMAP
  DEFAULTSLOT 0
  SLOTSIZE $40
  SLOT 0 $FFC0
.ENDME
.ROMBANKMAP
  BANKSTOTAL 1
  BANKSIZE $40
  BANKS 1
.ENDRO
.BANK 0 SLOT 0
.ORG 0
.SECTION "candidate" FORCE
entry:
  stop
.ENDS
.ORG $3E
.SECTION "reset_vector" FORCE
  .dw entry
.ENDS
