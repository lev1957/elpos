%L1SCSV ; DATA INPUT       [ 31.05.09 16:01 ] [ 14.05.02  9:14 AM ] [ 29.06.01  9:51 AM ]
INP ; ------------------- INPUT
 U $P:(NOECHO:NOWRAP)
 K %L1MBS
 D ^%L1MBS
ISHUR ;
 D IS3^%L1GET
 G:$G(%TO)="END"!(%S=0) END G:%S=2!(%S=3) ZAP G INP
 Q
ZAP ;
 S @(FILE_"(STRING)")=%MBS("O",1)
 D KF D SF
 S IND=1,J=0
 F I=2:1:COLS S:%MBS("Z",I)["~" IND=IND+1,J=0 S J=J+1 S $P(@(FILE_"(STRING,IND)"),RZD,J)=%MBS("O",I)
END Q
SF ;--- INPUT: FILE,STRING,RZD
 ;---- OUTPUT:  S FILEi
 N IN,IN1,I,JJ,SSS
 Q:STRING=""
 Q:'$D(@(FILE_"(STRING)"))
 I '$D(RZD) N RZD S RZD="\"
 I FILE="^NAME" S SSS=$P($G(@(FILE_"(STRING,1)")),RZD) I SSS'="" D IND(SSS) Q
 S SSS=$P($G(@(FILE_"(STRING)")),RZD) I SSS'="" D IND(SSS)
 Q
IND(SSS) ;
 N I,IN,IN1 Q:$G(SSS)=""
 D:'$D(%L1SCSV("NOKF")) KF
 S SSS=$TR(SSS,"/.;,()""","       ")
 F I=1:1:$L(SSS," ") S IN=$P($P(SSS," ",I),RZD) I IN'="" D
 .D IN1
 .S @(FILE_"i(IN1,STRING)")=""
 Q
KF ;
 ;--- INPUT: FILE,STRING,RZD
 ;---- OUTPUT:  K FILEi
 N IN,IN1,I,JJ,SSS Q:STRING=""
 I '$D(RZD) S RZD="\"
 I FILE="^NAME" S SSS=$G(@(FILE_"(STRING,1)"))
 E  S SSS=$TR($G(@(FILE_"(STRING)")),"/.;,()""","       ")
 G KF2
KF1(FILE,STRING,SSS,RZD) ;
 N IN,IN1,I,JJ Q:$G(SSS)=""
KF2 ;
 F I=1:1:$L(SSS," ") S IN=$P($P(SSS," ",I),RZD) I IN'="" D
 .D IN1
 .Q:IN1=""  K @(FILE_"i(IN1,STRING)")
 ;K STRINGOLD
 Q
IN1 ;
 S:IN>0 IN=+IN I IN?1N.N!(IN?1U.U.P) S IN1=IN
 E  S IN1="" F JJ=1:1:$L(IN) S IN1=$E(IN,JJ)_IN1
 Q
