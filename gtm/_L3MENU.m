%L3MENU ; VT220 OR PC [ 27.03.08 10:07 ] [ 08/20/2000  2:38 PM ] [ 05/21/97  7:49 AM ]
 U 0 ;S:'$D(%CL0) %CL0=44
 I '$D(%POSIC) D ^%L1C
 W %HBR K %L3MOPT
 I '$D(MAC) W *7,!!?5,"*** HASN'T NAME ARRAY !" Q
 I $D(@MAC)<10 W *7,!!?5,"*** HASN'T DATA !" Q
 S %L1TXT=MAC_"(0)"
 S %M=MAC_"(%I)" S %LL=0
 ; S:'$D(%CL1) %CL1=46 S:'$D(%CL2) %CL2=44 S:'$D(%CL3) %CL3=37
 F %I=1:1 Q:'$D(@%M)  I $L(@%M)>%LL S %LL=$L(@%M)
 S %I1=%I-1 I %I1>19 U 0 W !,*7,"  *** ARRAY TOO LARGE (",%I1,")" S %I="" H 2 G END
 I '$D(%SM) S %SM=80-%LL-4\2
 I %SM<1!(%SM>70) S %SM=80-%LL-4\2
 S:%SM<3 %SM=3
 S %SMX=%SM S:'$D(%SMY) %SMY=23-%I1-4\2
 I %SMY>22 S %SMY=23-%I1-4\2
 S:%SMY<2 %SMY=2
 X:'$D(%CLEAR) %chista
 S %AT="" ;"03-5620172 .lh   n''ra ciixh oil`"
 I $D(^n($J)) S %AT=" b v n "
 S %SAY=%AT_"++0,"_(77-(80-$L(%AT)\2))_",H,I" X %XMSG
 I $D(@%L1TXT) S:'$D(%SMY0) %SMY0=2 S %SAY=@%L1TXT_"++"_%SMY0_","_(77-(80-$L(@%L1TXT)\2))_",H,I" X %XMSG
 D PHON F %I=1:1:%I1 S %XX=%SMX,%YY=%I+%SMY X %POSIC W %HBR,$J(@%M,%LL),%ENG
 S %XX=%SM,%YY=%SMY X %POSIC S %I=1 S:$D(%L2MN("IND")) %I=%L2MN("IND") D INV
CYC R *%A  I %A=27,%OPT=1 D DELAY R *%A1:0 D DELAY R *%B:0 G:%B>0 SERV I %A1<0 S %I=1 G END
 I %A=25 S %I=1 G END
 I %A=24 W *27,7 N %XXMNU,%YYMNU S %XXMNU=%XX,%YYMNU=%YY D ^%L1CLC W *27,8 S %XX=%XXMNU,%YY=%YYMNU X %POSIC S $X=%XX,$Y=%YY G CYC
 I %A=13 G END
 I $L($ZB)>3,$D(%UPRCOD($ZB)) S %B=$G(@("%"_%UPRCOD($ZB))) G SERV
 I %A=27 G SERV
 G CYC
END S %L3MOPT=@%M K %A,%B,%M,@MAC,%LL,%I1,%B1,%B2
 W %ENG W *27,*91,0,"m"
 I '$D(%CLEAR) X %chista
 E  S %XX=0,%YY=%SMY-2 X %POSIC,%chiste
 K %SM,%SMX,%SMY W:$D(%HBRY) %HBR
 Q
 ;-
SERV G:%B'=%VVERX&(%B'=%VNIZ)&($C(%B)'?1N.N) CYC
 ;I %B=%VVERX S:%I=1 %I="" G:%I="" END D CL S %I=%I-1 W %vverx D INV G CYC
 I %B=%VVERX G:%I=1 VNM D CL S %I=%I-1 W %vverx D INV G CYC
 ;I %B=%VNIZ S:%I=%I1 %I="" G:%I="" END D CL S %I=%I+1 W %vniz D INV G CYC
 I %B=%VNIZ G:%I=%I1 VVM D CL S %I=%I+1 W %vniz D INV G CYC
 G:$C(%B)<1!($C(%B)>%I1) CYC
 S %B1=$C(%B),%B2=%I-%B1
 I %B2<0 D CL S %I=%B1,%pn=-%B2-1 X %vverxn D INV G CYC
 I %B2>0 D CL S %I=%B1,%pn=%B2-1 X %vnizn D INV G CYC
 ;-
CL W *27,*91,0,"m" S %XX=%SMX,%YY=%I+%SMY X %POSIC W %HBR,$J(@%M,%LL),%ENG Q
 ;-
INV W *27,*91,7,"m" S %XX=%SMX,%YY=%I+%SMY X %POSIC W %HBR,$J(@%M,%LL),%ENG Q
 ;-
PHON ;
 W %ENG W *27,*91,0,"m"
 S %XX=%SM-1,%YY=%SMY+1 ;S %XX=%SM-3,%YY=%SMY-2
 ;W "%YY=",%YY,"  %XX=",%XX,"   %I1=",%I1,"  %LL+4=",%LL+4
 ; W $C(27,91),%YY,";",%XX,";",%YY+%I1+1,";",%XX+%LL+4,"b"
 S Y1=%YY,X1=%XX,Y2=%YY+%I1+1,X2=%XX+%LL+4
 D RBUA
 Q
CVET W $J("",%LL+4)
 I $D(%CL0) W *27,*91,%CL0,"m"
 E  W *27,*91,0,"m"
 Q
VNM D CL S %I=%I1,%pn=%I1-1 X %vnizn D INV G CYC
VVM D CL S %I=1,%pn=%I1-1 X %vverxn D INV G CYC
 Q
RBUA ; INPUT X1,X2,Y1,Y2
 S %L1RBCL="" D ^%L1RBUA
 Q
DELAY I %TYPCRT="PC1" F %II=1:1:%DELAY
 Q
