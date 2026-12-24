W4DOS(%CMD,%PATH,%OUT,%TR) ; [ 30.11.08 13:05 ] [ 24.11.08 18:06 ] [ 03.10.06 13:42 ]
 N (JB,%REM,%CMD,%PATH,%OUT,%TR)
 I '$L($G(%OUT)) S %OUT="w4dos."_$$^W4MYDVN
 S PATHDOS=$$PATH
 S %NMF0=PATHDOS_"l1dos"_$j
 S %NMF=PATHDOS_"l1"_$j_".bat"
 S %NMF1="l1"_$j_".bat"
 ;
 S DOSEMU="/usr/local/bin/dosemu.bin"
 I $$^W4ZOS(10,DOSEMU)<0 S DOSEMU="/usr/bin/dosemu.bin"
 I $$^W4ZOS(2,%NMF0)
 ;
 O %NMF0:(WRITE:NEWVERSION)
 U %NMF0
 W "#!/bin/bash -f",!!
 W "TERM=linux",!
 ;
 S %ST=DOSEMU_" -k -D -a -E "_%NMF1
 I $L($G(%OUT)) S %ST=%ST_" > "_%OUT
 ;;I '$L($G(%OUT)),$G(%TR)'="B" S %ST=%ST_" | "_$$^%L1ENVAR("gtm_dist")_"/mumps -r %L1FLTR"
 ;;I '$L($G(%OUT)),$G(%TR)="B" S %ST=%ST_" | "_$$^%L1ENVAR("gtm_dist")_"/mumps -r TV^%L1FLTR"
 W %ST,!
 ;
 C %NMF0
 I $$^W4ZOS(2,%NMF)
 ;
 O %NMF:(WRITE:NEWVERSION)
 U %NMF I $L($G(%PATH)),%PATH'["/" W "CD "_%PATH,!
 I %CMD[".BAT"!(%CMD[".bat") W "call "_%CMD,!
 E  W %CMD,!
 W "exitemu",!
 C %NMF ZSY "unix2dos "_%NMF
 ;
 I $$TERMINAL^%HOSTCMD(%NMF0)
 ;
 I $$^W4ZOS(2,%NMF0)
 I $$^W4ZOS(2,%NMF)
 Q
 ;
PATH(STAM) ;
 N PATHDOS
 I $D(@$$^W4GL("PATHDOS")) S PATHDOS=$G(@$$^W4GL("PATHDOS")) G PATH1
 S PATHDOS=$G(@$$^W4PL@("PATHM"))
 S PATHDOS=$P(PATHDOS,"/",1,$L(PATHDOS,"/")-2)
PATH1 I PATHDOS="" S PATHDOS="/root/dosemu/freedos"
 I $E(PATHDOS,$L(PATHDOS))'="/" S PATHDOS=PATHDOS_"/"
 I '$D(@$$^W4GL("PATHDOS")) S @$$^W4GL("PATHDOS")=PATHDOS
 Q PATHDOS
