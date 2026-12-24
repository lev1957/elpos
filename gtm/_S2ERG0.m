%S2ERG S %S2ERG="" ;   [ 29.12.23 09:51 ] [ 28.12.23 19:28 ] [ 13.12.20 14:27 ] 
BEG S $ZE="ERRRR^%S2ERG" S %GWUL=78 K %HBRY W %ENG
 I $G(^ERGDOS) S $ZDATA("ERGDOS")=1
 E  S $ZDATA("ERGDOS")=0
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^%L1X"
 K U1,Y1 S:'$D(%FLV) %FLV=1 S:'$D(%FLI) %FLI=0
 S SDV=60,%FHBR=0 S:'$D(%TIP) %TIP="R"
 W %vverxe,%chists
M11 S:'$G(U) U=1 S:'$D(^S000($P,U)) ^S000($P,U)="" S:'$D(L) L=0 S:'$D(R) R=L+%GWUL S:'$D(%FLC) %FLC=0
M12 W *27,"[1;24r"
 D:$D(TXT) STR1 S %X=0,%Y=1,RL=1+R-L,%K=L U $P:(NOECHO:NOWRAP:ESCAPE) D P
M13 S:$D(U1) U=U1 S:$D(Y1) %Y=Y1 S:$D(X1) %X=X1 S %K=L+%X K U1,Y1,X1
M2 I '$D(^S000($P,U)) S ^(U)=""
 S %SS=^(U) U $P:(NOECHO:NOWRAP:ESCAPE)
 ;;S %SAY=" HELP - <CTRL>+<F1> " X %XMSGN
3 U $P:(NOECHO:NOWRAP:ESCAPE)
 W:%FLI %vverxe,%LIGHT1,%CV("RF"),"+",U,":",$L(^S000($P,U)),":",%K+1,":",%Y,":",%X+1,"   " X %XCL ;,%chists
 S %YY=%Y,%XX=%X X %POSIC
READ D ^%L1MSGBR I '$D(^S000($P,U)) S ^(U)=""
 U $P:(NOECHO:NOWRAP:ESCAPE)
 R *C:1 E  G READ
 S ZB="",ZB0=$ZB
 F %JJ=2:1:$L($ZB) S ZB=ZB_$A($E($ZB,%JJ))
 I ZB=9191 R *C1:0 I C1>0 S ZB=ZB_C1
 I $D(%UPRCOD(ZB)),$A($E(ZB0))=27 G @%UPRCOD(ZB)
 I $A($E(ZB0))=27,ZB=113 G ESC
COM I $D(%UPRCOD(C)) G @%UPRCOD(C)
 K %NOVSV
 I C=215 K %HBRY S %FHBR=0 R *D:1 W $C(C,D) S C=D-48,%NOVSV=1 G READ0
 I C>223,C<251 S C=C-128
 I '$$ERGDOS,C<127,C>31,'%FLV G READ1 ; *** 28/12/23
 I $$ERGDOS,C>31,'%FLV G READ1 ; *** 28.12.23
 G ERCOM:C<32&(C-31)&(C-29)
READ0 I %FLV G:%K'<$L(^(U))!($L(^(U))=400) READ1 S ^(U)=$E(^(U),1,%K)_" "_$E(^(U),%K+1,400) D V S %XX=%X,%YY=%Y X %POSIC
READ1 S ^(U)=$E(^(U),1,%K)_$$SMB(C)_$E(^(U),%K+2,400)
 D
 .Q:$G(%NOVSV)
 .;;I $D(%HBRY),C=44 W $C(250) Q
 .W $$WC($C(C),"I")
 K %NOVSV G:%FHBR 3
 ;
PRAVO I %X<(RL-1) S %K=%K+1,%X=%X+1 G 3
 S SDV=1 D SPRAVO S SDV=60,%K=%K+1,RL=1+R-L,%Y=1 D P G M13
MET G ^%S2ERG01 ;
MDRG ;
 G HBR
27 ;
ESC S %XX=20,%YY=23 X %POSIC W ! X %XCL U $P:(ECHO:WRAP) K %S2ERG,%LABOLD Q
INS S TXT="INSERT" D STR1 I '%FLV S %FLV=1,%GTV="" H 1 G 3
 I %FLV S %FLV=0 K %GTV S TXT="OVERLAY" D STR1 H 1 G 3
HBR I '$D(%HBRY) S %HBRY="" S TXT="HEBREW TEXT" D STR1 S %HBRY="",%FHBR=1 S X1=%X,Y1=%Y,U1=U S U=U-%Y+1 G M12
 S %FHBR=0 K %HBRY S TXT="ENGLISH" D STR1 S X1=%X,Y1=%Y,U1=U S U=U-%Y+1 G M12
 G M12
HELP ;
 X "ZL %S2ERGH K ^TMPS111($J) N I,J,T,TH S J=0 F I=2:1 Q:$T(+I)=""""  S T=$T(+I),TH=$E(T,2,4) S:TH=""\R\""!(TH=""\G\"") T="" ""_$P(T,TH,2,20) I TH'=""\R\""&(TH'=""\G\"")!(TH=(""\""_%TIP_""\"")) S J=J+1,^TMPS111($J,J)=T" D  G BEG
 .S %SAY=" EXIT FROM HELP - <ESC> " X %XMSGN
 .N L S L=0 D ^%S2VIEW X %XCL
2 G 3:%Y'<23 D VIR S %K=L,%X=0,%Y=%Y+1 D P G 3
MOD G 5^%S2ERG02
FIND G 6^%S2ERG02
IND I %FLI S %FLI=0 S TXT="INDEX OUT" D STR1 H 1 G 3
 S %FLI=1 G 3
TABN G:'$D(%SIMB) 810 S %KK=%K F I=U:-1:1 S %OPOZ=0 S:U'=I %KK=$L(^(I)) D 801 Q:%OPOZ>0&(%KK>0)
 G 802
SMB(C) ;
 N SMB I $D(%HBRY) D  Q SMB
 .I $$ERGDOS D  Q
 ..I C<96!(C>122),C'=44,C'=46 S SMB=$C(C) Q  ; *** 28/12/23
 ..I C=44 S SMB=$C(154) Q  ; ***
 ..I C=46 S SMB=$C(149) Q  ; ***
 ..S SMB=$TR($C(C),%TES2,%TES1)  ; ***
 ..S SMB=$C($A(SMB)+32) ; ***
 .
 .; -- OLD --
 .I C=46 S SMB=$C(117) Q
 .S SMB=$TR($C(C),%TES2,%TES1)
 ;
 Q $C(C)
 ;
 ;
W(U) ;
 ;W %LIGHT1,%CV("CF")
 N ST,STO,STH S ST=$G(^S000($P,U)),%FLC=0,STH=""
 D W1(ST)
 Q
 ;
W1(ST) ;
 I '$D(L) S L=0
 I '$D(R) S R=79
 I '$D(%HBRY) S STO=$E(ST,L+1,R+1) G WE
 ;
 D  Q  ;I %TYPCRT["PC" D  Q  ;; -- ZOC !
 .S STO=$E(ST,L+1,R+1)
 .N JJ F JJ=1:1:$L(STO) D
 ..N SMB S SMB=$E(STO,JJ)
 ..W $$WC(SMB,1) Q
 ;
 I '$D(TSS) D ^%L1TS
 S STO=$TR($E(ST,L+1,R+1),TS0,$S($G(%XMSG(0))<1:TSS,1:TS1)) G WE
WE I '$D(%W1JSP) W STO Q
 N JJ F JJ=1:1:$L(STO) W $$WC($E(STO,JJ))
 Q
 ;
WH ; 
 N JJ F JJ=1:1:$L(STH) D
 .N SMB S SMB=$E(STH,JJ)
 .I ($A(SMB)<96)!($A(SMB)>122) W SMB Q
 .I $G(^ERGDOS) W $C($A(SMB)+32) Q
 .W $C(215,$A(SMB)+48)
 S STH=""
 Q
 ;
WC(%A,%PR) ;
 I '$$ERGDOS,$D(%HBRY),$A(%A)=44,$G(%PR)="I" Q $C(250)  ; *** OLD 28.12.23
 I '$$ERGDOS I $D(%HBRY),$A(%A)=46,$G(%PR)="I" Q $C(245)  ; *** OLD
 I $$ERGDOS,$D(%HBRY),$A(%A)=44,'$G(%PR) Q $C(154)  ; *** NEW
 I $$ERGDOS,$D(%HBRY),$A(%A)=46,'$G(%PR) Q $C(149)  ; *** NEW
 ;
 I $A(%A)>95,$A(%A)<123 D
 .I $D(%HBRY) D
 ..I $$ERGDOS D  Q
 ...I '$G(%PR) S %A=$TR(%A,%TES2,%TES1) ; *** NEW
 ...S %A=$C($A(%A)+32) ; *** NEW
 ..
 ..I $G(%PR) S %A=$C($A(%A)+128) Q
 ..S %A=$C($A($TR(%A,%TES2,%TES1))+128)
 Q %A
 ;
WC0(%A,%PR) ;
 I $A(%A)>95,$A(%A)<123,$D(%HBRY) D
 .I $G(%PR) S %A=$C($A(%A)+128) Q
 .S %A=$C($A($TR(%A,%TES2,%TES1))+128)
 I %A="<"!(%A=">")!(%A=":")!(%A="/")!(%A="!")!(%A="&")!(%A="_") W %LIGHT1,%CV("CF"),%A,%CCL G WCE
 I $G(%FLC)!(%A="""") W %LIGHT1,%CV("CF"),%A,%CCL G WCE
 I %A=")"!(%A="(")!(%A="[")!(%A="]") W %LIGHT1,%CV("CF"),%A,%CCL G WCE
 I %A="," W %LIGHT1,%CV("CF"),%A,%CCL G WCE
 I %A="=" W %LIGHT1,%CV("CF"),%A,%CCL G WCE
 I %A="'" W %LIGHT1,%CV("YF"),%A,%CCL G WCE
 W %A
WCE Q ""
 ;
801 F JJ=0:0 S J=$F(^(I),%SIMB,%OPOZ) Q:J>%KK!(J=0)!(%KK=0)  S %OPOZ=J
 Q
802 S TXT="" S:I=1&'%OPOZ TXT=" NOT" S TXT=TXT_" FOUND" D STR1 G 3:'%OPOZ
 S %OPOZ=%OPOZ-$L(%SIMB)-1
 S %Y=I-U+%Y,%X=%OPOZ-%K+%X,U=I,%K=%OPOZ I %X<RL,%X'<0,%Y<24,%Y>0 G 3
 S L=%OPOZ,R=L+RL-1 G M12^%S2ERG
810 G READ:'%K S C=%K-%X,%K=%K-.1\10*10,%X=%K-C G:%K'<L 3
 S SDV=L-%K D SLEVO S SDV=60 G M12
TAB I '$D(%SIMB) G 910
 S RAZ=%SIMB,J=%K+2 F I=U:1 Q:'$D(^(I))  S J=$F(^(I),RAZ,J) Q:J
 S TXT="" S:'J TXT=" NOT " S TXT=TXT_" FOUND" D STR1 G 3:'J S J=J-$L(RAZ)-1
 S %Y=I-U+%Y,%X=J-%K+%X,U=I,%K=J I %X<RL,%X'<0,%Y<24 G 3
 S L=J,R=L+RL-1 G M12^%S2ERG
910 G READ:%K>330 S C=%K-%X,%K=%K\10+1*10,%X=%K-C G:%K'>R 3
 S SDV=%K-R D SPRAVO S SDV=60,RL=1+R-L,%Y=1 D P S %X=R-L,%K=R G M13
ENDS S S=$L(^(U)),%K=$S(S<L:L,S>R:R,1:S),%X=%K-L G 3
ENDL S S=$L(^(U)) G:S<R 3 S SDV=S-R D SPRAVO D P
 S %X=0,%Y=1,RL=1+R-L,%K=L D P
 S:$D(U1) U=U1 S:$D(Y1) %Y=Y1 K U1,Y1 S %K=S,%X=%K-L S SDV=60
 G 3
COR K %L1WE S %YY=19,%XX=0 X %POSIC W %chists,"<<LINE ",U,">>" S %S=^(U),%6=20
 ;%L2STR
 D ^%L1WE S ^(U)=%S K %S,%6 I %Y>18 S U1=U,U=U-%Y+1,Y1=%Y S:U<1 U=1 G M12
 D P G 3
PGLN G 3:'L D SLEVO G M12
BK S %K=L,%X=0 G VNIZ
HOME I L>0 S SDV=L D SLEVO S SDV=60 G M12
 S %K=0,%X=0 G 3
PGUP G 3:U'>%Y S U=U-%Y-19 S:U'>0 U=1 G M12
 .S %LABOLD($O(%LABOLD(""),-1)+1)=U
PGRG G 3:L>295 D SPRAVO G M12
SPRAVO S L=L+SDV,U1=U,Y1=%Y,U=U-%Y+1,R=R+SDV Q
REST S %PROG="^%S2ERG" D 18^%S2ERG03 G 3
VNIZE W %vverxe F I=1:1:23 Q:'$D(^(U-%Y+I))  W %vniz
 S:'$D(^(U-%Y+I)) I=I-1
 S U=U-%Y+I,%Y=I,%K=L,%X=0 G M2
DELL X "F I=U:1 Q:'$D(^(I+1))  S ^(I)=^(I+1)" K ^(I) S %X=0,%K=L D P G M2
ADDL G 3:%Y'<23 D VIR S %K=L,%X=0,%Y=%Y+1 D P G 3
ADD G:%K'<$L(^(U))!($L(^(U))=400) READ
 S ^(U)=$E(^(U),1,%K)_" "_$E(^(U),%K+1,400) D V G 3
PGDN G 3:'$D(^(U-%Y+21)) S U=U-%Y+21 G BEG+2
 .S %LABOLD($O(%LABOLD(""),-1)+1)=U
24 S $ZE="" X %chista S %ZT=$ZT
 S ^ZE($P,"%ERG")=%TIP D ^%L1X
241 K ^ZE($P,"%ERG") G:$ZE=""!($ZV'["2.0") BEG X:%TIP="R" ^%ERG(1) Q  ; G BEG
ER24 W !,$ZS D ^%L1C S %PR="" G 24+1
XEC G 24
SAVE S %PROG="^%S2ERG" D 26^%S2ERG03 G 3
KOD F J=1:1:$L(^(U)) S %SMB=$E(^(U),J) I $A(%SMB)<123,$A(%SMB)>96 S $E(^(U),J)=$C($A(%SMB)-32)
 S SDV=0 D SLEVO S SDV=60 G M12
096 G KOD
VVERX G:%Y=1 VIRA S U=U-1,%Y=%Y-1 G M2
VNIZ S U=U+1,%Y=%Y+1 G MAINA:%Y>22,M2
LEVO G READ:'%K I %X>0 S %K=%K-1,%X=%X-1 G 3
 S SDV=1 D SLEVO S SDV=60 G M12
SLEVO S R=R-$S(L>SDV:SDV,1:L),L=$S(L>SDV:L-SDV,1:0) S U1=U,U=U-%Y+1,Y1=%Y Q
SBROS G:^(U)=%SS BK S ^(U)=%SS D V G BK
V S %YY=%Y,%XX=0 X %POSIC W %chists D W(U)
 Q
VVERXE S %K=L,U=U-%Y+1,%X=0,%Y=1 G M2
ENDF D DELAY R *%A:%WAIT D DELAY R *%A:%WAIT F I=U+1:1 Q:'$D(^(I))
 S U=I-20 S:U<1 U=1 S L=0 G M11
BEGF S U=1,L=0 G M11
CHISTS S ^(U)=$E(^S000($P,U),1,%K) W %chists G 3
CHISTE F I=U:-1:1 Q:$E(^(I),1)'=" "&($E(^(I),1)'="")
 S %LAB=$P(^(I)," ",1)
ZGE S TXT=" NUMBER ERASE LINE,BEGIN "_%LAB D STR1 K TXT
 W:U-I'=0 "+",U-I W " <ALL> " U $P:(ECHO:WRAP) R %COLUD U $P:(NOECHO:NOWRAP:ESCAPE) G:%COLUD=0 3
UD I %COLUD="" S ^(U)=$E(^(U),1,%K) D V X %chiste F I=U+1:1 G:'$D(^(I)) 3 K ^(I)
 I %COLUD'?1N.N W *7,"   *** ERROR !" H 2 G ZGE
 I '$D(^(U+%COLUD)) S %COLUD="" G UD
 F I=U:1 Q:'$D(^(I+%COLUD))  S ^(I)=^(I+%COLUD) K ^(I+%COLUD)
 F I1=I:1 Q:'$D(^(I1))  K ^(I1)
 S %X=0,%K=L D P G M2
DEL G:%K>$L(^(U)) READ G:%K=$L(^(U)) 1271
 S ^(U)=$E(^(U),1,%K)_$E(^(U),%K+2,400) D V G 3
1271 G READ:'%K I %X>0 S %K=%K-1,%X=%X-1
 S ^(U)=$E(^(U),1,%K) D V G 3
P S %YY=%Y,%XX=0 X %POSIC X %chiste I $O(^S000($P,1))
 F I=0:1:23-%Y Q:'$D(^(I+U))  D
 .S %YY=I+%Y,%XX=0 X %POSIC D W(I+U) X %XCL W %chists
 D STR1 Q
 ;W %vverxe,%chists Q
MAINA S:'$D(^(U)) ^(U)="" 
 I $D(^S000($P,1)) W $C(27),"E" D W(U) W %vverxe,%chists S %Y=23 G M2
VIRA R ! S U=U-1 D VIR:'U,P:%Y=1 S:%Y>1 %Y=%Y-1 G:$L($G(^(U))) M2
 ;S:C=164 S=$L(^(U)),%K=$S(S<L:L,S>R:R,1:S),%X=%K-L G M2
 S S=$L(^(U)),%K=$S(S<L:L,S>R:R,1:S),%X=%K-L G M2
VIR F I=U+1:1 Q:'$D(^(I))
 X "F I=I:-1:U+2 S ^(I)=^(I-1)" S U=U+1,^(U)=""
 Q
VIR1 F I=1:1 Q:'$D(^(I))
 X "F I=I+%COLVS-1:-1:U+%COLVS+1 S ^(I)=^(I-%COLVS)"
 X "F I=U+1:1:U+%COLVS S ^(I)=""""" S U=U+1 Q
ERXEC W !,"ERROR = ",$ZE S $ZE=%ZE G 24+1
ERCOM S TXT="ISN'T FUNCTION" D STR1 G 3
STR1 Q:'$D(TXT)  W %vverxe,%chists S %YY=0,%XX=16 X %POSIC D WT^%S2ERG02("YF",TXT) K:'$D(TXT(1)) TXT X %XCL
 Q
FINDS K %SIMB S TXT="SEARCH KEY NOW <TAB>. ENTER STRING FOR SEARCH :" D STR1
 U $P:(ECHO:WRAP) R %SIMB U $P:(NOECHO:NOWRAP:ESCAPE) I %SIMB="" K %SIMB G 3
 I $A(%SIMB)<32 W *7,"  *** ERROR !" H 2 G FINDS
 G 3
ER W "   ??? "_$P($ZE,">")_">",!! K  X ^%ERG K %S2ERG Q
ERRRR D ^%L1C S %XX=0,%YY=23 X %POSIC W %chists,*7,"ERROR:",$ZE,!
 I $ZE["PGMOV" K
 W " NAME ROUTINE :$" K %S2ERG Q
DELAY F %IJK=1:1:10000
 Q
 ;
ERGDOS() ; 
 I $ZDATA("ERGDOS")=1 Q 1 
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
