%S2ERG ; [ 02/11/92 11:50 AM ]
BEG S $ZS="ERRRR^%S2ERG"
M1 K U1,Y1 S %FLV=1,%FLI=0,%FLH=0,SDV=60 S:'$D(%TIP) %TIP="R"
 S:'$D(U) U=1 S:'$D(^S000($P,U)) ^S000($P,U)="" S:'$D(L) L=0 S:'$D(R) R=L+%GWUL
M12 S %X=0,%Y=1,RL=1+R-L,%K=L D P
M13 S:$D(U1) U=U1 S:$D(Y1) %Y=Y1 S:$D(X1) %X=X1 S %K=L+%X K U1,Y1,X1
M2 I '$D(^(U)) S ^(U)=""
 S %SS=^(U) U $P:(NOECHO:NOWRAP)
3 W:%FLI %vverxe,"+",U,":",$L(^(U)),":",%K+1,":",%Y,":",%X+1;,%chists
 S %YY=%Y,%XX=%X X %POSIC
READ R *C I $L($ZB)=4,$D(%UPRCOD($ZB)) S C=$ZB G @%UPRCOD($ZB)
 I C=27 R *C1:0 G:C1=-1 27 R *C:0 G:C=-1 27 S C=C1_C G COM
 I C=0 R *C1:0 I C1>0 S C="0"_C1
COM I $D(%UPRCOD(C)) G @%UPRCOD(C)
 I C<127,C>31,'%FLV G READ1
 G ERCOM:C<32&(C-31)&(C-29)
READ0 I %FLV G:%K'<$L(^(U))!($L(^(U))=255) READ1 S ^(U)=$E(^(U),1,%K)_" "_$E(^(U),%K+1,255) D V S %XX=%X,%YY=%Y X %POSIC
READ1 S ^(U)=$E(^(U),1,%K)_$J($C(C),%K-$L(^(U))+1)_$E(^(U),%K+2,255) W *C
PRAVO I %X<(RL-1) S %K=%K+1,%X=%X+1 G:%FLI 3 W:C>127 %pravo G READ
 S SDV=1 D SPRAVO S SDV=60,%K=%K+1,RL=1+R-L,%Y=1 D P G M13
MET G ^%S2ERG01 ;
ESC S %XX=20,%YY=23 X %POSIC W ! U $P:(CENABLE) X %XCL U $P:(ECHO:WRAP:WIDTH=80) Q
INS S TXT="INSERT" D STR1 I '%FLV S %FLV=1,%GTV="" H 1 G 3
 I %FLV S %FLV=0 K %GTV S TXT="OVERLAY" D STR1 H 1 G 3
HBR S TXT="HEBREW" D STR1 I '%FLH S %FLH=1 S %HBRY="" W %HBR S X1=%X,Y1=%Y,U1=U S U=U-%Y+1 G M12
 I %FLH S %FLH=0 K %HBRY W %ENG S TXT="ENGLISH" D STR1 S X1=%X,Y1=%Y,U1=U S U=U-%Y+1 G M12
HELP D ^%S2ERHEL G BEG
2 G 3:%Y'<23 D VIR S %K=L,%X=0,%Y=%Y+1 D P G 3
MOD G 5^%S2ERG02
FIND G 6^%S2ERG02
IND I %FLI S %FLI=0 S TXT="INDEX OUT" D STR1 H 1 G 3
 S %FLI=1 G 3
TABN G:'$D(%SIMB) 810 S %KK=%K F I=U:-1:1 S %OPOZ=0 S:U'=I %KK=$L(^(I)) D 801 Q:%OPOZ>0&(%KK>0)
 G 802
801 F JJ=0:0 S J=$F(^(I),%SIMB,%OPOZ) Q:J>%KK!(J=0)!(%KK=0)  S %OPOZ=J
 Q
802 S TXT="" S:I=1&'%OPOZ TXT=" NOT" S TXT=TXT_" FIND" D STR1 H 1 G 3:'%OPOZ
 S %OPOZ=%OPOZ-$L(%SIMB)-1
 S %Y=I-U+%Y,%X=%OPOZ-%K+%X,U=I,%K=%OPOZ I %X<RL,%X'<0,%Y<24,%Y>0 G 3
 S L=%OPOZ,R=L+RL-1 G M12^%S2ERG
810 G READ:'%K S C=%K-%X,%K=%K-.1\10*10,%X=%K-C G:%K'<L 3
 S SDV=L-%K D SLEVO S SDV=60 G M12
TAB I '$D(%SIMB) G 910
 S RAZ=%SIMB,J=%K+2 F I=U:1 Q:'$D(^(I))  S J=$F(^(I),RAZ,J) Q:J
 S TXT="" S:'J TXT=" NOT " S TXT=TXT_" FIND" D STR1 G 3:'J S J=J-$L(RAZ)-1
 S %Y=I-U+%Y,%X=J-%K+%X,U=I,%K=J I %X<RL,%X'<0,%Y<24 G 3
 S L=J,R=L+RL-1 G M12^%S2ERG
910 G READ:%K>230 S C=%K-%X,%K=%K\10+1*10,%X=%K-C G:%K'>R 3
 S SDV=%K-R D SPRAVO S SDV=60,RL=1+R-L,%Y=1 D P S %X=R-L,%K=R G M13
END S S=$L(^(U)),%K=$S(S<L:L,S>R:R,1:S),%X=%K-L G 3
ENDL S S=$L(^(U)) G:S<R END S SDV=S-R D SPRAVO D P
 S %X=0,%Y=1,RL=1+R-L,%K=L D P
 S:$D(U1) U=U1 S:$D(Y1) %Y=Y1 K U1,Y1 S %K=S,%X=%K-L S SDV=60
 G 3
COR S %YY=19,%XX=0 X %POSIC W %chists,"<<LINE ",U,">>" S %S=^(U),%6=20
 D ^%L2ERSTR S ^(U)=%S K %S,%6 I %Y>18 S U1=U,U=U-%Y+1,Y1=%Y S:U<1 U=1 G M12
 D P G 3
PGLN G 3:'L D SLEVO G M12
BK S %K=L,%X=0 G VNIZ
HOME I L>0 S SDV=L D SLEVO S SDV=60 G M12
 S %K=0,%X=0 G 3
PGUP G 3:U'>%Y S U=U-%Y-19 S:U'>0 U=1 G M12
PGRG G 3:L>195 D SPRAVO G M12
SPRAVO S L=L+SDV,U1=U,Y1=%Y,U=U-%Y+1,R=R+SDV Q
REST G 18^%S2ERG03
VNIZE W %vverxe F I=1:1:23 Q:'$D(^(U-%Y+I))  W %vniz
 S:'$D(^(U-%Y+I)) I=I-1
 S U=U-%Y+I,%Y=I,%K=L,%X=0 G M2
DELL X "F I=U:1 Q:'$D(^(I+1))  S ^(I)=^(I+1)" K ^(I) S %X=0,%K=L D P G M2
ADDL G 3:%Y'<23 D VIR S %K=L,%X=0,%Y=%Y+1 D P G 3
ADD G:%K'<$L(^(U))!($L(^(U))=255) READ
 S ^(U)=$E(^(U),1,%K)_" "_$E(^(U),%K+1,255) D V G 3
PGDN G 3:'$D(^(U-%Y+21)) S U=U-%Y+21 G BEG+2
24 S $ZS="" X %chista S %ZT=$ZT U $P:(ECHO:WRAP:WIDTH=80)
 S ^ZE($P,"%ERG")=%TIP D ^%L1X
241 K ^ZE($P,"%ERG") S:$D(%ZT) $ZT=%ZT G:$ZS="" BEG X:%TIP="R" ^%ERG(1) Q  ; G BEG
ER24 W !,$ZS D ^%L1C S %PR="" G 24+1
XEC G 24
SAVE G 26^%S2ERG03
KOD F J=1:1:$L(^(U)) S %SMB=$E(^(U),J) I $A(%SMB)<123,$A(%SMB)>96 S $E(^(U),J)=$C($A(%SMB)-32)
 S SDV=0 D SLEVO S SDV=60 G M12
096 G KOD
VVERX G:%Y=1 VIRA S U=U-1,%Y=%Y-1 G M2
VNIZ S U=U+1,%Y=%Y+1 G MAINA:%Y=24,M2
LEVO G READ:'%K I %X>0 S %K=%K-1,%X=%X-1 G 3
 S SDV=1 D SLEVO S SDV=60 G M12
SLEVO S R=R-$S(L>SDV:SDV,1:L),L=$S(L>SDV:L-SDV,1:0) S U1=U,U=U-%Y+1,Y1=%Y Q
SBROS G:^(U)=%SS 13 S ^(U)=%SS D V G 13
V S %YY=%Y,%XX=0 X %POSIC W %chists,$E(^(U),L+1,R+1) Q
VVERXE S %K=L,U=U-%Y+1,%X=0,%Y=1 G M2
CHISTS S ^(U)=$E(^(U),1,%K) W %chists G 3
CHISTE F I=U:-1:1 Q:$E(^(I),1)'=" "&($E(^(I),1)'="")
 S %LAB=$P(^(I)," ",1)
ZGE S TXT=" NUMBER ERASE LINE,BEGIN "_%LAB D STR1 K TXT
 W:U-I'=0 "+",U-I W " <ALL> " U $P:(ECHO) R %COLUD G:%COLUD=0 3
UD I %COLUD="" S ^(U)=$E(^(U),1,%K) D V X %chiste F I=U+1:1 G:'$D(^(I)) 3 K ^(I)
 I %COLUD'?1N.N W *7,"   *** ERROR !" H 2 G ZGE
 I '$D(^(U+%COLUD)) S %COLUD="" G UD
 F I=U:1 Q:'$D(^(I+%COLUD))  S ^(I)=^(I+%COLUD) K ^(I+%COLUD)
 F I1=I:1 Q:'$D(^(I1))  K ^(I1)
 S %X=0,%K=L D P G M2
DEL G:%K>$L(^(U)) READ G:%K=$L(^(U)) 1271
 S ^(U)=$E(^(U),1,%K)_$E(^(U),%K+2,255) D V G 3
1271 G READ:'%K I %X>0 S %K=%K-1,%X=%X-1
 S ^(U)=$E(^(U),1,%K) D V G 3
P S %YY=%Y,%XX=0 X %POSIC X %chiste I $O(^S000($P,1))
 F I=0:1:23-%Y Q:'$D(^(I+U))  S %YY=I+%Y,%XX=0 X %POSIC W $E(^(I+U),L+1,R+1),%chists
 W %vverxe,%chists Q
MAINA S:'$D(^(U)) ^(U)=""  I $D(^S000($P,1)) W $C(27),"E",$E(^(U),L+1,R+1),%vverxe,%chists S %Y=23 G M2
VIRA R ! S U=U-1 D VIR:'U,P:%Y=1 S:%Y>1 %Y=%Y-1
 S:C=164 S=$L(^(U)),%K=$S(S<L:L,S>R:R,1:S),%X=%K-L G M2
VIR F I=U+1:1 Q:'$D(^(I))
 X "F I=I:-1:U+2 S ^(I)=^(I-1)" S U=U+1,^(U)=""
 Q
VIR1 F I=1:1 Q:'$D(^(I))
 X "F I=I+%COLVS-1:-1:U+%COLVS+1 S ^(I)=^(I-%COLVS)"
 X "F I=U+1:1:U+%COLVS S ^(I)=""""" S U=U+1 Q
ERXEC W !,"ERROR = ",$ZS S $ZS=%ZE G 24+1
ERCOM S TXT="ISN'T FUNCTION" D STR1 G 3
STR1 W %vverxe,%chists S %YY=0,%XX=10 X %POSIC W TXT K TXT Q
FINDS K %SIMB S TXT="SEARCH KEY <TAB>. INPUT SIMBOL (<ENTER> - END SEARCH):" D STR1
 U $P:(ECHO) R %SIMB I %SIMB="" K %SIMB G 3
 I $A(%SIMB)<32 W *7,"  *** ERROR !" H 2 G FINDS
 G 3
ER W "   ???" I $ZV["2.0" X ^%ERG Q
ERRRR D ^%L1C S %XX=0,%YY=23 X %POSIC W %chists,*7,"ERROR:",$ZS,!
 W " 'X ^%ERG' AND '$'" Q
