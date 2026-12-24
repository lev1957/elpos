%S2ERG03 ; SAVE/REST
18 N C,C1
 U $P:(NOECHO:NOWRAP:ESCAPE) R *C
 I $A($E($ZB))=27 S C="" X "F %JJ=2:1:$L($ZB) S C=C_$A($E($ZB,%JJ))" I $D(%UPRCOD(C)) S C=%UPRCOD(C) G M
 I $C(C)="G"!($C(C)="g") S %NLAB=$O(%LABOLD($G(%NLAB)),-1) G:%NLAB="" EXIT D  S %X=0,%Y=1 G EX
 .S %STROKA=%LABOLD(%NLAB)-1
 .S %LAB=%STROKA+(%TIP="R") S U=%LAB,L=0,R=L+%GWUL,%K=L K %STROKA,%STROKA1,%LAB,%E
 ;
 I $C(C)="L"!($C(C)="j")!($C(C)="l") D ^%S2ERGLP G EXIT:$D(%G)<11 S %COLVS=%G D VIR1 D  N NS F I=1:1:%G S NS=I+U-1 S ^(NS)=$E($G(^(NS))_$G(%G(I)),1,255) D TOP
 .I $G(%PRHBR)'=1 S %K=L,%Y=%Y+1,%X=0 Q
 .S %Y=%Y+1,%X=RL-1,%K=L+%X Q
 ;
 I $C(C)="H"!($C(C)="h")!($C(C)="i") D  S U1=U,Y1=%Y,X1=%X,U=U-%Y+1,%Y=1,%X=0 D @("P"_%PROG) S U=U1,%Y=Y1,%X=X1 K U1,Y1,X1,%PP G EX
 .S %L1WE="" S %YY=19,%XX=0 X %POSIC W %chists,"<<LINE ",U,">>"
 .S %S=^(U),%6=20
 .N %I,%S1,%N S %S1=$P(%S,"^m(",1)
 .F %I=2:1:$L(%S,"^m(") S %N=$P($P(%S,"^m(",%I),")") D
 ..S %TXT="" S:%N %TXT=$G(^m(%N)) S %S1=%S1_""""_%TXT_""""_$P($P(%S,"^m(",%I),")",2,25)
 .S %S=%S1
 .D ^%L1WE ;;I %Y>18 S U1=U,U=U-%Y+1,Y1=%Y S:U<1 U=1
 .S %GET="<ENTER>" D N^%L1GET
 .
 I $C(C)="R"!($C(C)="x")!($C(C)="r") S ^S000($P,U)=$$PEREST(^S000($P,U)) G EX
 ;
 I $C(C)=1 S %LABOLD($O(%LABOLD(""),-1)+1)=U
 ;
 I $C(C)="M"!($C(C)="m")!($C(C)="v") N %PP D  I $D(%PP) S U1=U,Y1=%Y,X1=%X,U=U-%Y+1,%Y=1,%X=0 D @("P"_%PROG) S U=U1,%Y=Y1,%X=X1 K U1,Y1,X1,%PP
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,U,%K,%PP) D ^%L1C
181 .S %GET="LABEL:#8" D VE^%L1GET
 .I %S="?"!(%TO="F7") X "W ! X %chista ZP %S2ERGM" R !!?40,"<ENTER>",Y S %PP="" G 181
 .Q:%S=""
 .S %MACRO=" "_$P($T(@(%S_"^%S2ERGM"))," ",2,255)
 .I '$D(^S000($P,U)) S ^(U)=""
 .I $L(^(U))+$L(%MACRO)'>255 S ^(U)=$E(^(U),1,%K)_%MACRO_$E(^(U),%K+1,255)
 ;
 I $C(C)="W" D
 .D ^%L1TS
 .N I F I=1:1 Q:'$D(^S000($P,I))  S ^(I)=$TR(^(I),TS1,TS0)
 .S L=0,R=L+%GWUL,%K=L
 .S U1=U,Y1=%Y,X1=%X,U=U-%Y+1,%Y=1,%X=0
 G EX
 ;
M I C="ADDL" G EXIT:%Y'<23 S TXT="HOW MANY LINES <3> " D @("STR1"_%PROG) U $P:(ECHO) R %COLVS U $P:(NOECHO:NOWRAP:ESCAPE) S:%COLVS="" %COLVS=3 G:%COLVS'?1N.N EXIT D VIR1 S %K=L,%X=0,%Y=%Y+1 G EX
 G EXIT:$D(%Z)<11 I C="VNIZ" S %COLVS=%Z D VIR1 D  N NS F I=1:1:%Z S NS=I+U-1 S ^(NS)=$E($G(^(NS))_$G(%Z(I)),1,255) D TOP
 .I $G(%PRHBR)'=1 S %K=L,%Y=%Y+1,%X=0 Q
 .S %Y=%Y+1,%X=RL-1,%K=L+%X Q
 ;
 I C="LEVO" N %TOP F I=1:1:%Z S NS=I+U-1 D:'$D(^(NS)) CREATS D GTOP S ^(NS)=%Z(I)_$E($G(^(NS)),%TOP,255) D TOP
 I $G(%PRHBR)=1 G EX
 ;
 I C="PRAVO" F I=1:1:%Z S NS=I+U-1 D:'$D(^(NS)) CREATS S ^(NS)=^(NS)_$J("",%K-$L(^(NS)))_%Z(I) D TOP
 ;
 I C="VVERX" F I=1:1:%Z S NS=I+U-1 D:'$D(^(NS)) CREATS S ^(NS)=$E(^(NS),1,%K)_$J("",%K-$L(^(NS)))_%Z(I)_$E(^(NS),%K+1,999) D TOP
EX D @("P"_%PROG)
EXIT U $P:(NOWRAP:NOECHO:ESCAPE) Q
 ;------------------------- CTRL + Z ------------------------
26 S %GET="SAVE LINE[,COLUMN] <1>#7" D VE^%L1GET S C=%S
 S:C="" C=1 G:C="-" EXIT G 26:C'?.N.",".N
 G:C'=0 260 K %Q S %Q("Z")=" ERASE OLD ARRAY :",%Q("X")=10,%Q("Y")=0 W *13,%chists D ^%S1ASK
 K:YES %Z G EXIT
260 I $D(%Z) S YES=0 F J=0:0 Q:"123"[YES&($L(YES)=1)  S %GET="    OLD ARRAY: ERASE - 1,LOOK  - 2,TO ADD - 3 <1>#1" D VE^%L1GET S YES=%S S:YES="" YES=1
 I $D(%Z) K:YES=1 %Z I YES=2 W # X "F J=1:1 Q:'$D(%Z(J))  W !,%Z(J)" R !!?40,"PRESS <ENTER>",YES S U1=U,Y1=%Y,X1=%X,U=U-%Y+1,%Y=1,%X=0 D @("P"_%PROG) S U=U1,%Y=Y1,%X=X1 K U1,Y1,X1 G 260
 S:'$D(%Z) %Z=0 S I=999.3 S:C["," I=+$P(C,",",2) S C=+C
 F J=1:1:C Q:'$D(^S000($P,U+J-1))  D  S:I'=999.3 %S=%S_$J("",I-$L(%S)) S %Z(%Z+J)=$TR(%S,$C(9)," ")
 .I $G(%PRHBR)'=1 S %S=$E(^(U+J-1),%K,%K+I) Q
 .S %TOP=^(U+J-1,"%TOP") I ^S000($P,U+J-1)
 .I %K+2-I>%TOP S %TOP=%K+2-I
 .S %S=$E(^(U+J-1),%TOP,%K+1) Q
 S %Z=%Z+J-'$D(%Z(%Z+J)) K:'%Z %Z G EXIT
 Q
DELAY ;
 F I=1:1:500
 Q
TOP Q:$G(%PRHBR)'=1
 S SS=$J($E(^(NS),$L(^(NS))-%RMAX+1,255),%RMAX) F II=1:1:$L(SS) Q:$E(SS,II)'=" "
 S ^(NS,"%TOP")=II-($E(SS,II)'=" ")
 S ^S000($P,NS)=SS
 Q
VIR1 N I F I=1:1 Q:'$D(^S000($P,I))
 N NS
 F I=I+%COLVS-1:-1:U+%COLVS+1 S ^S000($P,I)=^S000($P,I-%COLVS) I $G(%PRHBR)=1 S ^S000($P,I,"%TOP")=$G(^S000($P,I-%COLVS,"%TOP")) I ^S000($P,I)
 F I=U+1:1:U+%COLVS S NS=I D CREATS
 S U=U+1
 Q
CREATS I $G(%PRHBR)'=1 S ^(NS)="" Q
 S ^(NS)=$J("",%RMAX),^(NS,"%TOP")=%RMAX I ^S000($P,NS)
 Q
GTOP I $G(%PRHBR)'=1 S %TOP=1 Q
 S %TOP=^(NS,"%TOP") I %TOP>(%K+1) S %TOP=%K+1
 I $O(^S000($P,NS))
 Q
PEREST(%S) ;
 N %I,%I0,%FLEQ,%FLKV,%ST,%MP,%ST1,%S1
 S %FLEQ=0,%FLKV=0,%I=0,%I0=1,%ST="",%S1=""
BP S %I=%I+1 I %I>$L(%S) D:$L(%ST) PRST Q %S1
 I $E(%S,%I)="=",%FLKV D:'%FLEQ S1 G:'%FLEQ BP D ST G BP
 I $E(%S,%I)="=",'%FLKV S %FLEQ=1 D S1 G BP
 I '%FLEQ D S1 G BP
 I $E(%S,%I)="""" S %FLKV='%FLKV D ST G BP
 I $E(%S,%I)=" ",%FLKV D ST G BP
 I $E(%S,%I)'=" " D ST G BP
 I $E(%S,%I)=" ",'%FLKV D PRST S %S1=%S1_" " G BP
 Q
ST S %ST=%ST_$E(%S,%I)
 Q
S1 S %S1=%S1_$E(%S,%I)
 Q
PRST ;
 N %J,%J1,%ST3,%ST1,%ST2 S %ST2=""
 I %ST["_" D
 .F %J=1:1:$L(%ST,"_") S %ST1(%J)=$P(%ST,"_",%J)
 .S %J1=1 F %J=1:1 Q:'$D(%ST1(%J))  D
 ..I %ST1(%J)["^m(" S %J1=%J1+1,%ST3(%J1)=%ST1(%J),%J1=%J1+1 Q
 ..S %ST3(%J1)=$G(%ST3(%J1))_%ST1(%J)_"_"
 .S %J1="" F  S %J1=$O(%ST3(%J1)) Q:%J1=""  I $E(%ST3(%J1),$L(%ST3(%J1)))="_" S %ST3(%J1)=$E(%ST3(%J1),1,$L(%ST3(%J1))-1)
 .S %J1=99999 F  S %J1=$O(%ST3(%J1),-1) Q:%J1=""  S %ST2=%ST2_%ST3(%J1)_"_"
 I %ST'["_" S %ST2=%ST_" "
 S %S1=%S1_$E(%ST2,1,$L(%ST2)-1) S %I0=%I S %ST=""
 S %FLEQ=0
 Q
