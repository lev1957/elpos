W1BDSE1 ; [ 26.02.15 15:42 ] [ 25.03.14 15:59 ] [ 17.11.10 09:24 ] [
 S PATH=^W3MAIN("WEBL")
 S HIP=PATH_"w*.jsp"
 S I0=0
CYC S FL=$ZSEARCH(HIP) I FL'="" D BDK G CYC
 Q
BDK ;
 O FL:(REWIND:READONLY)
 F  U FL R A Q:$ZEOF  D
 .I A["serverExec" D
 ..R A1 I A1'["Trim" D
 ...U $P W !,FL,!,A,! S I0=I0+1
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
