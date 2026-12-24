%S1SGL ; SAVE GLOBAL [ 03/31/92  3:46 PM ]
 S %BN=2235,%REFER="MSG",%PRFIND=0,%PRZI=0
 O 63
ASK1 ;S %BN=3686 ;
 S $ZT="ERR^BLKDMP"
 I %BN'="*",%BN'?1.N,%BN'?1N1":"1.N,%BN'?1N1":"1.N1":"1"G"1N,%BN'?1.N1":"1"G"1N,%BN'?1N1":"1.N1":"1""""1"G"1N1"""",%BN'?1.N1":"1""""1"G"1N1"""" S @("%BN="_%BN)
 I %BN'="*" S X=%BN D VB^DBFIX G:'$D(X)#10 ASK S %BN=X
 V:%BN'="*" %BN:$S($D(VG)#10:VG,1:"")
INT S %INT=1,%ID=1,%DEV=$P
 S %LR=%BN
DEV S %DEV=$P U 0 ;D:%DEV=$P CRT^%SDEV G:$D(QUIT) EXIT S %ID='(%DEV=$P)
 O 63 U 63 S %B=$ZA U 0
 W !!,"Block :",%B S X=%B D BN^BLKDMP1 W "  (",Y,")" W:$D(VGI) ?25,"Volume group ",VGI
 I +$P(Y,":",2)=0 D BLKDMP^VGLABELE S R="" G ASK
 S %T=$V(1020,0,1),%T2=$V(1021,0,1,3) I $E(%T2,5) W !,"Block awaiting garbage collection"
 I %T'=3 G NEXT  ;>12!'%T W *7,!,"Uninitialized block, or invalid block type" G ASK
 ;D @($P("GDIR^PTR^DATA^XDATA^RDIR^RTNHDR^RTN^MAP^JRNL^SBP^SPDIR^SPBLK","^",%T)_"^BLKDMP1")
DATA W !!,"Data block" D OFST G:'%OF NEXT
 NEW BYTREV S BYTREV=$ZB($V($V(44),-3,2),#40,1)
 I $D(NCOL) S STRING='NCOL G DATA1
 D ^BLKDMP2 G:'F EXIT
DATA1 S %I=0,%N=""
 W !!," Key,Data",?11,"Global Name/",!," Off Off",?11,"Value",!," --- ---   -----"
DATA2 W ! S %L2=$V(%I+1,0,1) S %GLOB="" D N2 G:'%PRFIND&(%GLOB'[%REFER) NEXT G:$P(%GLOB,"(")'=%REFER!(%PRFIND) EXIT W "%GLOB=",%GLOB
 S %I=%I+%L2+2,%L3=$V(%I,0,1) S %VALUE=""
 I %L3=0 S %VALUE=$V(%I+1,0,4,0) S %I=%I+5
 E  I %L3=2 DO  S %I=%I+9 ; If byte reversed, swap bytes before display
 .I 'BYTREV S %VALUE=$V(%I+1,0,8,4) Q
 .NEW %J,%OVAL,%X,%XX S %X=$V(%I+1,0,8,2),%OVAL=$V(%I+1,0,8,4),%XX=15
 .F %J=1:1:8 V %I+%J:0:$ZH($E(%X,%XX,%XX+1)):1 S %XX=%XX-2 ; swap bytes
 .S %VALUE=$V(%I+1,0,8,4) V %I+1:0:%OVAL:8:4 Q  ; put back original value
 E  I %L3=3 S %VALUE=$V(%I+2,0,$V(%I+1,0,1),5) S %I=%I+2+$V(%I+1,0,1)
 E  I %L3=8 S %VALUE=$V(%I+2,0,256+$V(%I+1,0,1),5) S %I=%I+2+256+$V(%I+1,0,1)
 E  I %L3=7 W "...<UNDEF>..." S %I=%I+1
 E  W " *** UNRECOGNIZED DATA TYPE ***" G NEXT
 W " %VALUE=",%VALUE S @("^"_%REFER_"z"_$S(%GLOB["(":"("_$P(%GLOB,"(",2,255),1:""))=%VALUE
 G DATA2:%I<%OF,NEXT
EXIT C 63
N S %L2=$V(%I+1,0,1) S %BL=$V(%I+%L2+2,0,3) D BL W ?5,$J(%BL,7)
 I $X>12 W "  "
 E  W ?13
N2 S D=$C(0),%N=$E(%N,1,$V(%I,0,1))_$V(%I+2,0,%L2,5),%P=0
 S %GLOB=$P(%N,D) Q:$P(%N,D,2)=""
 F %J=2:1 S %C=$P(%N,D,%J) Q:%C=""  D N3
 S %GLOB=%GLOB_""")"
 Q
N3 I STRING D P S %GLOB=%GLOB_%C Q
 S F=$A(%C)-128,%C=$E(%C,2,1023),%LN=$L(%C) I %LN=0 D P S %GLOB=%GLOB_0 Q
 I F=127 D P S %GLOB=%GLOB_%C Q
 I F'<0 D P S %GLOB=%GLOB_$E(%C,1,F) S:F<%LN %GLOB=%GLOB_"."_$E(%C,F+1,%LN) Q
 D P W "-" S F=-2-F
 F X=1:1:F S %GLOB=%GLOB_(9-$E(%C,X))
 I %LN-1>F S %GLOB=%GLOB_"." F X=F+1:1:%LN-1 S %GLOB=%GLOB_(9-$E(%C,X))
 Q
P I %P S %GLOB=%GLOB_""",""" Q
 E  S %GLOB=%GLOB_"(""" S %P=1
 Q
OFST S %OF=$V(1022,0,2) Q
NEXT ;
 U 0 W:"6,7,10,"[(%T_",") !!,"Option not available" S X=%B D BN W !!,"Current block is ",Y S CUR=Y
 U 0 S BNL=$ZB($V(1012,0,4),#FFFFFF,1)
NX2 I BNL S X=BNL D BN W !!,"Link block is ",Y,!
 I %PRZI S %BN=%BN+1 Q:%BN>BLOCK2  G ASK1
 W:'BNL&($P=%DEV) ! Q:Y=CUR  Q:Y=0
 S %BN=Y G ASK1
 Q
BN ;BLOCK NUMBER -> VOLUME INDEX:BLOCK NUMBER
 ;PASS IN X RETURNED IN Y
 S Y=X I '$D(VGI)!'$D(VGVOL) D GETVOL^%VGUTIL
 F Z=VGVOL-1:-1:0 I $P(VGVOL(Z),"^",2)'>X S Y=Z_":"_(X-$P(VGVOL(Z),"^",2)) Q
 Q
ZI U 0 R !!,"FROM BLOCK:",BLOCK1 Q:BLOCK1=""
 W !!,"TO BLOCK :" R BLOCK2 G:"^"[BLOCK2 ZI
 W !!,"GLOBAL ^" R %REFER G:%REFER="" ZI
 S %PRFIND=0,%PRZI=1,%BN=BLOCK1 O 63 G ASK1
