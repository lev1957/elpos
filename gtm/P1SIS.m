P1SIS(CD) ;                           [ 05.02.09 12:24 ] [ 09.11.08 15:32 ] [ 02.01.08 13:38 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,CD,P3SSM) D ^%L1C
 N I1,SISM S I1=0 I $$NOTST(CD) Q 1
 I CD=1,$G(^P1PRM("PSW"))="" Q 1
 I CD=2,$G(^P1PRM("PSW2"))="" Q 1
 S SISM=0 I CD=2,$G(^P1PRM("PSW2")) S SISM=^("PSW2")
 I CD=3,$G(^P1PRM("PSW3")) S SISM=^("PSW3")
 I CD="B" S CD="lehial",SISM=^P1PRM("PSWBIT")
 I CD="H" S CD="dgpdl",SISM=^P1PRM("PSWHNH")
 I CD="H2" S CD="ztqep dgpdl",SISM=^P1PRM("PSWHNH2")
 I CD="HV" S CD="dxardl",SISM=^P1PRM("PSWHV")
 I CD="SISPTM" S CD="dxibn zgiztl",SISM=^P1PRM("SISPTM")
 I CD="LEVP" S SISM=^LEVP
 I CD="C" S CD="zipci dclwdl",SISM=^P1PRM("PSWCA")
 I CD="O" S CD="OTH ogley zgiztl",SISM=^P1PRM("POTH")
 I $D(P3SSM) S SIS=P3SSM G BDSIS
SIS K %S W *7 S I1=I1+1 S %SAY=" : "_CD_" `nqiq yiwdl `p " X %XMSGN
 ;;S %BE="*",%LS=12,%INV="" K CIST D ^%ZMSL
 S SIS=$$^%L1RSIS I SIS=0!(SIS="") Q 0
BDSIS ;
 I $L(SIS)=12 S SIS=+$E(SIS,3,10)
 I $L(SIS)=18 S SIS=+$E(SIS,6,13)
 I $P($G(^PL("BF")),"<>")=$E(SIS) S SIS=$E(SIS,2,20)
 I $P($G(^PL("BF")),"<>",2)=$E(SIS,$L(SIS)) S SIS=$E(SIS,1,$L(SIS)-1)
 I $$^P1SISALL(SIS) Q 1
 ;
 I SISM G BDK
 N I,CD1 S CD1=1 F I=1:1:CD-1 S CD1=CD1*10
 I CD1=1 S CD1=0
 S SISM=$G(^P1PRM("PSW"))+CD1
BDK I CD=1,$L($G(^P1PRM("PSW2"))),SIS=^P1PRM("PSW2") Q 1
 I CD<3,CD'="LEVP",$L($G(^P1PRM("PSW3"))),SIS=^P1PRM("PSW3") Q 1
 I SIS'=SISM,'$D(P3SSM) S %SAY=" ! dieby `nqiq " X %XMSGN(1) G:I1<3 SIS Q 0
 I SIS'=SISM,$D(P3SSM) Q 0
 Q 1
NOTST(CD) ;
 I CD="B",$G(^P1PRM("PSWBIT"))="" Q 1
 I CD="H",$G(^P1PRM("PSWHNH"))="" Q 1
 I CD="H2",$G(^P1PRM("PSWHNH2"))="" Q 1
 I CD="C",'$G(^P1PRM("PSWCA")) Q 1
 I CD="HV",'$G(^P1PRM("PSWHV")) Q 1
 I CD="SISPTM",'$G(^P1PRM("SISPTM")) Q 1
 I CD="LEVP",'$G(^LEVP) Q 1
 I CD="O",'$G(^P1PRM("POTH")) Q 1
 Q 0
