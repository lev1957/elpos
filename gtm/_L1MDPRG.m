%L1MDPRG(PORTN,UCI,PROG) ; [ 04.06.07 14:42 ] [ 13.05.07 12:15 ] [ 08.08.06 13:36 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,PORTN,UCI,PROG,%L1MDPRG,%L2NALAN)
 ;; --->  %L1MDPRG("ER"),%L1MDPRG("SYS")
 K ^L1MDPRG
 S %L1MDPRG("ER")=0
 M ^L1MDPRG=%L2NALAN
 S ^L1MDPRG("PORTN")=PORTN
 S ^L1MDPRG("PROG")=PROG
 S ^L1MDPRG("UCI")=UCI
 ;
 I $D(%L2NALAN("DEV")) D  Q
 .S ^L1MDPRG("DEV")=%L2NALAN("DEV")
 .S:$E(PROG)="^" PROG=$E(PROG,2,20)
 .U PORTN W $C(13),"cmd D ^"_PROG_$C(3)_$G(UCI)_$C(3,27,95)
 .S ^L1MDPRG("OU")="cmd D ^"_PROG_"(3)"_$G(UCI)_"(3,27,95)"
 .W $C(13)
 ;
 S SYS=0
 F RD=1:1:20 D  Q:SYS
 .H 1 W:RD>10 $C(13) D READ
 .S SYS=0
 .M ^L1MDPRG("INP")=INP
 .S N="" F  S N=$O(INP(N)) Q:N=""  D  Q:SYS
 ..I INP(N)["LOGON"!(INP(N)["UCI") S SYS=1 Q  ;--------- MSM
 ..I INP(N)["login" S SYS=2 Q  ;---------- LINUX
 ;
 I 'SYS S %L1MDPRG("ER")=1 Q
 S %L1MDPRG("SYS")=SYS
 S ^L1MDPRG("SYS")=SYS
 ;
 I SYS=1 U PORTN W $C(13) H 1 W UCI_":"_PROG_":180",$C(13) Q
 ;
 ;  ---------------- LINUX ------------------
 ;
 I SYS=2 D
 .H 1 U PORTN W "root",$C(10,13) H 1
 .D READ
 .H 1 U PORTN W "17101957",$C(10,13) H 1
 .D READ
 .H 1 D READ
 .S CMD=$S(UCI="MLY":"mly",1:"mumps")_":"_PROG
 .H 1 U PORTN W "mumps -r SERVMD """_CMD_"""",$C(10,13) H 1
 Q
READ N I,J K INP U PORTN S J=1 F I=1:1:1000 R *A:0 D
 .I A=10!(A=13)!(A=27) S J=J+1 Q
 .I A>0 S INP(J)=$G(INP(J))_$C(A)
 Q
