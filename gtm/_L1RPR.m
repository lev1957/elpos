%L1RPR ; REPARATION         [ 11.06.02  9:11 AM ] [ 01/15/97 12:36 PM ]
 K
 I '$D(%POSIC) D ^%L1C
 K MM
 S MM(0)="oewiz zeipkez"
 S MM(1)=" d ` i v i        "
 S MM(2)="DDP - zyx zxivre zlrtd"
 S MM(3)="GBMAINT - mivaw oewiz"
 S MM(4)="RECOVER - miwela xefgiy"
 S MM(5)="zkxrn avn"
 S MM(6)="KILLJOB - miae'b zwqtd"
 S MM(7)="VALIDATE - DATABASE zwica"
 S MM(8)="UCIMGR - zevign zldpd"
 S MM(9)="DBFIX - DATABASE oewiz"
 S MM(10)="INS - zetew zkx`n mixhnxt"
 S MM(11)="VERIFY - miwela zwica"
 S MM(12)="%L1DIR - zevign belhw zxiny"
 S MM(13)="mivaw belhw zxiny"
 S MM(14)="ltp mipezp qiqa m` mivaw xefgy"
 S MM(15)="miwelaa lhean vaew yetig"
 ;  S MM(17)="lhean vaew zbvd"
 S MM(16)="(14 divte` ixg` ) lhean vaew xefgy"
 S MM(17)="SYSGEN - MUMPS zkxrn zxcbd"
 S MM(18)="KILL GLOBAL PROTECTION"
 S MM(19)="RESET DEVICE"
 S MAC="MM" D ^%L2MENU Q:%I=1
 D  U $P:(NOECHO:NOWRAP) R !!,"<>",Y W %HBR G %L1RPR
 .W %ENG N (%I) U $P:(ECHO:WRAP)
 .I %I=2 D ^DDP Q
 .I %I=3 D ^GBMAINT Q
 .I %I=4 D ^RECOVER Q
 .I %I=5 D ^%SS Q
 .I %I=6 D ^%SS,^KILLJOB Q
 .I %I=7 D ^VALIDATE Q
 .I %I=8 D ^UCIMGR Q
 .I %I=9 D ^DBFIX Q
 .I %I=10 V 2:$J:+$ZU("MER"):2 D ^INS V 2:$J:1:2
 .I %I=11 D ^VERIFY Q
 .I %I=12 D ^%L1C S %SAY="... oznd `p` " X %XMSGV(1) D ^%L1DIR S %SAY=" #DIR uaewa xnyp belhw " X %XMSGV Q
 .I %I=13 D ^%L1C S %SAY=" ... oznd `p` " D I^%L1DIR  S %SAY=" #DIR1 uaewa xnyp belhw " X %XMSGV Q
 .I %I=14 V 2:$J:+$ZU("MER"):2 D  V 2:$J:1:2
 ..D ^PLREST
 .I %I=15 D ^%L1SGK Q
 .; I %I=17 D ^%L1C,VIEW^%L1REST Q
 .I %I=16 D ^%L1C,^%L1REST Q
 .I %I=17 D ^SYSGEN Q
 .I %I=18 D ^%L1DPRO Q
 .I %I=19 D DVR Q
 .Q
 Q
DVR D ^%L1C X %chista
 S %GET="uexr xtqn++8,63,HH#++2,E,I" D ^%L1GET Q:%S=""!(%TO="END")
 N PORT
 S PORT=%S
 S %Q("Z")="df uexra miynzynd zeniynd lk cixedl"
 S %Q("X")=20,%Q("Y")=10 D ^%S2ASK I 'YES G DVR1
 D ^%L1DV8
 I $G(%DV(PORT)) D
 .I $ZV["4.0." D KILL^%L1KLJ8(+%DV(PORT),1) Q
 .I $ZV["4.4." D KILL^%L1KLJ16(+%DV(PORT),1,2) Q
DVR1 D ^%L1DVRES(PORT)
 S %SAY="<DONE>" X %XMSGN
 Q
