W1BDSE ; [ 12.07.20 19:13 ] [ 01.04.20 11:17 ] [ 20.05.19 07:57 ] 
 S PATH=^W3MAIN("WEBL")
 S HIP=PATH_"w*.jsp"
CYC S FL=$ZSEARCH(HIP) I FL'="" D BDK G CYC
 Q
BDK ;
 O FL:(REWIND:READONLY)
 F  U FL R A Q:$ZEOF  D
 .I A["serverExec",A'[" W ",A'["'W ",A'["""W " D
 ..U $P W !,FL,!,A,!
 C FL
 Q
 ;
JB ;
 S PATH=^W3MAIN("WEBL")
 S HIP=PATH_"w*.jsp"
CYC1 S FL=$ZSEARCH(HIP) I FL'="" D BDK1 G CYC1
 Q
 ;
BDK1 ;
 O FL:(REWIND:READONLY)
 F  U FL R A Q:$ZEOF  D
 .I A["w4",A[".jsp?",A'["JB=" D
 ..U $P W !,FL,!,A,!
 C FL
 Q
 ;
CHJB ;
 S PATH=$ZDIR
 S HIP=PATH_"W4*.m"
CYCJB S FL=$ZSEARCH(HIP) I FL'="" D BDKJB G CYCJB
 Q
BDKJB ;
 O FL:(REWIND:READONLY)
 F  U FL R A Q:$ZEOF  D
 .I A[" N (",A'["JB" D
 ..U $P W !,FL,!,A,!
 C FL
 Q
 ;
ZAHI ;
 S PATH=^W3MAIN("WEBL")
 S HIP=PATH_"w*.jsp"
CYCZH S FL=$ZSEARCH(HIP) I FL'="" D BDKZH G CYCZH
 Q
BDKZH ;
 S SH=0,SH1=0
 O FL:(REWIND:READONLY)
 F  U FL R A Q:$ZEOF  D
 .I A[" frame" S SH=SH+1
 I SH>2 U $P W !,FL,!,A,!
 C FL
 Q
 ;
IF ; 
 S PATH=^W3MAIN("WEBL")
 S HIP=PATH_"w*.jsp"
CYCIF S FL=$ZSEARCH(HIP) I FL'="" D BDKIF G CYCIF
 Q
BDKIF ;
 O FL:(REWIND:READONLY)
 F  U FL R A Q:$ZEOF  D
 .S A1=$P(A,")")
 .I A1[" if ",A1'["==",A1["=",A1'["!=",A1'[">=",A1'["<=" D
 ..U $P W !,FL,!,A,!
 C FL
 ;
JBARG ;
 S PATH=^W3MAIN("WEBL")
 S HIP=PATH_"w*.jsp"
CYCJBA S FL=$ZSEARCH(HIP) I FL'="" D BDKJBARG D:'OK&HTML  G CYCJBA
 .W FL,!
 Q
 ;
BDKJBARG ;
 N A S OK=0,HTML=0
 O FL:(REWIND:READONLY)
 F  U FL R A Q:$ZEOF  D  Q:OK
 .I A["w1jbarg",HTML S OK=1 Q
 .I A["html" S HTML=1
 C FL
 Q
 ;
ALERT ; 
 S PATH=^W3MAIN("WEBL")
 S HIP=PATH_"w*.jsp"
CYCAL S FL=$ZSEARCH(HIP) I FL'="" D BDKAL G CYCAL
 Q
BDKAL ;
 O FL:(REWIND:READONLY)
 F  U FL R A Q:$ZEOF  D
 .I $E(A,1,6)="alert(" D
 ..U $P W !,FL,!,A,!
 C FL
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
