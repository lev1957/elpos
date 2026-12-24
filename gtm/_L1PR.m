%L1PR ; PRINT PO KOMANDAM REDAKTIPOBANIA ; SHEER ; 17.02.94 [ 05/25/94  4:52 PM ]
  ; STR  ---  INPUT LINE
  S STR=$C(217)_"CEN"_$C(215)_"TR"_$C(215)_"OBKA "_$C(189)
  S STR=$C(217)_"CEN"_$C(215)_"TR"_$C(215)_"OBKA "
  S STR=$C(172)_"qkl`"
  S (CENT,SPACE,BRI,LINE,BOL)=0
  W !,STR,!
  Q
INP ; %GLO,%LL
  ; S IND="" F  S IND=$O(@%GLO@(IND)) Q:IND=""  S STR=^(IND) W $L(STR),! D 0
  O 3 U 3 S IND="" F   S IND=$O(@%GLO@(IND)) Q:IND=""  S STR=^(IND) D 0
  C 3 Q
  Q
0 S %LL=80,STR1="" S (CENT,SPACE,BRI,LINE,BOL,DBA,POD)=0
  I STR[$C(172)!(STR[$C(236)) G B
  I STR[$C(250)!(STR[$C(231)) G G
  I STR[$C(189)!(STR[$C(217)) G C
  I STR[$C(162)!(STR[$C(177)) G 2
  I STR[$C(196)!(STR[$C(239)) G POD
FOR ;
  F %EE=1:1:$L(STR) S %SYM=$E(STR,%EE) D
  .I $A(%SYM)=197!($A(%SYM)=215) S SPACE='SPACE Q  ; _" "_
  .I $A(%SYM)=172!($A(%SYM)=236) S BOL='BOL Q
  .I $A(%SYM)=241!($A(%SYM)=226) D Y Q
  .I $A(%SYM)=178!($A(%SYM)=163) W # Q
  .I $A(%SYM)=179!($A(%SYM)=161) S LINE='LINE Q  ; CHEREZ STROKU
  .I 'CENT W %SYM I SPACE W " "
  .I CENT S STR1=STR1_%SYM I SPACE S STR1=STR1_" "
  .Q
  I CENT W $J(STR1,$L(STR1)+(%LL-$L(STR1)\2)),!
  W ! I LINE W !
  Q
2 W $TR(STR,$C(162)_$C(177),"") W *13
  F I=1:1:$L(STR) D
  .I $A(STR,I)=162!($A(STR,I)=177) S DBA='DBA
  .E  W $S(DBA:$E(STR,I),1:" ")
  Q
POD W $TR(STR,$C(196)_$C(239),"") W *13
  F I=1:1:$L(STR) D
  .I $A(STR,I)=196!($A(STR,I)=239) S POD='POD
  .E  W $S(POD:"_",1:" ")
  Q
C ;
  S CENT=1
  S STR=$P(STR,$C(189),1)_$P(STR,$C(189),2)_$P(STR,$C(189),3)_$P(STR,$C(189),4)
  S STR=$P(STR,$C(217),1)_$P(STR,$C(217),2)_$P(STR,$C(217),3)_$P(STR,$C(217),4)
  D FOR S CENT=0
  Q
G ;
  S STR=$TR($$AA(STR),$C(250)_$C(231),"") W *27,"W1",$TR(STR,$C(231),""),*27,"W0",!
  Q
B ;
  S STR=$TR(STR,$C(172)_$C(236),"") S %L1BKV("MIL")=STR D 1^%L1BKV
  Q
Y ;
  ;
  ;
  ;
  ;
  Q
PERE ;
  K STR,XBOST,STR1,KOLPR,BSTAV,BST,DOP
  S %LL=79 ; %GLO - GLOBAL %NS - # STROKI, %NP - # POZICII, %LL - DLINA STROKI
  S STR=@%GLO@(%NS) S XBOST=" "_$$AA($E(STR,1,%NP)),STR=$E(STR,%NP+1,255)
  S @%GLO@(%NS)=$J(STR,%LL)
  F  S %NS=$O(@%GLO@(%NS)) Q:XBOST?." "  Q:%NS=""  S STR=^(%NS) Q:$E(STR,%LL-1,%LL)["  "  D
  .S STR=STR_XBOST S %NP=$L(STR)-%LL F %NP=%NP:1:79 Q:$E(STR,%NP)=" "
  .S XBOST=" "_$$AA($E(STR,1,%NP)),STR=$E(STR,%NP+1,255)
  .S @%GLO@(%NS)=$J(STR,%LL)
  I XBOST'?." " S POSL="" D  S ^(%NS)=$J(XBOST,%LL)
  .F  S POSL=$ZP(@%GLO@(POSL)) Q:POSL=%NS  S ^(POSL+1)=^(POSL)
  Q  ; ---- 25.05.94
  ; O 10 U 10 W !,%NP U 0
  S STR=@%GLO@(%NS) F %NP=%NP:1:79 Q:$E(STR,%NP)=" "
  ; U 10 W !,%NP R R C 10 ; STR,$J($L(STR),5)
  S XBOST=" "_$$AA($E(STR,1,%NP)),STR=$E(STR,%NP+1,255)
  ;W !,XBOST,$J($L(XBOST),5) W !,STR,$J($L(STR),5) R R C 17
LAB ;
  S STR1="",KOLPR=$L(STR," ")-1 G:'KOLPR LA
  S BSTAV=%LL-$L(STR),BST=BSTAV\KOLPR,DOP=BSTAV#KOLPR
  F I=1:1:KOLPR+1 S STR1=STR1_$P(STR," ",I)_$E($J("",30),1,BST)_$S(DOP>0:"  ",1:" ") S DOP=DOP-1
  S @%GLO@(%NS)=$E(STR1,1,%LL),@%GLO@(%NS,"%TOP")=0
  ;
LA S %NS=%NS+1,@%GLO@(%NS)=$J($$AA($G(@%GLO@(%NS)))_XBOST,79)
  S @%GLO@(%NS,"%TOP")=79-$L(@%GLO@(%NS))
  I $L(@%GLO@(%NS))>%LL S %NP=$L(@%GLO@(%NS))-%LL G PERE
  Q
  G:$O(@%GLO@(%NS))="" END
  S %NS=$O(@%GLO@(%NS)),STR=^(%NS) S STR=$$AA(STR)
  I $E(STR,$L(STR))=" " D  S @%GLO@(%NS)=$J(XBOST,%LL) G END
  .F IND=$ZP(@%GLO@("")):-1:%NS S @%GLO@(IND+1)=@%GLO@(IND) I $D(@%GLO@(IND,"%TOP")) S @%GLO@(IND+1,"%TOP")=@%GLO@(IND,"%TOP")
  S STR=STR_XBOST
  G:$L(STR)'>%LL END
  F I=2:1 Q:$L($P(STR," ",I,255))'>%LL
  S XBOST=" "_$P(STR," ",1,I-1),STR=$P(STR," ",I,255)
  G LAB
  Q
END ;
  ; S IND="" F  S IND=$O(@%GLO@(IND)) Q:IND=""  W !,^(IND)
  Q
PROBA ;
  S %LL=80
  N STR1,CENT,SPACE,BRI,LINE,BOL
  S %GLO="^SC(""SASA"")" W %HBR
  S IND="" F  S IND=$O(@%GLO@(IND)) Q:IND=""  S STR=$$AA(^(IND)) D 0
  Q
AA(INP) ;
1 I $E(INP)=" " S INP=$E(INP,2,$L(INP)) G 1
2 ; I $E(INP,$L(INP))=" " S INP=$E(INP,1,$L(INP)-1) G 2
  Q INP
AAA ;
  F I=1:1:$L(STR) W $A(STR,I)," "
  Q
SCEP ;  S %GLO="^SC(""SAS"")",%NS=7,%LL=80
  S %LL=79,Q=0
  S %NS=%NS-1 F  S %NS=$O(@%GLO@(%NS)) Q:'%NS  D  Q:Q="Q"
  .Q:'$O(@%GLO@(%NS))
  .I $O(@%GLO@(%NS+2)) S %SL=@%GLO@(%NS+2) I $E(%SL,$L(%SL)-1,$L(%SL))="  " S Q="Q"
  .S STR=$$AA(@%GLO@(%NS)) S STR=$$UDA(STR)
  .S %SLED=$$AA(^(%NS+1)) S %SLED=$$UDA(%SLED) D
  ..F II=$L(%SLED," "):-1 S PIC=$P(%SLED," ",II) Q:$L(PIC_" "_STR)>%LL  D
  ...S STR=PIC_" "_STR
  ..D RASH S STR=$P(%SLED," ",1,II)
  .S @%GLO@(%NS)=STR1,@%GLO@(%NS+1)=$J(STR,79)
  .S @%GLO@(%NS,"%TOP")=0,@%GLO@(%NS+1,"%TOP")=79-$L(STR)
  Q
  S STR=$$AA(@%GLO@(%NS)) S STR=$$UDA(STR) ; DELETE LISHNIX PROBELOV
  F I=%NS+1:1 Q:$G(@%GLO@(I))=""  S %SLED=$$AA(^(I)) S %SLED=$$UDA(%SLED) D
  .F II=$L(%SLED," "):-1 S PIC=$P(%SLED," ",II) Q:$L(PIC_" "_STR)>%LL  D
  ..S STR=PIC_" "_STR
  .D RASH S STR=$P(%SLED," ",1,II)
  .S @%GLO@(I-1)=STR1
  Q
UDA(ARG) ;
  N PIC S ARG1=""
  F PIC=1:1:$L(ARG," ") I $P(ARG," ",PIC)'="" S ARG1=ARG1_$P(ARG," ",PIC)_" "
  I $E(ARG,$L(ARG))'=" " S ARG1=$E(ARG1,1,$L(ARG1)-1)
  Q ARG1
RASH ;
  N I
  S STR1="",KOLPR=$L(STR," ")-1,BSTAV=%LL-$L(STR),BST=BSTAV\KOLPR,DOP=BSTAV#KOLPR
  F I=1:1:KOLPR+1 S STR1=STR1_$P(STR," ",I)_$E($J("",30),1,BST)_$S(DOP>0:"  ",1:" ") S DOP=DOP-1
  ; W !,STR1
  Q
