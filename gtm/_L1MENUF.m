%L1MENUF ; [ 16.12.03 10:22 ] [ 14.12.03 16:44 ] [ 10.06.03 23:11 ]
  I '$D(%L1M1("PROG")) G BG
  I '$D(^menu(%L1M1("PROG"))) G BG
  S %NEQ=0 D  G:%NEQ BG
  .N I F I=1:1 Q:'$D(@MAC@(I))  I @MAC@(I)'=$G(^menu(%L1M1("PROG"),"MM",I)) S %NEQ=1 Q
  I $D(^menu(%L1M1("PROG"),"VD",1)),%TYPCRT="PC" D  D PUT^%VIDEO("%VD",0,0,80,24,2) G M
  .N I S %VD="" F I=1:1 Q:'$D(^(I))  S %VD=%VD_^(I)
  N N S N="" F  S N=$O(^menu(%L1M1("PROG"),N))  Q:N=""  Q:N'?1N.N  W ^(N),!
M S N="" F  S N=$O(^menu(%L1M1("PROG"),N))  Q:N=""  Q:N'?1N.N  S ^VRM2($J,N)=^(N)
  D HB1 G STA
BG N %STRMAX S %STRMAX=1
  N %N S %N="" F  S %N=$O(MENU(%N)) Q:%N=""  I $L(MENU(%N))>%LL S %STRMAX=2 Q
  I %L1M1("DLST")=6 D ^%L1MENU6 D HEBR G STA
  I %L1M1("DLST")=8 D ^%L1MENU8 D HEBR G STA
  S %S00="32,22,12,2",%LL=15
VRM ;
  S %STR(1)=MENU(90),%VERT=%L1M1("VRT"),%SM=32 D ^%L1SHA            ; 01
  S %VERT=%L1M1("VRT")+6,%SM0=$P(%S00,",",$S(%L1M1("KOL")<5:%L1M1("KOL"),1:4))      ; 02
  F NUM=1:1:$S(%L1M1("KOL")<5:%L1M1("KOL"),1:4) D STR(NUM,1)
  S %SM0=$P(%S00,",",$S(%L1M1("KOL")<9:%L1M1("KOL")-4,1:4))                 ; 03
  I %L1M1("KOL")>4 S %VERT=%L1M1("VRT")+12 F NUM=5:1:$S(%L1M1("KOL")<9:%L1M1("KOL"),1:8) D STR(NUM,5)
  S %SM0=$P(%S00,",",%L1M1("KOL")-8)                                ; 04
  I %L1M1("KOL")>8 S %VERT=%L1M1("VRT")+18 F NUM=9:1:%L1M1("KOL") D STR(NUM,9)
LIN ;
  S %VERT=%L1M1("VRT")+3,$E(^VRM2($J,%VERT),40)=V21
  F I=%VERT+1:1:%L1M1("KOL")-1\4*6+%VERT+3 S $E(^(I),40)=V1
  I %L1M1("KOL")>1 F I=$S(%L1M1("KOL")=2:30,%L1M1("KOL")=3:20,1:11):1:$S(%L1M1("KOL")=2:50,%L1M1("KOL")=3:60,1:69) S $E(^(%VERT+2),I)=G1
  I %L1M1("KOL")>5 F I=$S(%L1M1("KOL")=6:30,%L1M1("KOL")=7:20,1:11):1:$S(%L1M1("KOL")=6:50,%L1M1("KOL")=7:60,1:69) S $E(^(%VERT+8),I)=G1
  I %L1M1("KOL")>9 F I=$S(%L1M1("KOL")=10:30,%L1M1("KOL")=11:20,1:11):1:$S(%L1M1("KOL")=10:50,%L1M1("KOL")=11:60,1:69) S $E(^(%VERT+14),I)=G1
  S STR=1,%LIN=%VERT+2 S %KKL=%L1M1("KOL") S:%L1M1("KOL")>4 %KKL=4 D 4
  I %L1M1("KOL")>4 D  S STR=2,%LIN=%VERT+2+6 S %KKL=%L1M1("KOL")-4 S:%L1M1("KOL")>8 %KKL=4 D 4
  .S $E(^(%LIN),40)=KR,$E(^(%LIN+1),40)=V1
  I %L1M1("KOL")>8 D  S STR=3,%LIN=%VERT+2+12 S %KKL=%L1M1("KOL")-8 D 4
  .S $E(^(%LIN),40)=KR,$E(^(%LIN+1),40)=V1
  D HEBR G STA
HEBR ;
  I %XMSG(0)'>1 D
  .F I=%L1M1("VRT")+8:6 Q:'$D(^VRM2($J,I))  D
  ..I $E(^(I),40)=$C(124) S $E(^(I),40)=$C(125)
  ..I %STRMAX>1 I $E(^(I+1),40)=$C(124) S $E(^(I+1),40)=$C(125)
  ..S DL=$L(^(I),RAZD)
  ..F I1=2:2:DL\2 D
  ...S AAA=$P(^(I),RAZD,I1)
  ...S $P(^(I),RAZD,I1)=$P(^(I),RAZD,DL+1-I1)
  ...S $P(^(I),RAZD,DL+1-I1)=AAA
  ...I %STRMAX>1 D
  ....S AAA=$P(^VRM2($J,I+1),RAZD,I1)
  ....S $P(^(I+1),RAZD,I1)=$P(^(I+1),RAZD,DL+1-I1)
  ....S $P(^(I+1),RAZD,DL+1-I1)=AAA
  ..I $E(^(I),40)=$C(125) S $E(^(I),40)=$C(124)
  ..I %STRMAX>1 I $E(^(I+1),40)=$C(125) S $E(^(I+1),40)=$C(124)
NUM ;
  S X="I $E(^(I),I1)=V1,$E(^(I+3),I1)=C(205) S NUM=NUM+1,$E(^(I+3),I1-1,I1)=$TR($J(NUM,2),"" "",C(205)) ; ,I1=I1-1"
  S NUM=0 F I=%L1M1("VRT")+6:6 Q:'$D(^VRM2($J,I))  D  I %CVET F I2=NUM:-1:NUM-%L1M1("DLST")+1 S RRR=I2_C(205) Q:^(I+3)'[RRR  S ^(I+3)=$P(^(I+3),RRR)_%L1M1("CEVA",6)_I2_%L1M1("CEVA",2)_C(205)_$P(^(I+3),RRR,2) ; O 17 U 17 W !,^(I+3) R R C 17
  .I %XMSG(0)'>1 F I1=80:-1:1 X X
  .I %XMSG(0)>1 F I1=1:1:80 X X
  S %L1M1("MIS")=$G(%L1M1("MIS"),0)
TYPE ;
  S RAZD=%L1M1("RAZD")
  I '$D(%L1M1("CEVA",9)) X %chista D
  .N %M,%L,%I,%NP S %TIM=$ZD($H,"24:60")
  .S %AT=""
  .S %SAY=%AT_"++25,"_(77-(80-$L(%AT)\2))_",H,I" X %XMSG X %XCL
  .;;S %SAY="   ["_$$^%L1DC($H,1)_" "_%TIM_"]++25,"_(79-(80-$L(%AT)\2))_",E" X %XMSG
  S ($Y,$X)=1 W *27,"["_(%L1M1("VRT")+1)_";1H" W %HBR
  ;W:$D(MENU(0)) $J(MENU(0),80-$L(MENU(0))\2+$L(MENU(0))) W !
  S I="" F  S I=$O(^VRM2($J,I)) Q:I=""  D  W !
  .I %TYPCRT["VT" W *27,"(0" D  S:$E($G(^(I)),40)=$C(124) $E(^(I),40)=" " Q
  ..I ^(I)'[RAZD W ^(I) Q
  ..F I1=1:1:$L(^(I),RAZD) D
  ...I $L(^(I),RAZD)>2 W:%TYPCRT["VT" *27,"(B" W $P(^(I),RAZD,I1) W:%TYPCRT["VT" *27,"(0"
  ...I I1'=$L(^(I),RAZD) W $C(120)
  .I %CVET S TO=0 W %L1M1("CEVA",0) D   W %L1M1("CEVA",0),$J(" ",80-II) Q
  ..F II=1:1:$L(^(I)) D  W EXT S TO=TT
  ...S TT=0 S EXT=$E(^(I),II) I $A(EXT)>178 S TT=2
  ...I TT=0 I TO=2!(TO=3) S TT=3
  ...I $A(EXT)>185,$A(EXT)<189 S TT=$S(TO=0:2,TO=4:2,1:4)
  ...;--- I EXT=RAZD S TT=$S(TO=0:2,TO=1:2,1:1)
  ...I ",179,191,193,194,196,197,218,"[(","_$A(EXT)_",") S TT=1
  ...I TO'=TT W %L1M1("CEVA",TT)
  .W ^(I)
HB1  W:%TYPCRT["VT" *27,"(B" S %HBRY=1
  W *27,"["_(%L1M1("VRT")-2)_";1H" S $X=1 W ?(81-$L(%L1M1("MENU"))\2),%L1M1("CEVA",7),%L1M1("MENU") X %XCL
  W %CL0
  Q
STA W:%TYPCRT["VT" *27,"(B"
  I $D(%L1M1("PROG")) D
  .N I F I=1:1 Q:'$D(@MAC@(I))  S ^menu(%L1M1("PROG"),"MM",I)=@MAC@(I)
  .S MAC1="^VRM2($J)",MAC2="^menu(%L1M1(""PROG""))" D ^%S1GC1
  I %TYPCRT="PC",$D(%L1M1("PROG")) D GET^%VIDEO("%VD",0,0,80,24,2) D
  .N %VD1,I S %VD1="" F I=1:1 S ^menu(%L1M1("PROG"),"VD",I)=$E(%VD,1,255) S %VD=$E(%VD,256,4096) Q:%VD=""
  Q
4  I %KKL=4 D
  .S $E(^(%LIN),40)=V11,$E(^(%LIN+1),40)=" "
  .S $E(^(%LIN),10)=UL,$E(^(%LIN),70)=UP
  .S $E(^(%LIN),30)=VV,$E(^(%LIN),50)=VV
  .F I=10,30,50,70 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
3  I %KKL=3 D
  .S $E(^(%LIN),40)=KR
  .S $E(^(%LIN),20)=UL,$E(^(%LIN),60)=UP
  .F I=20,40,60 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
2  I %KKL=2 D
  .S $E(^(%LIN),40)=V11,$E(^(%LIN+1),40)=" "
  .S $E(^(%LIN),30)=UL,$E(^(%LIN),50)=UP
  .F I=30,50 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
1  I %KKL=1 D
  .S $E(^(%LIN),40)=V1
  .S $E(^(%LIN+1),40)=V1,$E(^(%LIN+2),40)=V12
  Q
STR(NUM,BG) ;
 N %CHAST,%FRAZA,%DLG,%STR,%I
 S %FRAZA=MENU(NUM),%DLG=%LL D DELG^%L1SCPC
 F %I=1:1:2 Q:'$D(%CHAST(1,%I))  S %STR(%I)=%CHAST(1,%I)
 I '$D(%STR(2)),%STRMAX=2 S %STR(2)=""
 S %SM=NUM-BG*20+%SM0 D ^%L1SHA
 Q
