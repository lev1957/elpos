W4TELMLZ ; [ 27.11.26 12:25 ] [ 25.11.26 13:40 ] [ 14.05.26 11:37 ] 
 N (JB,%REM,%ARG,DISP,P1TOT)
 D PUT^%W3DEB("W4TELMLZ","P1TOT=P1TOT")
 S PRMSD=1
 S DOCH=$$GETP^%W1PRM("TELREP") Q:DOCH=""
 S MLZPRM=$$DOP^W4TELREP(DOCH)
 I $P(MLZPRM,"_",2) S MLZPRM=$P(MLZPRM,"_",2)
 ;
 I $E(DOCH,1,3)="MSH" S PRMSD=0
 ;
 S:'$D(DISP) DISP=1
 D PUT^%W3DEB("W4TELMLZ","DOCH=DOCH&P1MSD=P1MSD&MLZPRM=MLZPRM")
 I $G(DISP) S NOPC=""
 ;
 D ^W4IN,^W4MDPPC,^%L1TS
 ;
 D GLBL
 ;
 S (SPDN,SBTL,SSHER,SHNH,SSOAD,SHZM,STIP)=0
 S (SHNHCIB,SZIC,SPDN)=0
 ;
 D RNGDAT^W4TELREP(P1TOT)
 ;
 K @$$^W4MAIN("VRM")
 ;
 S STZ="" D STZ
 S STZ=RNGDAT_" - l "_$S($G(PRMSD):"mixvln",1:"migily")_" g""ec " D STZ
 ;;D KAV
 ;
 F DT=DT1:1:DT2 D
 .S DAT=$ZD(DT,"YYMMDD")
 .N VT S VT="" F  S VT=$O(@GLBL@(VT)) Q:VT=""  D
 ..S MLZ="" F  S MLZ=$O(@GLBL@(VT,1,MLZ)) Q:MLZ=""  I $G(^(MLZ)) D
 ...I $G(PRMSD),$L(MLZ)<5 Q
 ...I '$G(PRMSD),$L(MLZ)=5 Q
 ...S @$$^W4MAIN("VRM")@(MLZ)=""
 ;
 S MLZ="" F  S MLZ=$O(@$$^W4MAIN("VRM")@(MLZ)) Q:MLZ=""  D
 .S (SHER,BTL,HNHCIB,TIP,HNH,ZIC,SOAD,CHZ,MZM,CHK,CA,TL,ASR,CAQ,ASRQ,GIFT,GIFTQ)=0
 .N I,N K SUMMTB,MTB,SHAAR
 .I MLZPRM,MLZ'=MLZPRM Q
 .S NAME=$S($G(PRMSD):$$^W4NAME(MLZ),1:$G(@$$^W4GL("P1SL")@(MLZ)))
 .D KAVB
 .S STZ="" D STZ
 .S SM1=5,STZ=$G(%MDP("B"))_$$HBR^%L1FRM(NAME,12)_" "_$J(MLZ,5)_$G(%MDP("N"))
 .S NOJ=""
 .D STZ K SM1
 .D KAVB
 .S STZ="" D STZ
 .
 .F DT=DT1:1:DT2 D
 ..S DAT=$ZD(DT,"YYMMDD")
 ..S SHER=SHER+$G(@GLBL@("DMSH",1,MLZ))
 ..S BTL=BTL+$G(@GLBL@("BIT",1,MLZ))
 ..S HNHCIB=HNHCIB+$G(@GLBL@("CIBHN",1,MLZ))
 ..S TIP=TIP+$G(@GLBL@("T",1,MLZ))
 ..S HNH=HNH+$G(@GLBL@("MIN",1,MLZ))+$G(@GLBL@("MIN2",1,MLZ))-HNHCIB
 ..S ZIC=ZIC+$G(@GLBL@("MIN3",1,MLZ))
 ..S SOAD=SOAD+$G(@GLBL@("SD",1,MLZ))
 ..S CHZ=CHZ+$G(@GLBL@("SHZ",1,MLZ))
 ..S MZM=MZM+$G(@GLBL@("F",1,MLZ))
 ..S CHK=CHK+$G(@GLBL@("G",1,MLZ))
 ..S CA=CA+$G(@GLBL@("V",1,MLZ))-$G(@GLBL@("GFC",1,MLZ))
 ..S CAQ=CAQ+$G(@GLBL@("V#",1,MLZ))-$G(@GLBL@("GFC#",1,MLZ))
 ..D
 ...S GIFT=GIFT+$G(@GLBL@("GFC",1,MLZ))
 ...S GIFTQ=GIFTQ+$G(@GLBL@("GFC#",1,MLZ))
 ..
 ..S TL=TL+$G(@GLBL@("Z",1,MLZ))
 ..S ASR=ASR+$G(@GLBL@("H",1,MLZ))
 ..S ASRQ=ASRQ+$G(@GLBL@("H#",1,MLZ))
 ..
 ..I $G(@$$^W4PL@("MATB")) D
 ...S SUMMTB=0,N=""
 ...F  S N=$O(@GLBL@("MTB",N)) Q:N=""  D
 ....N A S A=$G(@GLBL@("MTB",N,MLZ))
 ....S MTB(N)=$G(MTB(N))+A 
 ....S SHAAR=1 I A S SHAAR(N)=$P(A,"!",2)/A
 ....S SUMMTB=SUMMTB+(A*SHAAR)
 ..
 .S STZ=$J(MZM,8,2)_" : onefn" D STZ
 .
 .I $G(@$$^W4PL@("MATB")) D
 ..N SM1,N S I=0
 ..S SM1=0
 ..S STZ="" D STZ
 ..S N="" F  S N=$O(MTB(N)) Q:N=""  D
 ...N A S A=$G(MTB(N))
 ...S I=I+1 S STZ=$J(A*SHAAR(N),7,2)_" = "_$J(SHAAR(N),7,3)_" *"_$J(A,7,2)_" : "_$J($P($G(@$$^W4GL("P1SUGM")@(N)),"\",2),5) D STZ
 ..
 ..S STZ=$J(MZM-SUMMTB,7,2)_$J("",19)_" :   g""y" D STZ
 ..S STZ="" D STZ
 .
 .I $$^W4TIPMIN D
 ..S STZ=$J(TIP,7,2)_" :  "_$$TIPPS^W4TOT("") D STZ
 ..S STZ=$J(MZM-TIP,7,2)_" : ehp onefn "_$J("",3) D STZ
 .
 .I $$^W4TIPMIN S STZ=$J(TIP,8,2)_" : "_$$TIPPS^W4TOT("") D STZ
 .
 .S STZ=$J(CHK,8,2)_" :  wiy" D STZ
 .S STZ=$J(TL,8,2)_" : yelz" D STZ
 .S STZ=$J(CA,8,2)_" :  `""k " D STZ
 .S STZ=$J(GIFT,8,2)_" :  htib " D STZ
 .S STZ=$J(ASR,8,2)_" : dtwd " D STZ
 .S STZ="" D STZ
 .S PDN=MZM+CHK+TL+CA+GIFT+ASR-$S('$$^W4TIPMIN:0,1:TIP)
 .S STZ=$J(PDN,8,2)_" : minelyz k""dq" D STZ
 .S STZ="" D STZ
 .
 .S STZ=$J(BTL,8,2)_" : milehia" D STZ
 .S SBTL=SBTL+BTL
 .
 .S STZ=$J(HNH,8,2)_" : zegpd" D STZ
 .S SHNH=SHNH+HNH
 .
 .I HNHCIB D
 ..S STZ=$J(HNHCIB,8,2)_" :'SODEXO' zegpd" D STZ
 ..S SHNHCIB=SHNHCIB+HNHCIB
 .
 .I $$^W4TIPPD($G(DAT)) D
 ..I '$$^W4TIPMIN S STZ=$J(TIP,8,2)_" : "_$$TIPPS^W4TOT("") D STZ
 ..S STIP=STIP+TIP
 .
 .S STZ=$J(ZIC,8,2)_" : miekif" D STZ
 .
 .S STZ=$J(PDN+ZIC+BTL+HNH-$S($G(@$$^W4PRM@("BRTDM")):0,1:SHER),8,2)_" : ehexa k""dq" D STZ
 .S STZ="" D STZ
 .
 .S STZ=$J(CHZ,8)_" : zepnfd zenk" D STZ
 .S SHZM=SHZM+CHZ
 .
 .S STZ=$J(SOAD,8)_" : micreq 'qn" D STZ
 .S SSOAD=SSOAD+SOAD
 .
 .I SOAD D
 ..S STZ=$J(PDN/SOAD,8,2)_" : creql rvenn" D STZ
 ..S STZ="" D STZ
 ;
 I '$G(DISP) D ^W4CUT(PRINT,$G(%MDP("CUT")))
 ;
 K @$$^W4MAIN("VRM")
 Q
 ;
 ;
STZ ;
 I '$D(NOJ) S STZ=$J(STZ,30)
STZ1 ; 
 D ^W4PCST(STZ,DISP) K NOJ
 Q
 ;
KAV S STZ=$TR($J("",23)," ","-") D STZ
 Q
KAVB ;
 N SM1
 S SM1=5,STZ=$G(%MDP("B"))_$TR($J("",18)," ","-")_$G(%MDP("N")) D STZ1
 Q
 ;
GLBL ;
 D MRK^W4IN
 S GLBL=$S('MRK:$$^W4GL("TOT")_"(DAT)",1:$$^W4GL("TOT")_"(DAT,MRK)")
 Q
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
