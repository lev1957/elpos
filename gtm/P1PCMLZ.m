P1PCMLZ ;                        [ 04.01.14 14:43 ] [ 08.12.06 05:12 ] [ 12.09.06 15:20 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,DAT,P1X,DOCH,SGIRATJOM,MEK)
 I $G(P1X),P1X=2!(P1X>4) Q  ;
 N DOCH1 S DOCH1=DOCH N DOCH S DOCH=$S(DOCH1="Y":"X",1:DOCH1)
 Q:$G(DOCH)=""
 K KAZAR I $G(^P1PRM("KZR")) S KAZAR=""
 I $D(P1X("SCR")) S NOPC=""
 ;
 D ^%L1C,^P1IN,MDP^P1PC,^PLUINP
 S GLBL=$S('MRK:"^TOT(DAT)",1:"^TOT(DAT,MRK)")
 ;
 I $D(SGIRATJOM),DOCH="Z" S GLBL="^Z1(DAT,NZ)" S NZ=$G(^Z)+1
 S (SPDN,SBTL,SSHER,SHNH,SSOAD,SHZM,STIP)=0
 S (SSHERHB,SHNHCIB,SHNHHB,SZICHB,SPDNHB,SBTLHB,SHSB,SSOADHB)=0
 S STZ="" D STZ
 ;;I $G(P1X)=1!($G(P1X)=3)!(DOCH1="Z")!(DOCH1="Y"),$D(%MDP) D
 .S STZ=$J("",10)_%MDP("B")_$S(DOCH1="Z":"- Z - ",DOCH1="Y":"- Y -",1:"- X -")_%MDP("N") D STZ
 .S %TIM=$ZD($H,"24:60") S STZ=%TIM_" "_$$^%L1DC($H,1)_" xewn zwtd jix`z" D STZ
 .S STZ="" D STZ
 S STZ=$J("",6)_$$^%L1DC(DAT,1)_"-l mixvln g""ec " D STZ
 D KAV
 F I=1:1 Q:'$D(^TEMP($P,I))  D
 .S ST=^(I)
 .D PRS^%L1FRM(ST,"MLZ\NAME\SHER\BTL\HNH\ZIC\TIP\PDN\SOAD\HZM\PDNHB","\")
 .
 .I $G(P1X("MLZ")),+$G(P1X("MLZ"))'=+MLZ Q
 .S SBTL=SBTL+BTL,SSHER=SSHER+SHER,SHNH=SHNH+HNH,SHZM=SHZM+HZM,SSOAD=SSOAD+SOAD
 .S STZ="" D STZ
 .S SM1=1,STZ=$G(%MDP("B"))_$$HBR^%L1FRM(NAME,12)_" "_$J(MLZ,5)_$G(%MDP("N")) D STZ K SM1
 .S STZ="" D STZ
 .;
 .I $G(^P1PRM(DOCH,"HZM")) D
 ..S STZ="      zepnfd itl g""ec " D STZ
 ..D KAV
 ..S STZ=$J(PDN+$S($G(^P1PRM("MLZ")):ZIC-SHER,1:0)-$S('$G(^P1PRM("TIPNT")):TIP,1:0),8,2)_$S($G(^P1PRM("MLZ")):" : mihixt zexikn",1:" : melyzl") D STZ S SPDN=SPDN+PDN
 ..S STZ=$J(BTL,8,2)_" : milehia" D STZ
 ..S STZ="" D STZ
 ..S STZ=$J(HZM,8)_" : zepnfd zenk" D STZ
 ..S STZ=$J(SOAD,8)_" : micreq" D STZ
 ..I SOAD S STZ=$J(PDN/SOAD,8,2)_" : creql rvenn" D STZ
 ..S STZ="" D STZ
 .;
 .I $G(^P1PRM(DOCH,"HSB"))!$G(P1X("MLZ")) D
 ..S STZ="   zeipeayg itl g""ec " D STZ
 ..D KAV S CHSB=0,SOADHB=0
 ..N DD S DD=$$^%L1DC(DAT,4) S N="" F  S N=$O(^P1HBI(DD,N)) Q:N=""  I $G(^(N)) S HZ=+$G(^P1HB(N)) I HZ S ML=$P(^P1HZ(HZ),"\",18) I +ML=+MLZ,'$G(^P1HZ(HZ,"TM")) S CHSB=CHSB+1,SOADHB=SOADHB+$P(^P1HZ(HZ),"\",24) S:$G(^P1HBI(DD,N))["^" CHSB=0,SOADHB=0
 ..S STZ=$J(PDNHB,8,2)_" : ehp mileawz" D STZ S SPDNHB=SPDNHB+PDNHB
 ..S SHERHB=$G(@GLBL@("DMSH",1,MLZ))
 ..S BTLHB=$G(@GLBL@("BIT",1,MLZ))
 ..S HNHCIB=$G(@GLBL@("CIBHN",1,MLZ))
 ..S HNHHB=$G(@GLBL@("MIN",1,MLZ))+$G(@GLBL@("MIN2",1,MLZ))-HNHCIB
 ..I $D(KAZAR) S NOPC=""
 ..S STZ=$J(SHERHB,8,2)_" : zexy inc" D STZ S SSHERHB=SSHERHB+SHERHB
 ..I $G(^P1PRM("COEF")) S STZ=$J(SHERHB*^P1PRM("COEF"),8,2)_" : xvln ly zexy inc" D STZ
 ..S STZ=$J(BTLHB,8,2)_" : milehia" D STZ S SBTLHB=SBTLHB+BTLHB
 ..S STZ=$J(HNHHB,8,2)_" : zegpd" D STZ S SHNHHB=SHNHHB+HNHHB
 ..I HNHCIB S STZ=$J(HNHCIB,8,2)_" : 'qeaiq' zegpd" D STZ S SHNHCIB=SHNHCIB+HNHCIB
 ..I '$D(P1X("SCR")) K NOPC
 ..I '$G(^P1PRM("TIPNO")) S STZ=$J(TIP,8,2)_" : "_$$TIPPS^P1TOT("") D STZ
 ..S STIP=STIP+TIP
 ..I $D(KAZAR) S NOPC=""
 ..S STZ=$J(ZIC,8,2)_" : miekif" D STZ
 ..S STZ=$J(PDNHB+ZIC+BTLHB+HNHHB-$S($G(^P1PRM("BRTDM")):0,1:SHERHB),8,2)_" : ehexa k""dq" D STZ
 ..S STZ="" D STZ
 ..I '$D(P1X("SCR")) K NOPC
 ..S STZ=$J(CHSB,8)_" : zeipeayg zenk" D STZ S SHSB=SHSB+CHSB
 ..S STZ=$J(SOADHB,8)_" : micreq 'qn" D STZ S SSOADHB=SSOADHB+SOADHB
 ..I SOADHB S STZ=$J(PDNHB-$S('$G(^P1PRM("TIPNT"))&'$G(^P1PRM("TIPNO")):TIP,1:0)/SOADHB,8,2)_" : creql rvenn" D STZ
 ..S STZ="" D STZ
 .;
 .I $G(^P1PRM(DOCH,"TSH"))!$G(P1X("MLZ")) D
 ..S STZ=" melyz irvn` itl g""ec " D STZ
 ..D KAV
 ..S STZ=$J($G(@GLBL@("F",1,MLZ)),8,2)_" : onefn" D STZ
 ..I $G(^PL("MATB")) D
 ...N SM1,MZM,SUMMTB,N,I
 ...S SM1=0 S MZM=$G(@GLBL@("F",1,MLZ))
 ...S STZ="" D STZ S SUMMTB=0,N="",I=0
 ...F  S N=$O(@GLBL@("MTB",N)) Q:N=""  D
 ....N A S A=$G(@GLBL@("MTB",N,MLZ))
 ....N SHAAR S SHAAR=1 I A S SHAAR=$P(A,"!",2)/A
 ....S I=I+1 S STZ=$J(A*SHAAR,7,2)_" = "_$J(SHAAR,7,3)_" *"_$J(+A,7,2)_" : "_$J($P($G(^P1SUGM(N)),"\",2),5) D STZ
 ....S SUMMTB=SUMMTB+(A*SHAAR)
 ...S STZ=$J(MZM-SUMMTB,7,2)_$J("",19)_" :   g""y" D STZ
 ...S STZ="" D STZ
 ..I '$G(^P1PRM("TIPNO")),$G(^P1PRM("TIPNT")) S STZ=$J($G(@GLBL@("T",1,MLZ)),8,2)_" : "_$$TIPPS^P1TOT("") D STZ
 ..S STZ=$J($G(@GLBL@("G",1,MLZ)),8,2)_" :  wiy" D STZ
 ..S STZ=$J($G(@GLBL@("Z",1,MLZ)),8,2)_" : yelz" D STZ
 ..S STZ=$J($G(@GLBL@("V",1,MLZ)),8,2)_" :  `""k "_$J($G(@GLBL@("V#",1,MLZ)),3,0) D STZ
 ..S STZ=$J($G(@GLBL@("H",1,MLZ)),8,2)_" : dtwd "_$J($G(@GLBL@("H#",1,MLZ)),3,0) D STZ
 ..S STZ="" D STZ
 ..S STZ=$J($G(@GLBL@("F",1,MLZ))+$G(@GLBL@("G",1,MLZ))+$G(@GLBL@("Z",1,MLZ))+$G(@GLBL@("V",1,MLZ))+$G(@GLBL@("H",1,MLZ))-$S('$G(^P1PRM("TIPNT"))!$G(^P1PRM("TIPNO")):0,1:$G(@GLBL@("T",1,MLZ))),8,2)_" : minelyz k""dq" D STZ
 ..S STZ="" D STZ
 ..I $D(KAZAR) S NOPC=""
 ..S STZ=$J(ZIC,8,2)_" : miekif" D STZ S STZ="" D STZ
 ..I '$D(P1X("SCR")) K NOPC
 ..I '$G(^P1PRM("TIPNO")),'$G(^P1PRM("TIPNT")) S STZ=$J($G(@GLBL@("T",1,MLZ)),8,2)_" : "_$$TIPPS^P1TOT("") D STZ
 ..S STZ="" D STZ
 .;
 .I $G(^P1PRM(DOCH,"LKH")) D LKH(MLZ)
 ;
 S STZ="" D STZ
 ;
 I $G(^P1PRM(DOCH,"HZM")) D
 .S STZ=" :  zepnfd itl k""dq" D STZ
 .D KAV
 .S STZ=$J(SHZM,8)_" : zepnfd zenk" D STZ
 .S STZ=$J(SSOAD,8)_" : micreq k""dq" D STZ
 .I SSOAD S STZ=$J(SPDN-$S('$G(^P1PRM("TIPNT"))&'$G(^P1PRM("TIPNO")):STIP,1:0)/SSOAD,8,2)_" : creql rvenn" D STZ
 .I $D(KAZAR) S NOPC=""
 .;;S STZ=$J(SSHER,8,2)_" : zexy inc k""dq" D STZ
 .;;I $G(^P1PRM("COEF")) S STZ=$J(SSHER*^P1PRM("COEF"),8,2)_" : mixvlnl zexy inc k""dq" D STZ
 .;;S STZ=$J(SHNH-$G(SHNHCIB),8,2)_" : zegpd k""dq" D STZ
 .;;I SHNHCIB S STZ=$J(SHNHCIB,8,2)_" : 'qeaiq' zegpd k""dq" D STZ
 .S STZ=$J(SBTL,8,2)_" : milehia k""dq" D STZ
 .I '$D(P1X("SCR")) K NOPC
 .I '$G(^P1PRM("TIPNO")),'$G(^P1PRM("TIPNT")) S STZ=$J(STIP,8,2)_" : "_$$TIPPS^P1TOT("") D STZ
 .S STZ="" D STZ K SM1
 ;
 I $G(^P1PRM(DOCH,"HSB")) D
 .S STZ=" : zeipeayg itl k""dq" D STZ
 .D KAV
 .S STZ=$J(SHSB,8)_" : zeipeayg zenk" D STZ
 .S STZ=$J(SSOADHB,8)_" : micreq k""dq" D STZ
 .I SSOADHB S STZ=$J(SPDNHB-$S('$G(^P1PRM("TIPNT"))&'$G(^P1PRM("TIPNO")):STIP,1:0)/SSOADHB,8,2)_" : creql rvenn" D STZ
 .I $D(KAZAR) S NOPC=""
 .S STZ=$J(SSHERHB,8,2)_" : zexy inc k""dq" D STZ
 .I $G(^P1PRM("COEF")) S STZ=$J(SSHERHB*^P1PRM("COEF"),8,2)_" : mixvlnl zexy inc k""dq" D STZ
 .S STZ=$J(SHNHHB,8,2)_" : zegpd k""dq" D STZ
 .I SHNHCIB S STZ=$J(SHNHCIB,8,2)_" : 'qeaiq' zegpd k""dq" D STZ
 .S STZ=$J(SBTLHB,8,2)_" : milehia k""dq" D STZ
 .I '$D(P1X("SCR")) K NOPC
 .I '$G(^P1PRM("TIPNO")) S STZ=$J(STIP,8,2)_" : "_$$TIPPS^P1TOT("")_" k""dq" D STZ
 ;
 I $G(P1X("MLZ")),$G(^P1PRM("MLZEXIT")) D
 .D LAST^LEVR(MLZ)
 .I ^FILE(MLZ,"CIO")="I" S %Q("U")="k"
 .I ^FILE(MLZ,"CIO")="O" S %Q("U")="l"
 .S %Q("Z")=" dcear zery zpigan caer xebql " D N^%S2ASK Q:'YES
 .N DAT,TMO S DAT=$$^%L1DC($H,2),TMO=$P($H,",",2)
 .S ^FILE(MLZ,DAT,TMO)="O",^FILE(MLZ,"CIO")="O"
 .D ^%S2GLSV("^FILE("""_MLZ_""","""_DAT_""","""_TMO_""")",$$^P1FGIB)
 .D ^%S2GLSV("^FILE("""_MLZ_""",""CIO"")",$$^P1FGIB)
 Q
STZ ;
 I $G(P1X),$D(P1X("SCR")) D  Q
 .I $D(%MDP("B")) S STZ=$$RPL^%L1FRM(STZ,%MDP("B"),"")
 .I $D(%MDP("N")) S STZ=$$RPL^%L1FRM(STZ,%MDP("N"),"")
 .S ^S111($J,$O(^S111($J,999999),-1)+1)=$J("",20)_STZ Q
 ;
 S NZ=$G(^Z)+1
 S NP=$ZP(^Z(P1DZ,NZ,99999))+1
 S ^Z(P1DZ,NZ,NP)=$$RPL^%L1FRM($$RPL^%L1FRM(STZ,$C(27)_"W1",%CLI),$C(27)_"W0",%CCL)
 Q:$D(NOPC)  Q:$D(P1X("SCR"))
 I '$D(PRINT) D MDP^P1PC
 S TXT=STZ
S1 Q:'$G(PRINT)  S:$D(TXT("R")) TXT=%MDP("R")_TXT_%MDP("RL")
 S SM=6 S:$D(SM1) SM=SM1 I '$D(TS0)!'$D(TSS) D ^PLUINP
 I '$D(%OPT) D ^%L1C
 N ST S ST=$J("",SM)_$TR(TXT,TS0,TSS)
 I PRINT=54,$$^%L1T2P(ST) G ES1
S11 S ^[$$^%L1GLD]pc(PRINT,$ZP(^[$$^%L1GLD]pc(PRINT,""))+1)=ST
ES1 K TXT,STZ
 Q
KAV S STZ=$TR($J("",23)," ","-") D STZ Q
LKH(MLZ) ;
 S STZ="" D STZ
 S STZ=" zegewl itl "_MLZ_$S($L(MLZ)<5:" gily ",1:" xvln ") D STZ
 D KAV
 N LKH,TL S LKH="" F  S LKH=$O(@GLBL@("LKH",1,MLZ,LKH)) Q:LKH=""  D
 .N A S A=$G(^(LKH))
 .S STZ=$J(A,7,2)_" "_$$HBR^%L1FRM($G(^LKH(LKH)),16)_$J(LKH,11) D STZ
 .I $D(@GLBL@("LKH",1,MLZ,LKH))>9 S TL="" F  S TL=$O(@GLBL@("LKH",1,MLZ,LKH,TL)) Q:TL=""  D  S STZ="" D STZ
 ..I $G(^(TL)) S STZ=" g""y "_$J(TL,2)_" ly miyelz "_$J($G(^(TL)),3) D STZ
 .I $D(@GLBL@("LKH",1,MLZ,LKH))<10,$$TLUSH^P1L(LKH) D  S STZ="" D STZ
 ..S TL=$$TLUSH^P1L(LKH),KMTL=$J(A/TL,0,0)
 ..S STZ=" g""y "_$J(TL,2)_" ly miyelz "_$J(KMTL,3)_" (?)" D STZ
 Q
