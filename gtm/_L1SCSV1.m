%L1SCSV ; DATA INPUT [ 01/18/93  2:59 AM ]
INP ; ------------------- INPUT
 U $P:(NOECHO:NOWRAP)
 K %L1MBS
 D ^%L1MBS
ISHUR ;
 S %GET="<ESC> - rval `l, 2 - rval, 1 - owzl" D N^%L1GET
 G:$G(%TO)="END" END G:%S=2 ZAP G INP
 Q
ZAP S @(FILE_"(STRING)")=%MBS("O",1)
 D KF D SF
 S IND=1,J=0
 F I=2:1:COLS S:%MBS("Z",I)["~" IND=IND+1,J=0 S J=J+1 S $P(@(FILE_"(STRING,IND)"),RZD,J)=%MBS("O",I)
END Q
SF Q:'$D(@(FILE_"(STRING)"))  S SSS=$P($G(@(FILE_"(STRING)")),RZD) I SSS'="" D
 .D KF
 .F I=1:1:$L(SSS," ") S IN=$P($P(SSS," ",I),RZD) I IN'="" D
 ..S IN1="" F JJ=1:1:$L(IN) S IN1=$E(IN,JJ)_IN1
 ..S @(FILE_"i(IN1,STRING)")=""
 Q
KF ;
 Q:$G(STRINGOLD)=""
 N STRING S STRING=STRINGOLD
 F I=1:1:$L($G(@(FILE_"(STRING)"))," ") S IN=$P($P($G(@(FILE_"(STRING)"))," ",I),RZD) I IN'="" D
 .S IN1="" F JJ=1:1:$L(IN) S IN1=$E(IN,JJ)_IN1
 .Q:IN1=""  K @(FILE_"i(IN1,STRING)")
 K STRINGOLD
 Q
