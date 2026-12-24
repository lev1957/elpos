%L2DAT U $P:(NOECHO:NOWRAP) ; DATE [ 08/02/91  9:52 AM ]
 S:'$D(%XX) %XX=$X-8 S:%XX<0 %XX=0 S %XX1=%XX
 S:'$D(%YY) %YY=$Y S:%XX>72 %XX=72 S:%YY>23 %YY=23
 X %POSIC S %TO=""
 S %S="" I $D(%L1DS) S %S=%L1DS
 W %ENG,%CLI,$J($E(%S,1,2),2) X %XCL W "."
 W %ENG,%CLI,$J($E(%S,3,4),2) X %XCL W "."
 W %ENG,%CLI,$J($E(%S,5,6),2)
VDD X %POSIC
 D VV G:%S="" END
 S %DD=$E(%S,1,2),%MM=$E(%S,3,4),%HH=$E(%S,5,6)
 S %DD=$TR(%DD," ",0)
 I %DD>31!(%DD<1) W *7 H 1 G %L1DAT
 S %MM=$TR(%MM," ",0)
 I %MM>12!(%MM<1) W *7 H 1 G %L1DAT
 S %HH=$TR(%HH," ",0)
 I %HH<90 W *7 H 1 G %L1DAT
 S %L1DAT=%HH_%MM_%DD
 S %L1DAT1=%DD_"."_%MM_"."_%HH
 K %HH,%MM,%DD G END
 -
VV U 0:(0::::65) S %I=1
VR R *A Q:A=13&($L(%S)=6!('$L(%S)))
 I A=13&($L(%S)=1) S A=$A(%S),%S=0 W *8,0 G VM
 I A=13&($L(%S)=3) S A=$A($E(%S,3)),%S=$E(%S,1,2)_"0" W *8,0 G VM
 G:A=13 VR
 I A=127!(A=8) G:%S="" VV S A=32 G:%I'>$L(%S) VM D  G VR
 .I $L(%S)=1 S %S="" W *8," ",*8 S %I=1 Q
 .S %S=$E(%S,1,%I-2)
 .I '(%I#2)!(%I>6) W *8," ",*8
 .E  W *8,*8," ",*8
 .S %I=%I-1
 I $L($ZB)=4,$D(%UPRCOD($ZB)),%UPRCOD($ZB)="LEVO" G:%I=1 VR S %I=%I-1 W *8 W:%I=2!(%I=4) *8 G VR
 I $L($ZB)=4,$D(%UPRCOD($ZB)),%UPRCOD($ZB)="PRAVO" G:%I>6!(%I-1>$L(%S)) VR S %I=%I+1 W %pravo W:%I=3!(%I=5) %pravo G VR
 I $L($ZB)=4,$D(%UPRCOD($ZB)),%UPRCOD($ZB)="VVERX" G:$L(%S)<6 VR S %TO="UP" Q
 I $L($ZB)=4,$D(%UPRCOD($ZB)),%UPRCOD($ZB)="VNIZ" G:$L(%S)<6 VR S %TO="DW" Q
 I A=0 R *A1:0 G VR
 I A=27 R *A1:0,*A2:0 G VR
 G:%I>6 VR I A<48!(A>57) G VR
VM S %S=$E(%S,1,%I-1)_$C(A)_$E(%S,%I+1,6) W $C(A)
 W:'(%I#2)&(%I<6) %pravo S %I=%I+1 G VR
 Q
 -
END X %XCL O 0:(:::::65) U $P:(NOECHO:NOWRAP) I $D(%ECHO) U $P:(ECHO:WRAP:WIDTH=80)
 Q
