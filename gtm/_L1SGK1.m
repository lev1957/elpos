%L1SGK1 ;CDS;DISK BLOCK DUMP (PART II); [ 04/27/94  3:59 PM ]
DATA ;
 ; W !!,"Data block" D OFST G:'%OF NEXT
 D OFST G:'%OF NEXT
 NEW BYTREV S BYTREV=$ZB($V($V(44),-3,2),#40,1)
 I $D(NCOL) S STRING='NCOL G DATA1
 D ^BLKDMP2 G:'F EXIT
DATA1 S %I=0,%N=""
 ; W !!," Key,Data",?11,"Global Name/",!," Off Off",?11,"Value",!," --- ---   -----"
DATA2 S %L2=$V(%I+1,0,1) D N2 ; W !,$J(%I,4),",",%I+%L2+2,?11 D N2 W "="
      I %GLOB'["(",%GLOB_"("'[%GLB Q
      I $G(%POINT),%ALLBLK=0,%GLOB["(",%GLOB'[%GLB S %POINT=999 Q
      I %GLOB["(",%GLOB'[%GLB Q
      ; S %L2=$V(%I+1,0,1) W !!,"%I=",%I,"   %L2=",%L2
      ; W !,$J(%I,4),",",%I+%L2+2,?11 D N2 W "="
 S %I=%I+%L2+2,%L3=$V(%I,0,1)
      ; W !!,"%I=",%I,"   %L2=",%L2,"   %L3=",%L3
   S %ZNACH=""
 ; I %L3=0 W $V(%I+1,0,4,0) S %ZNACH=%ZNACH_$V(%I+1,0,4,0) S %I=%I+5
 I %L3=0 S %ZNACH=%ZNACH_$V(%I+1,0,4,0) S %I=%I+5
 E  I %L3=2 DO  S %I=%I+9 ; If byte reversed, swap bytes before display
 .; I 'BYTREV W $V(%I+1,0,8,4) S %ZNACH=%ZNACH_$V(%I+1,0,8,4) Q
 .I 'BYTREV S %ZNACH=%ZNACH_$V(%I+1,0,8,4) Q
 .NEW %J,%OVAL,%X,%XX S %X=$V(%I+1,0,8,2),%OVAL=$V(%I+1,0,8,4),%XX=15
 .F %J=1:1:8 V %I+%J:0:$ZH($E(%X,%XX,%XX+1)):1 S %XX=%XX-2 ; swap bytes
 .; W $V(%I+1,0,8,4) V %I+1:0:%OVAL:8:4 Q  ; put back original value
 .V %I+1:0:%OVAL:8:4 Q  ; put back original value
 E  I %L3=3 S %ZNACH=%ZNACH_$V(%I+2,0,$V(%I+1,0,1),5) S %I=%I+2+$V(%I+1,0,1)
 E  I %L3=8 S %ZNACH=%ZNACH_$V(%I+2,0,256+$V(%I+1,0,1),5) S %I=%I+2+256+$V(%I+1,0,1)
 E  I %L3=7 S %ZNACH=%ZNACH_"...<UNDEF>..." S %I=%I+1
 ; E  I %L3=3 W """",$V(%I+2,0,$V(%I+1,0,1),5),"""" S %ZNACH=%ZNACH_$V(%I+2,0,$V(%I+1,0,1),5) S %I=%I+2+$V(%I+1,0,1)
 ; E  I %L3=8 W """",$V(%I+2,0,256+$V(%I+1,0,1),5),"""" S %ZNACH=%ZNACH_$V(%I+2,0,256+$V(%I+1,0,1),5) S %I=%I+2+256+$V(%I+1,0,1)
 ; E  I %L3=7 W "...<UNDEF>..." S %ZNACH=%ZNACH_"...<UNDEF>..." S %I=%I+1
 E  W " *** UNRECOGNIZED DATA TYPE ***" G NEXT
    W !,%GLOB," = ",%ZNACH S %POINT=1
    I %ZNACH'["...<UNDEF>..." U 54 W %GLOB,!,%ZNACH,! U 0
 D CHKSC Q:R="^"
 G DATA2:%I<%OF,NEXT
N S %L2=$V(%I+1,0,1) S %BL=$V(%I+%L2+2,0,3) D BL W ?5,$J(%BL,7)
 I $X>12 W "  "
 E  W ?13
N2 S D=$C(0),%N=$E(%N,1,$V(%I,0,1))_$V(%I+2,0,%L2,5),%P=0
 S %GLOB=$P(%N,D) ; W $P(%N,D)
 F %J=2:1:$L(%N,D)-1 S %C=$P(%N,D,%J) D N3
 S:%P %GLOB=%GLOB_""")"  ; W:%P ")"
 Q
N3 I %C="" D P W """"""  S %GLOB=%GLOB_"""""" Q
   ; W "   %C=",%C
 I STRING D P S %GLOB=%GLOB_%C Q  ; W %C
 S F=$A(%C)-128,%C=$E(%C,2,1023),%LN=$L(%C) I %LN=0 D P S %GLOB=%GLOB_0 Q  ; W 0
 I F=127 D P S %GLOB=%GLOB_%C Q  ; W %C
 ; I F'<0 D P W $E(%C,1,F) W:F<%LN ".",$E(%C,F+1,%LN) S %GLOB=%GLOB_$E(%C,1,F) S:F<%LN %GLOB=%GLOB_"."_$E(%C,F+1,%LN) Q
 I F'<0 D P S %GLOB=%GLOB_$E(%C,1,F) S:F<%LN %GLOB=%GLOB_"."_$E(%C,F+1,%LN) Q
 D P S F=-2-F S %GLOB=%GLOB_"-" Q  ; W "-"
 F X=1:1:F S %GLOB=%GLOB_(9-$E(%C,X)) ; W 9-$E(%C,X)
 ; I %LN-1>F W "." S %GLOB=%GLOB_"." F X=F+1:1:%LN-1 W 9-$E(%C,X) S %GLOB=%GLOB_(9-$E(%C,X))
 I %LN-1>F S %GLOB=%GLOB_"." F X=F+1:1:%LN-1 S %GLOB=%GLOB_(9-$E(%C,X))
 Q
P I %P S %GLOB=%GLOB_""",""" Q  ; W "," Q
 E  S %P=1 S %GLOB=%GLOB_"(""" Q  ; W "("
 Q
OFST S %OF=$V(1022,0,2) Q  ; W "  Offset=",%OF Q
UNKN W !!,*7,"Unknown block type: ",$ZH(%T) G EXIT
ERR I $F($ZS,"<INRPT>") W !!,"Aborted ..." G EXIT
 U 0 W !,$ZS
 Q
INT S %INT=1,%ID=1,%DEV=$P,%BN="*" G INT1
 ;
HDR ;
 W !!,"OFST NAME",?14,"CS",?17,"JRN",?21,"PROTC (S,W,G,U)",?39,"GROWTH",?47,"PTR BLK"
 W !,"---- --------",?14,"--",?17,"---",?21,"---------------",?38,"-------",?47,"-------"
 Q
CHKSC Q:'%SC  Q:$Y<%SC  R:'%ID !,"<>",R W:%ID # S $Y=0 Q
BN ;BLOCK NUMBER -> VOLUME INDEX:BLOCK NUMBER
 ;PASS IN X RETURNED IN Y
 S Y=X I '$D(VGI)!'$D(VGVOL) D GETVOL^%VGUTIL
 F Z=VGVOL-1:-1:0 I $P(VGVOL(Z),"^",2)'>X S Y=Z_":"_(X-$P(VGVOL(Z),"^",2)) Q
 Q
NEXT U 0 W:"6,7,10,"[(%T_",") !!,"Option not available" S X=%B D BN W !!,"Current block is ",Y
 U 0 S BNL=$ZB($V(1012,0,4),#FFFFFF,1)
NX2 I BNL S X=BNL D BN W !!,"Link block is ",Y,! I $P'=%DEV U %DEV D CHKSC Q:R="^"  G NX2
 W:'BNL&($P=%DEV) !
 ; S %BN=Y
EXIT Q
