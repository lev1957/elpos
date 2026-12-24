%L1MSGUP ; HEBREW TEXT -> ^m [ 31.05.04 18:02 ] [ 08/24/2000  6:23 PM ] [ 07/30/99  4:55 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY)
 ;
Z D ^%L1C U 0
 X %chista S %SAY=" PROGRAMM MESSAGES UPDATING " X %XMSGV
 W %ENG U $P:(ECHO:WRAP) S %FLG=0
 K QUIT D INT^%RSEL I $D(QUIT) W:'%FLG !,"NO ROUTINES SELECTED" G EXIT
 S PROG=""
C F  S PROG=$O(^UTILITY($J,PROG)) Q:PROG=""  D  Q:END
 .S END=0 X "K ^S000($P) ZL @PROG F I=1:1 Q:$T(+I)=""""  S T=$T(+I) S ^S000($P,I)=T"
 .F I=1:1 Q:'$D(^S000($P,I))  S A=^(I) D  Q:END
 ..S N="",UPD=0 F  S N=$O(^msg("R",PROG,N)) Q:N=""  S T=$G(^msg("I",N,1)) I $L(T) D  Q:END
 ...I $F(A,$$SOGR(T)) S UPD=1 D UPD
 ..I UPD W !,A,!,$TR($J("",60)," ","-") S ^S000($P,I)=A
 .Q:END
 .S PROG1=$C($A(PROG)+32)_$E(PROG,2,8)
 .W !,"SAVE "_PROG1_" ? (Y/N) <Y>" R SV Q:"YyFkh"'[SV
 .W "   - SAVED",!
 .X "ZR  X ""F I=1:1 Q:'$D(^S000($P,I))  ZI ^S000($P,I)"" ZS @PROG1"
 G Z
EXIT K ^S000($P) Q
 ;
UPD ;
 S P=0
UPDC ;
 S P=$F(A,""""_$$SOGR(T)_"""",P) I 'P Q
 S T1="^m("_N_")" S UPD=1
 W !,"<< "_PROG_"+"_(I-1)_" >>",%HBR,!,A,!
 S B=$E(A,1,P-3-$L($$SOGR(T)))_T1_$E(A,P,255)
 W B
 R !,"UPDATE ? (Y/N/.) <Y> ",OTB
 S:OTB="" OTB="Y" I OTB="."!(OTB="Q")!(OTB="^")!(OTB="q")!(OTB="u") S END=1 Q
 I OTB'="Y",OTB'="y",OTB'="h",OTB'="k" G UPDC
 S A=B S P=P-$L($$SOGR(T))+$L(T1)+1 G UPDC
 Q
SOGR(T) ;
 N J,T1 S T1="" F J=1:1:$L(T) D
 .I $E(T,J)="""" S T1=T1_"""""" Q
 .S T1=T1_$E(T,J)
 Q T1
