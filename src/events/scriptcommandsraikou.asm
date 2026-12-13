DEF LASTRESULT EQU $800D
MACRO end
	db $02
	ENDM
MACRO return
	db $03
	ENDM
MACRO goto
	db $05
	dd \1
	ENDM
MACRO goto_if
	db $06
	db \1
	dd \2
	ENDM
MACRO call_if
	db $07
	db \1
	dd \2
	ENDM
MACRO gotostd
	db $08
	db \1
	ENDM
MACRO callstd
	db $09, \1
	ENDM
MACRO gotostd_if
	db $0A
	db \1
	db \2
	ENDM
MACRO callstd_if
	db $0B
	db \3
	db \2
	ENDM
MACRO returnram
	db $0C
	ENDM
MACRO killscript
	db $0D
	ENDM
MACRO setbyte
	db $0E, \1
	ENDM
MACRO loadword
	db $0F
	db \1
	dd \2
	ENDM
MACRO callasm
	db $23
	dd \1
	ENDM
MACRO loadbyte
	db $10
	db \1
	db \2
	ENDM
MACRO writebytetoaddr
	db $11
	db \1
	dd \2
	ENDM
MACRO loadbytefromaddr
	db $12
	db \1
	dd \2
	ENDM
MACRO setptrbyte
	db $13
	db \1
	dd \2
	ENDM
MACRO copylocal
	db $14
	db \1
	db \2
	ENDM
MACRO copybyte
	db $15
	dd \1
	dd \2
	ENDM
MACRO setvar
	db $16
	dw \1
	dw \2
	ENDM
MACRO addvar
	db $17
	dw \1
	dw \2
	ENDM
MACRO subvar
	db $18
	dw \1
	dw \2
	ENDM
MACRO copyvar
	db $19
	dw \1
	dw \2
	ENDM
MACRO copyvarifnotzero
	db $1A
	dw \1, \2
	ENDM
MACRO comparefarbytetobyte
	db $1F
	dd \1
	db \2
	ENDM
MACRO comparefarbytes
	db $20
	dd \1
	dd \2
	ENDM
MACRO compare
	db $21
	dw \1, \2
	ENDM
MACRO comparevar
	db $22
	dw \1, \2
	ENDM
MACRO setflag
	db $29
	dw \1
	ENDM
MACRO clearflag
	db $2A
	dw \1
	ENDM
MACRO checkflag
	db $2B
	dw \1
	ENDM
MACRO playfanfare
	db $31
	dw \1
	ENDM
MACRO waitfanfare
	db $32
	ENDM
MACRO getpartysize
	db $43
	ENDM
MACRO fadesong
	db $36
        dw \1
	ENDM
MACRO fadeout
	db $37
        dw \1
	ENDM
MACRO additem
	db $44
	dw \1, \2
	ENDM
MACRO checkitemroom
	db $46
	dw \1, \2
	ENDM
MACRO checkitem
	db $47
	dw \1, \2
	ENDM
MACRO checkitemtype
	db $48
	dw \1
	ENDM
MACRO checkpcitem
	db $4A
	dw \1, \2
	ENDM
MACRO adddecoration
	db $4b
	dw \1
	ENDM
MACRO faceplayer
	db $5A
	ENDM
MACRO waitmsg
	db $66
	ENDM
MACRO lock
	db $6A
	ENDM
MACRO release
	db $6C
	ENDM
MACRO waitkeypress
	db $6D
	ENDM
MACRO showmonpic
	db $75
	dw \1
	db \2
	db \3
	ENDM
MACRO msgbox
	db $67
	dd \1
	ENDM
MACRO hidemonpic
	db $76
	ENDM
MACRO hidesprite
	db $53
	dw \1
	ENDM
MACRO hidebox
	db $73
	db \1
	db \2
	db \3
	db \4
	ENDM
MACRO showcontestpainting
	db $77
	db \1
	ENDM
MACRO braillemessage
	db $78
	dd \1
	ENDM
MACRO brailleformat
	db \1
	db \2
	db \3
	db \4
	db \5
	db \6
	ENDM
MACRO givemon
	db $79
	dw \1
	db \2
	dw \3
	dd \4
	dd \5
	db \6
	ENDM
MACRO giveegg
	db $7A
	dw \1
	ENDM
MACRO setmonmove
	db $7b
	db \1
	db \2
	dw \3
	ENDM
MACRO checkpartymove
	db $7c
	dw \1
	ENDM
MACRO bufferspeciesname
	db $7d
	db \1
	dw \2
	ENDM
MACRO bufferleadmonspeciesname
	db $7E
	db \1
	ENDM
MACRO bufferpartymonnick
	db $7f
	db \1
	dw \2
	ENDM
MACRO bufferitemname
	db $80
	db \1
	dw \2
	ENDM
MACRO bufferdecorationname
	db $81
	db \1
	dw \2
	ENDM
MACRO buffermovename
	db $82
	db \1
	dw \2
	ENDM
MACRO random
	db $8F
	dw \1
	ENDM
MACRO sound
       db $2F
       dw \1
       ENDM
MACRO special
       db $25
       dw \1
       ENDM
MACRO special2
       db $26
       dw \1
       dw \2
       ENDM
MACRO pause
       db $28
       dw \1
       ENDM
MACRO setrespawn
	db $9F
	dw \1
	ENDM
MACRO checkplayergender
	db $A0
	ENDM
MACRO applymovement
        db $4F
        dw \1 
        dd \2
        ENDM
MACRO waitmovement
        db $51
        db \1 
        ENDM
MACRO playmoncry
	db $A1
	dw \1
	dw \2
	ENDM
MACRO playsong
	db $33
	dw \1
	db \2
	ENDM
MACRO setwildbattle
	db $B6
	dw \1
	db \2
	dw \3
	ENDM
MACRO dowildbattle
	db $B7
	ENDM
MACRO setvirtualaddress
	db $B8
	GBAPTR \1
	ENDM
MACRO waitstate
           db $27
           ENDM
MACRO virtualgotoif
	db $BB
	db \1
	GBAPTR \2
	ENDM
MACRO virtualmsgbox
	db $BD
	GBAPTR \1
	ENDM
MACRO virtualloadpointer
	db $BE
	GBAPTR \1
	ENDM
MACRO waitmoncry
	db $C5
	ENDM
MACRO setmoneventlegal
	db $CD
	dw \1
	ENDM
MACRO checkmoneventlegal
	db $CE
	dw \1
	ENDM
MACRO setmonmetlocation
	db $D2
	dw \1
	db \2
	ENDM
MACRO warp
	db $3F
	db \1
	db \2
	db \3
	db \4
        db \5
	ENDM
MACRO buffernumber
	db $83
	db \1
	dw \2
	ENDM
MACRO closeonkeypress
	db $68
	ENDM
MACRO EVENTLEGAL
	db $02
	db $48
	db $4F
	db $21
	db $03
	db $4B
	db $03
	db $A2
	db $18
	db $47
	db $70
	db $47
	db $C0
	db $45
	db $00
	db $03
	db $ED
	db $D2
	db $03
	db $08
	db $10
	db $00
	db $00
	db $00
	ENDM
MACRO EVENTLEGAL2
	db $00
	db $02
	db $48
	db $4F
	db $21
	db $02
	db $4B
	db $03
	db $A2
	db $18
	db $47
	db $00
	db $00
	db $C0
	db $45
	db $00
	db $03
	db $ED
	db $D2
	db $03
	db $08
	db $10
	db $00
	db $00
	db $00
	ENDM
MACRO METLOCATION
        db $02
        db $48
        db $23
        db $21
        db $02
        db $4B
        db $03
        db $A2
        db $18
        db $47
        db $00
        db $00
        db $C0
        db $45
        db $00
        db $03
        db $ED
        db $D2
        db $03
        db $08
        db $C8
        db $00
        db $00
        db $00
        ENDM
MACRO GAMEORIGIN
        db $02
        db $48
        db $25
        db $21
        db $02
        db $4B
        db $03
        db $A2
        db $18
        db $47
        db $00
        db $00
        db $C0
        db $45
        db $00
        db $03
        db $ED
        db $D2
        db $03
        db $08
        db $03
        db $00
        db $00
        db $00
        ENDM
MACRO GAMELANG
        db $02
        db $48
        db $03
        db $21
        db $02
        db $4B
        db $03
        db $A2
        db $18
        db $47
        db $00
        db $00
        db $C0
        db $45
        db $00
        db $03
        db $ED
        db $D2
        db $03
        db $08
        db $01
        db $00
        db $00
        db $00
        ENDM
MACRO TID
	db $00
	db $02
	db $49
	db $00
	db $20
	db $08
	db $80
	db $70
	db $47
	db $00
	db $00
	db $AE
	db $4E
	db $02
	db $02
	ENDM
MACRO fadescreen
	db $97
	db \1
	ENDM
MACRO doanimation
	db $9C
	dw \1
	ENDM
MACRO getplayerpos
	db $42
	dw \1
	dw \2
	ENDM
MACRO settrainer
	db $00
	dw $2001
	dw $2001
	dw $2200
	dw $4B01
	dw $4718
        dw $0000
	dd $080b0805
	ENDM
MACRO calcscriptchecksum
	dw $B5FF
	dw $480B
	dw $490C
	dw $4A0C
	dw $4B0D
	dw $4C0D
	dw $7800
	dw $4401
	dw $7809
	dw $7011
	dw $4404
	dw $7824
	dw $701C
	dw $467C
	dw $3407
	dw $46A6
	dw $4802
	dw $4700
	dw $4802
	dw $8002
	dw $BDFF
	dd $08065761
	dd $2028dc4
	dd $202e8dc
	dd $2025385
	dd $202537D
	dd $2028F3E
	dd $2025392
	ENDM
MACRO calcscriptchecksum2
	db $00
	dw $B5FF
	dw $467C
	dw $3407
	dw $46A6
	dw $4802
	dw $4700
	dw $4802
	dw $8002
	dw $BDFF
	dw $0000
	dd $08065761
	dd $02028dc4
	ENDM
MACRO GetUnownLetter
	dw $B5FF
	dw $467C
	dw $340B
	dw $46A6
	dw $4803
	dw $4B04
	dw $6800
	dw $4718
	dw $4903
	dw $7008
	dw $BCFF
	dw $BD00
	dd $3004360
	dd $0809d475
	dd $0202e8cc
	ENDM
MACRO SPRITE
	db $00
	db $06
	db $48
	db $07
	db $4D
	db $03
	db $4E
	db $00
	db $21
	db $00
	db $22
	db $00
	db $23
	db $02
	db $4F
	db $18
	db $24
	db $38
	db $47
	db $00
	db $00
	db $44
	db $21
	db $37
	db $08
	db $DD
	db $0B
	db $00
	db $08
	db $98	
	db $7D
	db $00
	db $03
	db $0C
	db $49
	db $00
	db $30
	ENDM
MACRO MEMCOPYJIRACHI
        dw $B4FF
        dw $4802
        dw $4902
        dw $4A02
        dw $DF0B
        dw $4770
	dd $020001B8
	dd $030045C0
	dd $04000014
	ENDM
MACRO TEMPJIRACHI
	dd $00000000
	dd $00009CBA
	dd $BBCCC3C4
	dd $FFC3C2BD
	dd $02020000
	dd $C8BBC2BD
	dd $00C6BFC8
	dd $0000A0DB
	dd $00000199
	dd $0002625A
	dd $00006400
	dd $005E0111
	dd $015B0007
	dd $140F0A0A
	dd $00000000
	dd $00000000
	dd $00000000
	dd $2080FF00	
	dd $00000000
	dd $00000000
	ENDM
MACRO EUISUNEMOVE
	db $56
	db $12
	db $FE
	ENDM
MACRO EUISUNEMOVE1
	db $09
	db $09
	db $0A
	db $09
	db $09
	db $09
	db $09
	db $09
	db $09
	db $09
	db $09
	db $09
	db $09
	db $09
	db $09
	db $09
	db $FE
	ENDM
MACRO PLAYERMOVE
	db $0B
	db $02
	db $14
	db $14
	db $FE
	ENDM
MACRO BEASTRNG
	db $00
	dw $B500
	dw $B4FF
	dw $4A36
	dw $6811
	dw $4838
	dw $4B35
	dw $4C36
	dw $4359
	dw $4421
	dw $004A
	dw $0C52
	dw $4359
	dw $4421
	dw $004D
	dw $0C6D
	dw $03ED
	dw $432A
	dw $6482
	dw $4359
	dw $4421
	dw $4359
	dw $4421
	dw $0C0A
	dw $4359
	dw $4421
	dw $0C09
	dw $8001
	dw $8042
	dw $4D35
	dw $682E
	dw $0C36
	dw $8086
	dw $3504
	dw $682E
	dw $0
	dw $80C6
	dw $492B
	dw $4A2B
	dw $DF0B
	dw $4826
	dw $4D27
	dw $6800
	dw $2118
	dw $7
	dw $DF06
	dw $38
	dw $2800
	dw $D503
	dw $3110
	dw $2900
	dw $D500
	dw $3118
	dw $440D
	dw $782E
	dw $481F
	dw $2703
	dw $240C
	dw $2503
	dw $3020
	dw $491F
	dw $3120
	dw $4A20
	dw $33
	dw $402B
	dw $4363
	dw $4419
	dw $DF0B
	dw $08B6
	dw $3F01
	dw $D5F4
	dw $0
	dw $467C
	dw $3409
	dw $46A6
	dw $4818
	dw $4B1A
	dw $4718
	dw $4916
	dw $8388
	dw $467C
	dw $3409
	dw $46A6
	dw $8
	dw $4B17
	dw $4718
	dw $467C
	dw $3409
	dw $46A6
	dw $4811
	dw $4B15
	dw $4718
	dw $480F
	dw $490C
	dw $4A0F
	dw $320C
	dw $0000
	dw $BDFF
	dw $0
	dw $480B
	dw $2131
	dw $A214
	dw $4B11
	dw $2664
	dw $4D11
	dw $781F
	dw $4377
	dw $4438
	dw $4728
	dw $0
	dw $0
	dw $0
	dd $03004818	
	dd $000343FD	
	dd $00269EC3	
	dd $020253A0	
	dd $02024FF0
	dd $03004360	
	dd $030045C0
	dd $04000008
	dd $04000003
	dd $0803b125
	dd $0803c5f1
	dd $0803b1b9	
	dd $02024EAC
	dd $0202e8da 
	dd $0803d2ed
	dd $00000000
	ENDM
