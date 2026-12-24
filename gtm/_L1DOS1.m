%L1DOS(%CMD,%PATH,%OUT,%TR) ; [ 03.10.06 13:40 ] [ 28.09.06 10:50 ] [ 17.05.06 15:51 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%CMD,%PATH,%OUT,%TR) D ^%L1C
 S PATHDOS=$$PATH
 S %NMF0=PATHDOS_"l1dos"_$j
 S %NMF=PATHDOS_"l1"_$j_".bat"
 S %NMF1="l1"_$j_".bat"
 ;
 S DOSEMU="/usr/local/bin/dosemu.bin"
 I $$^%L1ZOS(10,DOSEMU)<0 S DOSEMU="/usr/bin/dosemu.bin"
 I $$^%L1ZOS(2,%NMF0)
 O %NMF0:(WRITE:NEWVERSION)
 U %NMF0
 W "#!/bin/bash -f",!!
 ;;w "/usr/local/bin/dosemu.bin -k -D -a -I 'keystroke "" "_%NMF1_"\r"" '",!
 S %ST=DOSEMU_" -k -D -a -E "_%NMF1
 ;;W "#!/bin/bash",!!
 ;;S %ST="/usr/local/bin/dosemu.bin -I 'dosbanner off' quite -E "_%NMF1
 I $L($G(%OUT)) S %ST=%ST_" > "_%OUT
 I '$L($G(%OUT)),%TYPCRT["VT",$G(%TR)'="B" S %ST=%ST_" | "_$$^%L1ENVAR("gtm_dist")_"/mumps -r %L1FLTR"
 I '$L($G(%OUT)),%TYPCRT["VT",$G(%TR)="B" S %ST=%ST_" | "_$$^%L1ENVAR("gtm_dist")_"/mumps -r TV^%L1FLTR"
 W %ST,!
 C %NMF0
 I $$^%L1ZOS(2,%NMF)
 O %NMF:(WRITE:NEWVERSION)
 U %NMF I $L($G(%PATH)),%PATH'["/" W "CD "_%PATH,!
 I %CMD[".BAT"!(%CMD[".bat") W "call "_%CMD,!
 E  W %CMD,!
 W "exitemu",!
 C %NMF ZSY "unix2dos "_%NMF
 I $$TERMINAL^%HOSTCMD(%NMF0)
 I $$^%L1ZOS(2,%NMF0)
 I $$^%L1ZOS(2,%NMF)
 Q
PATH(STAM) ;
 N PATHDOS
 I $D(^PATHDOS) S PATHDOS=$G(^PATHDOS) G PATH1
 S PATHDOS=$G(^[$$^%L1GLD]PL("PATHM"))
 S PATHDOS=$P(PATHDOS,"/",1,$L(PATHDOS,"/")-2)
PATH1 I PATHDOS="" S PATHDOS="/root/dosemu/freedos"
 I $E(PATHDOS,$L(PATHDOS))'="/" S PATHDOS=PATHDOS_"/"
 I '$D(^PATHDOS) S ^PATHDOS=PATHDOS
 Q PATHDOS
