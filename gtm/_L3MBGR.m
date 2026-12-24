%L3MBGR(GL,NR,DLM,STG) ; %MBG GRAPH [ 29.12.00  6:16 AM ] [ 18.05.00  1:57 PM ] [ 17.05.00  5:10 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,GL,NR,DLM,STG) D ^%L1C
 S DL=78 K ^TMPS111($J),%S2V
 S CVG=%CV("YF")
 S KVD=$S(%TYPCRT="PC":$C(223),1:"=")
 S KVD2=$S(%TYPCRT="PC":$C(222),1:"-")
 S KVD3=$S(%TYPCRT="PC":$C(221),1:"[")
 S KVV=$S(%TYPCRT="PC":$C(179),1:"|")
 S STG1=$$SPA^%L1FRM(STG)
 S %S2V("TXT1")=STG1
 S NRA=$L(STG1,":")-NR-1
 D SUM I 'SUM S %SAY=" ! sxb bivdl zexyt` oi` . 0 `ed oezp k""dq " X %XMSGV(1) Q
 ;I %TYPCRT["VT" W *27,"(0"
 S N="" F  S N=$O(@GL@(N)) Q:N=""  S A=$P($G(^(N)),DLM,1,$L(STG1,":")-2) D
 .S SM=80-$L(STG1)\2+1
 .S TXT=" "_%LIGHT1_CVG_KVV_%CCL_$J("",SM-2)_$$MCH(A,DLM,STG1,":",NR) D S1
 .S VL=$P(A,DLM,NRA)
 .S DL1=$S('SUM:0,1:DL*VL/SUM)
 .I DL1>DL S DL1=DL+1
 .I DL1'<.75 S TXT=" "_KVV_$TR($J("",DL1)," ",KVD) D S2
 .I DL1<.75,DL1>.3 S TXT=" "_KVV_KVD2 D S2
 .;;I DL1'>.3,DL1>.1 S TXT=" "_KVV_KVD3 D S2
 .I DL1'>.3,DL1>0 S TXT=" "_KVV_KVV D S2
 .I DL1<0,DL1>-.3 S TXT=KVV_KVV D S2
 .I DL1'>-.3,DL1>-.7 S TXT=KVD2_KVV D S2
 .I DL1<-.7 S TXT=KVD_KVV D S2
 S %S2V("PRINT")=""
 S %S2V("PRINT","KOT")=$P(STG1,":",NR+1)_" itl sxb "
 S %S2V("PRINT","KOT",1)=$J("",SM)_$TR($J("",$L(STG1))," ","-")
 S %S2V("PRINT","KOT",2)=$J("",SM)_STG1
 S %S2V("PRINT","KOT",3)=%S2V("PRINT","KOT",1)
 S %S2V("RIGHT")=125
 X %chista
 D ^%S2VIEW
 ;I %TYPCRT["VT" W *27,"(B"
 K ^TMPS111($J)
 Q
SUM ;
 S SUM=0
 S N="" F  S N=$O(@GL@(N)) Q:N=""  S A=$G(^(N)) S SUM=SUM+$P(A,DLM,NRA)
 Q
S1 ;
 S ^TMPS111($J,$O(^TMPS111($J,9999999),-1)+1)=TXT
 Q
S2 ;
 S ^TMPS111($J,$O(^TMPS111($J,9999999),-1)+1)=%LIGHT1_CVG_TXT_%CCL
 Q
MENU(%SCRN) ;
 Q:'$D(^SCR(%SCRN,"G","REF"))
 Q:$G(^SCR(%SCRN,"G","REF"))'["("
 Q:'$D(^SCR(%SCRN,"G","RZD"))
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%SCRN) D ^%L1C
 S GL=^SCR(%SCRN,"G","REF")
 S STG=$$SPA^%L1FRM(^("STG")),RZD=^("RZD")
 I $E(GL,$L(GL))="," S GL=$E(GL,1,$L(GL)-1)
 I $E(GL,$L(GL))'=")" S GL=GL_")"
 S M(0)=" : sxbl oezp xegal `p "
 S M(1)=" d ` i v i "
 S J=1 K MI
 F I=2:1:$L(STG,":") D
 .I $G(^SCR(%SCRN,"G",I,"TYP"))'="N" Q
 .S J=J+1
 .S M(J)=$$SPA^%L1FRM($P(STG,":",$L(STG,":")-I))
 .S MI(J)=$L(STG,":")-I-1
 I '$D(M(2)) S %SAY=" ! g""eca mixtqn mipezp oi` " X %XMSGV(1) Q
 I '$D(M(3)) S %I=2 G GR
 S MAC="M"
 D ^%L2MENU Q:%I=1
GR D %L3MBGR(GL,MI(%I),RZD,STG)
 Q
MCH(%ST1,%D1,%ST2,%D2,%NR) ;
 N %MP,%I,%ST3,%SMB S %ST3=" "
 F %I=1:1:$L(%ST1,%D1) D
 .S %RV=$P(%ST1,%D1,$L(%ST1,%D1)-%I+1)
 .S %SMB=$$HBR^%L1FRM(%RV,$L($P(%ST2,%D2,%I+1)))
 .I %I=%NR S %SMB=%LIGHT1_CVG_%SMB_%CV("BF")_"*"_%CCL S %ST3=%ST3_%SMB
 .E  S %ST3=%ST3_%SMB_" "
 Q $E(%ST3,1,$L(%ST3)-1)
