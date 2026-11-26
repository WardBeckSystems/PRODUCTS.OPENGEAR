;****************************************************************************
; flashdrv.s
;
; Low-level driver for accessing AVR flash memory.
;
; external functions:
;   void flashProgram(unsigned int address, unsigned int action);
;   void flashFillBuffer(unsigned int address, unsigned int data);
;   void flashSetLockBits(unsigned char val);
;   unsigned char flashGetLockBits(unsigned char select);
;****************************************************************************

.text
; this enables lock bit functions (1 = compile, 0 = leave out)
COMPILE_LOCKBIT_FUNCS = 0

; I/O registers
SREG   = 0x3F  ; status register
SPMCSR = 0x37  ; SPM control & status
RAMPZ  = 0x3B  ; ELPM page control
EECR   = 0x1f  ; EEPROM control & status

; EEPROM control bits
EEWE   = 1  ; EE write in progress
EERIE  = 3  ; EE interrupt enable

; SPM action is controlled by the following bits
SPMEN  = 0  ; SPM enable
PGERS  = 1  ; page erase
PGWRT  = 2  ; page write
BLBSET = 3  ; set lock bits
RWWSRE = 4  ; enable RWW read

; SPM action is controlled by setting one or more bits
SPMBSET = ((1<<SPMEN)|(1<<BLBSET))
SPMFILL =  (1<<SPMEN)

;****************************************************************************
;  void flashProgram(unsigned int address, unsigned int action);
;
;  carry out the specified action at the given flash address
;
;  address - address in flash (passed in R16-R17)
;  action  - what action to perform (R18) and page (R19)
;****************************************************************************
_flashProgram::
  RCALL   waitForSPMEN      ; Wait for SPMEN flag to be cleared
  MOVW    R30, R16          ; store address in Z-register (R31=ZH R30=ZL)
  IN      R17, RAMPZ        ; save RAMPZ in R17
  OUT     RAMPZ, R19        ; set RAMPZ to access correct page
  MOV     R16, R18          ; set the action to be performed in R16
  RCALL   doSPM             ; perform the action
  OUT     RAMPZ, R17        ; Restore RAMPZ
  RET

/****************************************************************************
;  void flashFillBuffer(unsigned int address, unsigned int data)
;
;  write the data to the temporary buffer at the specified address
;
;  address - address in flash (passed as R16-R17)
;  data - word to write there (passed as R18-R19) 
;
;  modifies registers:  R0, R1, R2, R16-19, R30-31
*****************************************************************************/
_flashFillBuffer::
  RCALL   waitForSPMEN      ; wait until previous operation to complete
  MOVW    R30, R16          ; move address to z pointer (R31=ZH R30=ZL)
  MOVW    R0,  R18          ; move data to reg 0 and 1
  LDI     R16, SPMFILL      ; set the SPM action to be performed
  RCALL   doSPM             ; perform the action
  RET

;****************************************************************************
;  void doSPM(unsigned char action)
; 
;  perform the action set up in R16
;  assumes previous SPM action is complete
;  assumes other registers are already set up
; 
;  modifies registers:  R2, R18, R19 
;****************************************************************************
doSPM:
  ; make sure no EEPROM write takes place
  IN      R19, EECR         ; save EECR in R18
  CBI     EECR, EERIE       ; disable EEPROM interrupts
waitForEECR:                ; wait for EEPROM write to finish
  SBIC    EECR, EEWE        
  RJMP    waitForEECR

  ; SPM timed sequence
  IN      R18, SREG         ; save SREG
  CLI                       ; disable interrupts to guarantee the write
  OUT     SPMCSR, R16       ; store the action in the SPM control register 
  SPM                       ; store program memory
  OUT     SREG, R18         ; restore SREG

  ; wait until done, then restore registers
  RCALL   waitForSPMEN      ; wait until done
  OUT     EECR, R19         ; restore EECR
  RET

;****************************************************************************
;  unsigned char flashGetLockBits(unsigned char select)
; 
;  read the lock or fuse bits, depending on the value of select (R16)
;    select = 0  Fuse Low byte
;             1  Boot loader lock bits
;             2  Fuse Extended byte
;             3  Fuse High byte
; 
;  modifies registers:  R16, R17, R30, R31
;****************************************************************************
.if COMPILE_LOCKBIT_FUNCS
_flashGetLockBits::
   RCALL waitForSPMEN       ; wait until previous operation completes
   LDI   R17, 0x03          ; limit selection range to [0..3]
   EOR   R16, R17           ;
   MOV   R30, R16           ; move selection into ZL
   CLR   R31                ; clear ZH
   LDI   R16, SPMBSET       ; put the action in R16 
   IN    R17, SREG          ; save SREG
   CLI                      ; clear interrupts for the timed sequence
   OUT   SPMCSR, R16        ; set the action bits in SPMCSR
   LPM   R16, Z             ; read the result into R16
   OUT   SREG, R17          ; restore SREG
   RET
.endif

;****************************************************************************
;  voidr flashSetLockBits(unsigned char bits)
; 
;  set the lock bits using the value specified (R16)
;    see datasheet
; 
;  uses registers R0, R16, R17
;****************************************************************************
.if COMPILE_LOCKBIT_FUNCS
_flashSetLockBits::
   RCALL  waitForSPMEN       ; wait until previous operation completes
   MOV    R0,  R16           ; put the new value in R0 
   LDI    R16, SPMBSET       ; set the action to be performed
   RCALL  doSPM              ; perform the action
   RET
.endif
   
;****************************************************************************
;  void waitForSPMEN(void)
; 
;  wait for the SPMEN flag to be cleared
; 
;  modifies registers:  R2
;****************************************************************************
waitForSPMEN:
  IN     R2, SPMCSR     ; load SPMCSR into R2
  SBRC   R2, SPMEN      ; check the SPMEN bit
  RJMP   waitForSPMEN   ; loop until SPMEN flag cleared
  RET
 

