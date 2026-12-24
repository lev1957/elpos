%S2ERG1 S %S2ERG="" ;    [ 25.03.19 14:02 ] [ 15.03.19 13:49 ] [ 07.03.19 19:32 ] 
 ; INPUT : RL,%RMAX
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^%L1X"
 S %GWUL=78 D ^%L1GRAF
 I '$D(RL) S RL=%GWUL
 I '$D(TXT) S TXT=" CTRL+Y miywn ugl d`ivil "
 I '$D(%RMAX) S %RMAX=%GWUL
 I '$D(%PRHBR) S %PRHBR=1,%HBRY=""
 I RL>%RMAX S %SAY="RL="_RL_"   ,%RMAX="_%RMAX X %XMSGV H 3 W *7 Q
 S %TOP=0 I %PRHBR S %TOP=%RMAX
 U $P:(NOWRAP:NOECHO:ESCAPE)
 W *27,"[1;24r"
BEG D ^%L1TS ;S $ZS="ERRRR^%S2ERG"
M1 K U1 S %FLV=1,%FLGRF=0,%FLI=$S(%PRHBR:1,1:0),%FLH=0,SDV=60 S:'$D(%TIP) %TIP="R"
 S:'$D(U) U=1 S:'$D(L) L=0 I $D(^S000($P,U))
 S:%PRHBR L=%RMAX-RL S R=L+RL-1 G M12
CREATS I '$D(^S000($P,U)) S ^S000($P,U)=$S('%PRHBR:"",1:$J("",%RMAX)) ;S %X=$S(%PRHBR:RL-1,1:0) ;*** LEV
 Q
M12 S %X=$S(%PRHBR:RL-1,1:0),%Y=1  S:%PRHBR %HBRY="" W:%PRHBR %HBR D P D:$D(TXT) STR1
M13 S:$D(U1) U=U1 S:$D(Y1) %Y=Y1 S:$D(X1) %X=X1 K U1,Y1,X1
M2 D CREATS S %K=L+%X
M21 I %PRHBR S %TOP=$G(^S000($P,U,"%TOP"),%RMAX) I ^S000($P,U)
 S %SS=^S000($P,U)
3 ;
 ;;I %FLI W %vverxe,"LINE:",U,"   COL:",$S(%PRHBR:%RMAX-(%K+1)+1,1:%K+1),"  LENGTH:",$S(%PRHBR:%RMAX-%TOP,1:$L(^S000($P,U))),"    "
 S %YY=%Y,%XX=%X X %POSIC
 ;READ R *C I $L($ZB)>3,$D(%UPRCOD($ZB)) S C=$ZB G @%UPRCOD($ZB)
READ D ^%L1MSGBR
 I '$D(^S000($P,U)) S ^(U)=""
 U $P:(NOWRAP:NOECHO:ESCAPE)
 R *C:1 E  G READ
 S ZB=""
 F %JJ=2:1:$L($ZB) S ZB=ZB_$A($E($ZB,%JJ))
 I ZB=9191 R *C1:0 I C1>0 S ZB=ZB_C1
 I $L(ZB)>3,$D(%UPRCOD(ZB)) G @%UPRCOD(ZB)
 ;I C=27 R *C1:%WAIT G:C1=-1 27 R *C:%WAIT G:C=-1 27 S C=C1_C G COM
 ;I C=0 X "F %JJ=1:1:500" R *C1:%WAIT I C1>0 S C="0"_C1
 I %TYPCRT="VT220"&(C=31)!(C="094") D  G M12
 .X "ZL %S2ERGH K ^TMPS111($J) N I,J,T,TH S J=0 F I=2:1 Q:$T(+I)=""""  S T=$T(+I),TH=$E(T,2,4) S:TH=""\R\""!(TH=""\G\"") T="" ""_$P(T,TH,2,20) I TH'=""\R\""&(TH'=""\G\"")!(TH=(""\""_%TIP_""\"")) S J=J+1,^TMPS111($J,J)=T" D
 ..S %SAY=" EXIT FROM HELP - <ESC> " X %XMSGN
 ..N L S L=0 D ^%S2VIEW X %XCL
 .;;S %GET="<ENTER>"  D N^%L1GET D HELP^%L1GRAF S %GET="<ENTER>" D N^%L1GET
 .S U1=U,Y1=%Y,U=U-%Y+1,X1=%X Q
 ;I %TYPCRT="VT220"&(C=30)!(C="099")!(C="097") D ^%S2ERGP S U1=U,Y1=%Y,U=U-%Y+1,X1=%X G M12 ;B  S %FLGRF='%FLGRF S TXT=$S(%FLGRF:" GRAF ",1:" NORMAL ") D STR1 G 3
 I %TYPCRT="VT220"&(C=30)!(C="099")!(C="097") S %FLGRF='%FLGRF S TXT=$S(%FLGRF:" GRAF ",1:" NORMAL ") D STR1 G 3
 ; -----
 I %FLGRF,C=95 S %GLO="^S000($P)",%NS=U,%NP=%K D PERE^%L1PR,P G 3
 I %FLGRF,C=38 S %GLO="^S000($P)",%NS=U,%NP=%K D SCEP^%L1PR,P G 3
COM I $D(%UPRCOD(C)),$T(@%UPRCOD(C))'="" G @%UPRCOD(C)
 I C<127,C>31,'%FLV G READ1
 I C=2 S %NETTO=$$SPA^%L1FRM(^S000($P,U)) S ^S000($P,U)=$J(%NETTO_$J("",%RMAX-$L(%NETTO)\2),%RMAX) S %TOP=$L(%NETTO)+(%RMAX-$L(%NETTO)\2) D V D SVTOP S %X=%RMAX-%TOP-1,%K=L+%X G 3
 G ERCOM:C<32&(C-31)&(C-29)
 ;;I $D(%HBRY),C=46 S C=$S(%XMSG(0)<0:149,1:245)
READ0 I %FLV,(%K<1!(%TOP<2))&%PRHBR!((%K+1)'<%RMAX&'%PRHBR) G 3
 I %FLV,'%PRHBR G:(%K+1)'<$L(^S000($P,U))!($L(^S000($P,U))=%RMAX) READ1 D LINE
 I %FLV,%PRHBR G:(%K+1)'>%TOP READ1 D LINE
READ1 I %PRHBR&(%TOP<1) G READ
 S C=$C(C)
READ2 I %FLGRF S C=$$GRA^%L1GRAF(C)
 I '%PRHBR S ^S000($P,U)=$E(^S000($P,U),1,(%K+1)-1)_$J(C,(%K+1)-$L(^S000($P,U)))_$E(^S000($P,U),(%K+1)+1,%RMAX) W C G PRAVO
 I %PRHBR D  W $$WC(C),*8 S:(%K+1)-1<%TOP %TOP=(%K+1)-1 G LEVO
 .;;S ^S000($P,U)=$E(^S000($P,U),1,(%K+1)-1)_$TR(C,%TES2,%TES1)_$E(^(U),(%K+1)+1,%RMAX) W $TR(C,%TEN,%THB),*8 S:(%K+1)-1<%TOP %TOP=(%K+1)-1 G LEVO
 .S ^S000($P,U)=$E(^S000($P,U),1,%K)_$$SMB^%S2ERG($A(C))_$E(^S000($P,U),%K+2,400)
 W $$WC^%S2ERG(C)
PRAVO G:(%K+1)'<%RMAX 3
 I %X<(RL-1) S %K=%K+1,%X=%X+1 G:%FLI 3 W:$A(C)>127 %pravo G 3
 S SDV=1 D SPRAVO S SDV=60,%K=%K+1,RL=1+R-L,%Y=1 D P G M13
LINE I '%PRHBR S ^(U)=$E(^S000($P,U),1,(%K+1)-1)_" "_$E(^(U),(%K+1),%RMAX) D V S %XX=%X,%YY=%Y X %POSIC Q
 Q:%TOP<2  S ^(U)=$E(^S000($P,U),2,%K+1)_" "_$E(^(U),%K+2,%RMAX) D V S %XX=%X,%YY=%Y X %POSIC S %TOP=%TOP-1
 Q
MET G ^%S2ERG01 ;
27 ;
ESC S %XX=20,%YY=23 X %POSIC W ! X %XCL U $P:(ECHO:WRAP:WIDTH=80) K %S2ERG Q
INS S TXT="INSERT" D STR1 I '%FLV S %FLV=1,%GTV="" H 1 G 3
 I %FLV S %FLV=0 K %GTV S TXT="OVERLAY" D STR1 H 1 G 3
HBR S TXT="HEBREW" D STR1 I '%FLH S %FLH=1 S %HBRY="" W %HBR S X1=%X,Y1=%Y,U1=U S U=U-%Y+1 G M12
 I %FLH S %FLH=0 K %HBRY W %ENG S TXT="ENGLISH" D STR1 S X1=%X,Y1=%Y,U1=U S U=U-%Y+1 G M12
HELP D ^%S2ERHEL G BEG
2 G 3:%Y'<23 D VIR S %X=$S('%PRHBR:0,1:RL-1),%Y=%Y+1,%K=L+%X D P G 3
MOD G 5^%S2ERG02
FIND D SVTOP G 6^%S2ERG02
IND I %FLI S %FLI=0 S TXT="INDEX OUT" D STR1 H 1 G 3
 S %FLI=1 G 3
TABN G:%PRHBR TAB1
TABN1 G:'$D(%SIMB) 810
 S %KK=%K F I=U:-1:1 S %OPOZ=0 S:U'=I %KK=$L(^(I)) D 801 Q:%OPOZ>0&(%KK>0)
 G 802
801 F JJ=0:0 S J=$F(^(I),%SIMB,%OPOZ) Q:J>%KK!(J=0)!(%KK=0)  S %OPOZ=J
 Q
802 S TXT="" S:I=1&'%OPOZ TXT=" NOT" S TXT=TXT_" FIND" D STR1 H 1 G 3:'%OPOZ
 S %OPOZ=%OPOZ-$L(%SIMB)-1
 S %Y=I-U+%Y,%X=%OPOZ-%K+%X,U=I,%K=%OPOZ I %X<RL,%X'<0,%Y<24,%Y>0 G 3
 S L=%OPOZ,R=L+RL-1 G M12
810 G READ:'%K S C=%K-%X,%K=%K-.1\10*10,%X=%K-C G:%K'<L 3
 S SDV=L-%K D SLEVO S SDV=60 G M12
 G READ
TAB G:%PRHBR TABN1
TAB1 G:'$D(%SIMB) 910
 S RAZ=%SIMB,J=%K+2 F I=U:1 Q:'$D(^(I))  S J=$F(^(I),RAZ,J) Q:J
 S TXT="" S:'J TXT=" NOT " S TXT=TXT_" FIND" D STR1 G 3:'J S J=J-$L(RAZ)-1
 S %Y=I-U+%Y,%X=J-%K+%X,U=I,%K=J I %X<RL,%X'<0,%Y<24 G 3
 S L=J,R=L+RL-1 G M12
910 S C=%K-%X,%K=%K\10+1*10 S:(%K+1)>%RMAX %K=%RMAX-1 S %X=%K-C G:%K'>R 3
 S SDV=%K-R D SPRAVO S SDV=60,RL=1+R-L,%Y=1 D P S %X=R-L,%K=R G M13
ENDS I '%PRHBR S S=$L(^S000($P,U)),%K=$S(S<L:L,S>R:R,1:S),%X=%K-L G 3
 I %PRHBR S %K=$S((%TOP-1)<L:L,(%TOP-1)>R:R,1:%TOP-1),%X=%K-L G 3
ENDL S S=$L(^S000($P,U)) G:S<R 3 S SDV=S-R D SPRAVO D P
 S %X=$S('%PRHBR:0,1:RL-1),%Y=1,RL=1+R-L,%K=L+%X D P
 S:$D(U1) U=U1 S:$D(Y1) %Y=Y1 K U1,Y1 S %K=S,%X=%K-L S SDV=60
 G 3
COR K %L1WE S %YY=19,%XX=0 X %POSIC W %chists,"<<LINE ",U,">>" S %S=^S000($P,U),%6=20
 D  S ^S000($P,U)=$S('%PRHBR:"",1:$J("",%RMAX-$L(%S)))_%S,%TOP=%RMAX-$L(%S) D SVTOP K %S,%6 I %Y>18 S U1=U,U=U-%Y+1,Y1=%Y S:U<1 U=1 G M12
 .N (%S,%6,%PRHBR,%RMAX,%GWUL)
 .I %PRHBR S %X1=0,%X2=%GWUL,%Y1=20,%Y2=23,%LS=%RMAX F %II=1:1:$L(%S) Q:$E(%S,%II)'=" "  S %S=$E(%S,%II,255)
 .D ^%L1C D @$S(%PRHBR:"^%L1WH",1:"^%L2ERSTR")
 .Q
 D P G 3
PGLN G 3:'L D SLEVO G M12
BK I '%PRHBR S %K=L,%X=0 G VNIZ
 S %K=R,%X=RL-1 G VNIZ
HOME G:%PRHBR HOMEH I L>0 S SDV=L D SLEVO S SDV=60 G M12
 S %K=0,%X=0 G 3
HOMEH ;
 S %K=(%K+RL-%X-1),%X=RL-1 G 3
PGUP G 3:U'>%Y D SVTOP S U=U-%Y-19 S:U'>0 U=1 G M12
PGRG G 3:(L+1)>(%RMAX-SDV) S:R+SDV>(%RMAX-1) SDV=%RMAX-1-R D SPRAVO S SDV=60 G M12
SPRAVO D SVTOP S L=L+SDV,U1=U,Y1=%Y,U=U-%Y+1,R=R+SDV Q
REST D SVTOP S %PROG="^%S2ERG1" D 18^%S2ERG03 G M21
VNIZE W %vverxe F I=1:1:23 Q:'$D(^(U-%Y+I))  W %vniz
 S:'$D(^(U-%Y+I)) I=I-1
 D SVTOP
 S U=U-%Y+I,%Y=I,%X=$S('%PRHBR:0,1:RL-1),%K=L+%X G M2
DELL F I=U:1 Q:'$D(^S000($P,I+1))  S ^(I)=^(I+1),^S000($P,I,"%TOP")=$G(^S000($P,I+1,"%TOP"))
 K ^S000($P,I) S %X=$S(%PRHBR:RL-1,1:0),%K=L+%X D P G M2
ADDL G 3:%Y'<23 D VIR D CREATS S %Y=%Y+1 D P G M2
ADD G:%K'<$L(^S000($P,U))!($L(^(U))=%RMAX) READ
 S ^(U)=$E(^S000($P,U),1,%K)_" "_$E(^(U),%K+1,%RMAX) D V G 3
PGDN G 3:'$D(^(U-%Y+21)) D SVTOP S U=U-%Y+21 G BEG+2
24 S $ZS="" X %chista S %ZT=$ZT U $P:(ECHO:WRAP:WIDTH=80)
 S ^ZE($P,"%ERG")=%TIP D ^%L1X
241 K ^ZE($P,"%ERG") S:$D(%ZT) $ZT=%ZT  G:$ZS=""!($ZV'["2.0") BEG X:%TIP="R" ^%ERG(1) Q  ; G BEG
ER24 W !,$ZS D ^%L1C S %PR="" G 24+1
XEC G 24
SAVE D SVTOP S %PROG="^%S2ERG1" D 26^%S2ERG03 G M21
KOD F J=1:1:$L(^S000($P,U)) S %SMB=$E(^(U),J) I $A(%SMB)<123,$A(%SMB)>96 S $E(^(U),J)=$C($A(%SMB)-32)
 S SDV=0 D SLEVO S SDV=60 G M12
096 G KOD
VVERX D SVTOP G:%Y=1 VIRA S U=U-1,%Y=%Y-1 G M2
VNIZ D SVTOP S U=U+1,%Y=%Y+1 G MAINA:%Y=24,M2
SVTOP Q:'$D(%PRHBR)  S ^S000($P,U,"%TOP")=%TOP I ^S000($P,U)
 Q
LEVO S:%K=0 %X=0 G READ:'%K I %X>0 S %K=%K-1,%X=%X-1 G 3
 S SDV=1 D SLEVO S SDV=60 D P G M13
SLEVO D SVTOP S L=$S(L>SDV:L-SDV,1:0),R=L+RL-1 S U1=U,U=U-%Y+1,Y1=%Y,%X=0,%Y=1 K X1 Q
SBROS G:^S000($P,U)=%SS BK S ^(U)=%SS D V G BK
V S %YY=%Y,%XX=0 X %POSIC W %chists D W(U) Q
VVERXE D SVTOP S U=U-%Y+1,%X=$S('%PRHBR:0,1:RL-1),%Y=1,%K=L+%X G M2
CHISTS I '%PRHBR S ^(U)=$E(^S000($P,U),1,%K) W %chists G 3
 S ^(U)=$J("",%K+1)_$E(^S000($P,U),%K+2,$L(^(U))) S %XX=0,%YY=%Y X %POSIC W $J("",%K+1) S %TOP=%K+1 G 3
CHISTE F I=U:-1:1 Q:$E(^(I),1)'=" "&($E(^(I),1)'="")
 S %LAB=$P(^(I)," ",1)
ZGE S TXT=" NUMBER ERASE LINE,BEGIN "_%LAB D STR1 K TXT
 W:U-I'=0 "+",U-I W " <ALL> " U $P:(ECHO:WRAP) R %COLUD  G:%COLUD=0 3
UD I %COLUD="" S ^(U)=$E(^S000($P,U),1,%K) D V X %chiste F I=U+1:1 G:'$D(^(I)) 3 K ^(I)
 I %COLUD'?1N.N W *7,"   *** ERROR !" H 2 G ZGE
 I '$D(^(U+%COLUD)) S %COLUD="" G UD
 F I=U:1 Q:'$D(^S000($P,I+%COLUD))  S ^(I)=^(I+%COLUD) S ^S000($P,I,"%TOP")=^S000($P,I+%COLUD,"%TOP") K ^S000($P,I+%COLUD)
 F I1=I:1 Q:'$D(^S000($P,I1))  K ^(I1)
 S %X=$S('%PRHBR:0,1:RL-1),%K=L+%X D P G M2
DEL ;
 I '%PRHBR G:%K>$L(^S000($P,U)) READ G:%K=$L(^(U)) 1271
 I '%PRHBR S ^(U)=$E(^S000($P,U),1,%K)_$E(^(U),%K+2,%RMAX) D V G 3
 ;------ %PRHBR
 G:%TOP'<%RMAX!(%K>R)!((%K+1)<%TOP) READ I (%K+1)=%TOP S ^S000($P,U)=$J("",%K+2)_$E(^S000($P,U),%K+3,%RMAX) D V S %K=%K+1,%X=%X+1,%TOP=%TOP+1 G 3
 S ^(U)=" "_$E(^S000($P,U),1,%K)_$E(^(U),%K+2,%RMAX) D V S %TOP=%TOP+1 G 3
1271 G READ:'%K I %X>0 S %K=%K-1,%X=%X-1
 S ^(U)=$E(^S000($P,U),1,%K) D V G 3
P S %YY=%Y,%XX=0 X %POSIC X %chiste W:%PRHBR!%FLH %HBR
 F I=0:1:23-%Y Q:'$D(^S000($P,I+U))  S %YY=I+%Y,%XX=0,$X=0 X %POSIC D W(I+U) W %chists
 W %vverxe,%chists Q
MAINA D CREATS
 I $D(^S000($P,1)) D W(U) W %vverxe,%chists S %Y=23 G M2
VIRA R ! S U=U-1 D VIR:'U,P:%Y=1 S:%Y>1 %Y=%Y-1 G M2
VIR F I=U+1:1 Q:'$D(^(I))
 F I=I:-1:U+2 S ^S000($P,I)=^S000($P,I-1) I %PRHBR S ^S000($P,I,"%TOP")=^S000($P,I-1,"%TOP")
 S U=U+1 K ^S000($P,U) D CREATS
 Q
W(U) ; 
 D W^%S2ERG(U)
 Q
 N ST S ST=$E(^S000($P,U),L+1,R+1)
 I '$D(%HBRY) W ST Q
 I %TYPCRT["VT" W $TR($TR(ST,%TES1,%TES2),%TEN,%THB) Q
 ;
 I %TYPCRT["PC" D  Q  ;; -- ZOC !
 .N STO S STO=$E(ST,L+1,R+1)
 .N JJ F JJ=1:1:$L(STO) D
 ..N SMB S SMB=$E(STO,JJ)
 ..W $$WC(SMB,1) Q
 ;;I $A(SMB)<96!($A(SMB)>122) W SMB Q
 ;;N A S A=$TR(SMB,%TES1,%TES2)
 ;;W $C($A(A)+128)
 Q
 ;
WC(%A,%PR) ;
 I $D(%HBRY),%A="," Q $C(250)
 I $D(%HBRY),%A="." Q $C(245)
 I $A(%A)>95,$A(%A)<123,$D(%HBRY) D
 .I $G(%PR) S %A=$C($A(%A)+128) Q
 .S %A=$C($A($TR(%A,%TES2,%TES1))+128)
 Q %A
 ;
MDRG ;
 I %PRHBR D  S ^(U)=$E(^S000($P,U),$L(%S)+1,(%K+1))_%S_$E(^S000($P,U),(%K+2),255) S %TOP=%TOP-$L(%S) D SVTOP S Y1=%Y,U1=U,X1=%X-$L(%S),U=U-%Y+1,%Y=1 G M12
 .S %S="" Q:%K'>1
 .S:(%K+1)-1<%TOP %TOP=(%K+1)-1 S %X=%K-L
 .S %XX=%X,%YY=%Y
 .S %LS=%XX I %LS>%TOP S %LS=%TOP Q:%LS'>0
 .N (%YY,%XX,%XMSG,%UPRCOD,%S,U,%RMAX,%LS) D ^%L1C
 .S %GET="++"_%YY_","_$S(%XX'<%LS:%XX-%LS+1,1:0)_"#++"_%LS_",E,I" D ^%L1GET
 ; .S %K=$S((%TOP-1)<L:L,(%TOP-1)>R:R,1:%TOP-1),%X=%K-L
 I '%PRHBR D  S ^(U)=$E(^S000($P,U),1,(%K+1)-1)_%S_$E(^S000($P,U),(%K+1),255) S Y1=%Y,U1=U,X1=%X,U=U-%Y+1,%Y=1 G M12
 .S S=$L(^S000($P,U)),%K=$S(S<L:L,S>R:R,1:S),%X=%K-L
 .S %XX=%X,%YY=%Y
 .N (%YY,%XX,%XMSG,%UPRCOD,%S,RL,U,%RMAX) D ^%L1C
 .S %S="" S %LL=$S(%RMAX-$L(^S000($P,U))>(RL-%XX):RL-%XX-1,1:%RMAX-$L(^S000($P,U))-1) Q:%LL<1
 .S %GET="++"_%YY_","_RL_"#++"_$S(%RMAX-$L(^S000($P,U))>(RL-%XX):RL-%XX-1,1:%RMAX-$L(^S000($P,U))-1)_",H,I" D ^%L1GET
ERXEC W !,"ERROR = ",$ZS S $ZS=%ZE G 24+1
ERCOM S TXT="ISN'T FUNCTION" D STR1 G 3
STR1 W %vverxe,%chists W %CLI S %YY=0,%XX=(RL-$L(TXT))\2+10 X %POSIC W $TR($TR(TXT,%TES1,%TES2),%TEN,%THB) X %XCL Q
FINDS K %SIMB S TXT="SEARCH KEY <TAB>. INPUT SIMBOL (<ENTER> - END SEARCH):" D STR1
 U $P:(ECHO:WRAP) R %SIMB  I %SIMB="" K %SIMB G 3
 I $A(%SIMB)<32 W *7,"  *** ERROR !" H 2 G FINDS
 G 3
ER W "   ???" X ^%ERG K %S2ERG Q
ERRRR D ^%L1C S %XX=0,%YY=23 X %POSIC W %chists,*7,"ERROR:",$ZS,!
 W " 'X ^%ERG' AND '$'" K %S2ERG Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
