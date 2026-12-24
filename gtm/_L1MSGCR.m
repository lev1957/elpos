%L1MSGCR ; [ 31.05.04 18:02 ] [ 08/24/2000  7:25 PM ] [ 07/30/99  4:46 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 S KV=""""
 ;;S X(1)="I T[""%SAY=""!(T[""%GET="") X X(2)"
 S X(1)="I T?.E1L.E X X(2)"
 ;;S X(2)="F I1=2:2:30 S TXT=$P(T,KV,I1) I $L(TXT),TXT?.E1A.A.E X:'$D(^msg(""T"",TXT)) X(4),X(3) X:$D(^msg(""T"",TXT)) X(5)"
 S X(2)="N J,FLKV,FLKV1,FLKV2 S FLKV=0,FLKV2=0,TXT="""" F J=1:1:$L(T) S J1=J,FLKV1=0 X:$E(T,J1)=KV&'FLKV X(10) I 'FLKV1 S:$E(T,J1)=KV&FLKV&($E(T,J1+1)=KV) J=J+1 X:$E(T,J1)=KV&($E(T,J1+1)'=KV)&FLKV X(11) X:FLKV X(12)"
 ;;S X(2)="N J,FLKV,FLKV1,FLKV2 S FLKV=0,FLKV2=0,TXT="""",J1=0 F  S J1=J1+1 Q:J1>$L(T)  S FLKV1=0 X:$E(T,J1)=KV&'FLKV X(10) X:$E(T,J1)=KV&($E(T,J1-1)'=KV)&FLKV X(11) X:FLKV X(12)"
 S X(3)="I OK S IND=$O(^msg(""I"",99999),-1)+1,^msg(""I"",IND,1)=TXT,^msg(""T"",TXT)=IND"
 S X(4)="S OK=0 F I2=1:1:$L(TXT) I $A($E(TXT,I2))>96 S OK=1 Q"
 S X(5)="S IND=^msg(""T"",TXT) S ^msg(""I"",IND,PROG)=KV_KV,^msg(""R"",PROG,IND)=KV_KV"
 S X(10)="S FLKV=1,FLKV1=1,J1=J1+1"
 S X(12)="S TXT=TXT_$E(T,J1)"
 S X(11)="S FLKV=0,FLKV2=0 X X(111) S TXT="""""
 S X(111)="I $L(TXT),TXT?.E1A.A.E X:'$D(^msg(""T"",TXT)) X(4),X(3) X:$D(^msg(""T"",TXT)) X(5)"
 ;
 X %chista S %SAY=" MESSAGES FILE CREATING " X %XMSGV
 S %FLG=0 K %DEV
 W !! N $ZT S $ZT="S zr=$R X ^ZT ZG "_$ZL_":ER"
Z U 0 W %ENG U $P:(ECHO:WRAP) K QUIT D INT^%RSEL I $D(QUIT) W:'%FLG !,"NO ROUTINES SELECTED" G EXIT
 S PROG=""
C F  S PROG=$O(^UTILITY($J,PROG)) Q:PROG=""  D
 .X "ZL @PROG F I=1:1 Q:$T(+I)=""""  S T=$T(+I) X X(1)"
 .W !?20,$J(PROG,8),"  - PROCESSED"
 G Z
EXIT Q
 ;
ER ;
 I $F($ZS,"<NOPGM>") W !,"ROUTINE: ",PROG," NOT FOUND." G C
 G Z
VID ;
 ;---- INPUT : T , OUTPUT - TXT
 S KV=""""
 S X(10)="S FLKV=1,FLKV1=1"
 S X(12)="S TXT=TXT_$E(T,J)"
 S X(11)="S FLKV=0,FLKV2=0 W !,TXT S TXT="""""
 N J S FLKV=0,FLKV2=0,TXT=""
 F J=1:1:$L(T) S J1=J,FLKV1=0 X:$E(T,J1)=KV&'FLKV X(10) I 'FLKV1 D
 .S:$E(T,J1)=KV&FLKV&($E(T,J1+1)=KV) J=J+1
 .X:$E(T,J1)=KV&($E(T,J1+1)'=KV)&FLKV X(11)
 .X:FLKV X(12) D DEB
 Q
DEB W !,"J=",J,"  ",$E(T,J),"  ","  FLKV=",FLKV,"  TXT=",TXT," ----- ",T H 1
 Q
