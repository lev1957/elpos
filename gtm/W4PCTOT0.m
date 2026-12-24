W4PCTOT ; [ 10.07.17 11:56 ] [ 05.06.17 15:35 ] [ 26.05.17 14:43 ] 
 ;-- INPUT: P1X: 1 - ALL REPORTS
 ;               2 - PDJON NETTO
 ;               3 - WAITERS
 ;               4 - ONE WAITER
 N (JB,MZM,CHK,CHKO,CHKM,ASR,TL,ISR,VIZ,DNR,AEX,JCB,ALPHA,HMZM,HCHKO,HCHKM,HTL,HISR,HVIZ,HDNR,HAEX,HJCB,HALPHA,MIN3,HNHS,HNHS2,HNHP,HNHT,HNHL,HNHCIB,DMSHS,BIT,TIP,TIP1,TIPPS1,P1X,P1TOT,SUMMSD,SUMMSL,SUMDLP,SUMAMSD,SUMAMSL,SUMADLP,SSOAD,SMSH,SUMMTB,DOCH,TMZ,TCA,TCHK,TASR,STAW,SUMTAW,SUMATAW,STAW,HCHKB,MP,DISP,MZQ,CHQ,HB,HBQ,HBZ,HBZQ,TM,TMQ,LLQNT,LLQNS,LLSUMT,LLSUMS,SUMMAM,SMC)
 ;
 I $G(P1X),+P1X'=1,+P1X'=2,+P1X'=7,+P1X'=8,+P1X'=9 Q
 D ^W4IN,^%L1TS
 I '$G(DISP) D ^W4MDPPC
 ;
 S (DT1,DT2)=P1DZ
 ;
 I $D(P1TOT) D
 .S DT1=$$^%L1DC($$SPA^%L1FRM($P(P1TOT,"-",1)),3),DT2=DT1
 .I P1TOT["-" D
 ..S DT2=$$^%L1DC($$SPA^%L1FRM($P(P1TOT,"-",2)),3)
 .S DAT1=$$^%L1DC(DT1,1)
 .S DAT2=$$^%L1DC(DT2,1)
 ;
 I $G(P1TOT)="" S P1PCTOT=""
 ;
 D 102^W4TOT
 ;
 I 'TIP,$G(TIP1) N TIP S TIP=TIP1
 I $G(@$$^W4PRM@("KZR")) S KAZAR=""
 S SM=10
 S NZ=$G(@$$^W4GL("Z"))+1
 S TXT="" D S1
 ;
 I '$D(P1TOT) S TXT=$$^%L1DC(P1DZ,1)_" jix`zl zexikn g""ec"
 I $D(P1TOT),P1TOT'["-" S TXT=DAT1_" jix`zl zexikn g""ec"
 I $D(P1TOT),P1TOT["-" D
 .S TXT=" : dtewzl zexikn g""ec" D S1
 .S TXT="  "_DAT2_" - "_DAT1
 S TXTL=$L(TXT) D S1
 ;
 I $G(P1X("SHUL")) S TXT=$J(P1X("SHUL")_" : "_$$PC^W4DICTBL,TXTL) D S1
 I $G(P1X("PART")) S TXT=$J(P1X("PART")_" : dcnr",TXTL) D S1
 ;
 I $G(P1X("ULAM")) D
 .N UL S UL=P1X("ULAM")
 .S TXT=$G(@$$^W4GL("W4ATAR")@(UL))
 .S TXT=$J(TXT_" "_UL_" : xz`",TXTL) D S1
 ;
 S TXT=$TR($J("",TXTL)," ","-") D S1
 D
 .I $$^W4TIPMIN,$$TIPNOZ Q
 .S TXT=$J(MZM,7,2)_" :    onefn "_$J($G(MZQ),3) D S1
 ;
 I $G(@$$^W4PL@("MATB")) D
 .N SM S SM=0
 .S TXT="" D S1
 .N N,I S N="",I=0
 .F  S N=$O(SUMMTB(N)) Q:N=""  D
 ..N SHAAR S SHAAR=1 I SUMMTB(N) S SHAAR=$P(SUMMTB(N),"!",2)/SUMMTB(N)
 ..S I=I+1 S TXT=$J(SUMMTB(N)*SHAAR,7,2)_" = "_$J(SHAAR,7,3)_" *"_$J(+SUMMTB(N),7,2)_" : "_$J($P($G(@$$^W4GL("P1SUGM")@(N)),"\",2),5) D S1
 .S TXT=$J(MZM-$G(SUMMTB),7,2)_$J("",19)_" :   g""y" D S1
 .S TXT="" D S1
 ;
 I $$^W4TIPMIN D
 .I '$$TIPNOZ S TXT=$J(TIP,7,2)_" :  "_$$TIPPS^W4TOT("")_" "_$J($G(TIQ),3) D S1
 .S TXT=$J(MZM-TIP,7,2)_" : ehp onefn "_$J("",3) D S1
 ;
 S TXT=$J(CHKO+$G(CHKM),7,2)_" :    d`gnd "_$J($G(CHQ),3) D S1
 S TXT=$J(ISR,7,2)_" :  hxk`xyi "_$J(ISR(1),3,0) D S1
 S TXT=$J(VIZ,7,2)_" :     dfie "_$J(VIZ(1),3,0) D S1
 S TXT=$J(DNR,7,2)_" :   qxpiic "_$J(DNR(1),3,0) D S1
 S TXT=$J(AEX,7,2)_" : .qw` 'n` "_$J(AEX(1),3,0) D S1
 S TXT=$J(JCB,7,2)_" : ia.iq.'b "_$J(JCB(1),3,0) D S1
 S TXT=$J(ALPHA,7,2)_" :    ine`l "_$J(ALPHA(1),3,0) D S1
 ;
 I $G(@$$^W4PRM@("MP")) D
 .S TXT=$J(MP,7,2)_" :   qtihlen "_$J($G(MP(1)),3,0) D S1
 ;
 S TXT=$J(SCA,7,2)_" : `""k k""dq "_$J(SCA(1),3,0) D S1
 I $G(SMC) D
 .S TXT=$J(SMC,7,2)_" : ""w'v iin""-a mley mkezn"_$J(SMC(1),3,0) D S1
 .S TXT=$J(SCA-SMC,7,2)_" : zkxrna mley"_$J(SCA(1)-SMC(1),3,0) D S1
 S TXT="" D S1
 D KAV
 S TXT=$J(SHUM,7,2)_" : ehp oeict k""dq" D S1
 ;
 D MAM
 ;
 I '$$^W4LKH D
 .S TXT=$J($G(ASR),7,2)_" : dtwd k""dq "_$J($G(ASR(1)),3,0) D S1
 .S TXT=$J($G(ASR)+$G(TL)+SHUM,7,2)_" : zexikn k""dq" D S1
 .S TXT="" D S1
 .S TXT=$J($G(@$$^W4GL("P1MG")@(P1DZ)),7,0)_" : dxibn zegizt 'qn " D S1
 .;;I $G(%ARG("OPT"))="ZMANY" S TXT=$J(MZMS,7,2)_" :    dxibn onefn" D S1
 .I $$SF^W4PRM S TXT=$J(MZMS,7,2)_" :    dxibn onefn" D S1
 ;
 D KHMK
 ;
 I $$^W4LKH,'$$PART D
 . S TXT=$J(HB,7,2)_" :  qn zeipeayg k""dq"_$J(HBQ,4) D S1
 .S TXT="[-] "_$J(HBZ,7,2)_" : iekif qn 'yg k""dq"_$J(HBZQ,4) D S1
 .S TXT=$J(TM,7,2)_" : gelyn zecerz k""dq"_$J(TMQ,4) D S1
 .S TXT="" D S1
 .D KAV
 .S TXT=$J(SHUM+HB+TM-HBZ,7,2)_" : zexikn k""dq" D S1
 .S TXT="" D S1
 ;
 I $G(@$$^W4PRM@("ZM")),$G(DOCH)="Z",'$$PART D  ; --- Z MIZTABER
 .N N,N1,I,DAT,Z,ZM S ZM=0
 .I $D(@$$^W4GL("ZM"))#2,$D(@$$^W4GL("ZM")@("LAST")) D  G ZME
 ..N DT F DT=@$$^W4GL("ZM")@("LAST")+1:1:P1DZ-1 D
 ...S DAT=$$^%L1DC(DT,2)
 ...I $D(@$$^W4GL("Z1")@(DAT)) D PDN(DAT) D
 ....S @$$^W4GL("ZM")=@$$^W4GL("ZM")+$G(Z("A"))
 ....S @$$^W4GL("ZM")@("LAST")=DT
 .
 .D ZMNEW
 .
ZME .D PDN($$^%L1DC(P1DZ,2))
 .S ZM=$G(@$$^W4GL("ZM"))+$G(Z("A"))
 .S @$$^W4GL("ZM")=ZM
 .S @$$^W4GL("ZM")@("TM")=$H_"\"_P1DZ
 .S TXT="" D S1
 .S TXT=$J(ZM,9,2)_" : xahvn oeict k""dq" D S1
 .D ^%S2GLSV($$^W4GL("ZM"),$$^W4FGIB)
 .Q
 ;
 ;
 S MSDMSL=0,TAWMSD=+$$TAWMSD^W4PRM
 I '$$^W4LKH,$G(@$$^W4PRM@("MSD"))!$G(@$$^W4PRM@("MTAW")),$$MSL^W4PRM,'$G(P1X("SHUL")) D
 .S MSDMSL=1
 .;;I $$PART N SUMMSD,SUMAMSD,SUMTAW,SUMATAW,SUMMSL,SUMAMSL,SMSH D
 .N SUMMSD,SUMAMSD,SUMTAW,SUMATAW,SUMMSL,SUMAMSL D
 ..I $$PART N SMSH S SMSH=0
 ..S (SUMMSD,SUMAMSD,SUMTAW,SUMATAW,SUMMSL,SUMAMSL)=0
 .D PCD("S") S TXT="" D S1
 .D KAV
         .S TXT=$J(SUMMSD,7,2)_" : dcrqn ehp oeict k""dq" D S1
        .S TXT=$J(SUMAMSD,7,2)_" : dcrqn   ly dtwd k""dq" D S1
 .S TXT=$J(SUMMSD+SUMAMSD,7,2)_" : dcrqn ly zexikn k""dq" D S1
 .S TXT=$J(SSOAD,7,0)_" :  micreq k""dq " D S1
 .I SSOAD S TXT=$J(SUMMSD+SUMAMSD/SSOAD,7,2)_" :  creql rvenn " D S1
 .S TXT="" D S1
 .G:'$G(TAWMSD) MSL
 .D PCD("W") S TXT="" D S1
 .D KAV
 .I $G(SUMTAW) D
 ..S TXT=$J($G(SUMTAW),7,2)_" : TAW ehp oeict k""dq" D S1
 ..S TXT=$J($G(SUMATAW),7,2)_" : TAW   ly dtwd" D S1
 ..S TXT=$J($G(SUMTAW)+$G(SUMATAW),7)_" :  TAW k""dq " D S1
MSL .D PCD("L") S TXT="" D S1
 .D KAV
 .S TXT=$J(SUMMSL,7,2)_" : migelyn ehp oeict k""dq" D S1
 .I SUMDLP,'$$PART S TXT=$J(SUMDLP,7,2)_" :  (migelyn) zgwl k""dq" D S1
 .S TXT=$J(SUMAMSL,7,2)_" : migelyn ly dtwd" D S1
 .N SAHMSL S SAHMSL=SUMMSL+SUMDLP+SUMAMSL+SUMADLP
 .I $$PART S SAHMSL=SUMMSL+SUMAMSL
 .I '$$PART D
 ..I SUMADLP S TXT=$J(SUMADLP,7,2)_" : (migelyn) zgwl ly dtwd" D S1
 .S TXT=$J(SAHMSL,7,2)_" : migelyn zexikn k""dq" D S1
 .S TXT=$J(SMSH,7)_" : migelyn zenk k""dq " D S1
 .I SMSH S TXT=$J(SAHMSL/SMSH,7,2)_" : gelynl rvenn" D S1
 .S TXT="" D S1
 .D KAV1
 .S TXT="" D S1
 .S TXT=$J(SHUM,7,2)_" : ehp oeict k""dq" D S1
 ;
 I $G(@$$^W4PRM@("LL")) D
 .S TXT=$J(LLQNS,7)_" : ""zayl"" zepnfd zenk" D S1
 .S TXT=$J(LLSUMS,7,2)_" : ""zayl"" zepnfd k""dq" D S1
 .S TXT=$J(LLQNT,7)_" : ""zgwl"" zepnfd zenk" D S1
 .S TXT=$J(LLSUMT,7,2)_" : ""zgwl"" zepnfd k""dq" D S1
 .S TXT="" D S1
 ;
 I HSHUM D
 .S TXT=$TR($J("",TXTL)," ","-") D S1
 .S TXT="" D S1
 .I '$D(P1TOT) S TXT=$$^%L1DC(P1DZ,1)_" jix`zl zelaw g""ec" D S1
 .I $D(P1TOT),P1TOT'["-" S TXT=P1TOT_" jix`zl zelaw g""ec"
 .I $D(P1TOT),P1TOT["-" D
 ..S TXT=" : dtewzl zelaw g""ec" D S1 S TXT="  "_$$RNGDAT(P1TOT) D S1
 .D KAV
 .S TXT=$J(HMZM,7,2)_" :    onefn" D S1
 .S TXT=$J(HCHKO+$G(HCHKM),7,2)_" :    d`gnd" D S1
 .S TXT=$J(HCHKB,7,2)_" : 'pa dxard" D S1
 .;;S TXT=$J(HCHKM,7,2)_" : fn d`gnd" D S1
 .I '$$^W4LKH S TXT=$J(HTL,7,2)_" :     yelz" D S1
 .S TXT=$J(HISR,7,2)_" :  hxk`xyi "_$J(HISR(1),3,0) D S1
 .S TXT=$J(HVIZ,7,2)_" :     dfie "_$J(HVIZ(1),3,0) D S1
 .S TXT=$J(HDNR,7,2)_" :   qxpiic "_$J(HDNR(1),3,0) D S1
 .S TXT=$J(HAEX,7,2)_" :      AEX "_$J(HAEX(1),3,0) D S1
 .S TXT=$J(HJCB,7,2)_" :      JCB "_$J(HJCB(1),3,0) D S1
 .S TXT=$J(HALPHA,7,2)_" :    ine`l "_$J(HALPHA(1),3,0) D S1
 .S TXT="" D S1
 .S TXT=$J(HSCA,7,2)_" : `""k k""dq "_$J(HSCA(1),3,0) D S1
 .S TXT="" D S1
 .S TXT=$J(HSHUM,7,2)_" : lawzd k""dq" D S1
 .D KAV
 .S TXT="" D S1
 ;
 I $G(@$$^W4PRM@("DMGRA"))!HSHUM D DMGRA
 ;
 S TXT="" D S1
 ;
 I HSHUM D
 .S TXT=$J(SHUM,7,2)_" : ehp oeict k""dq" D S1
 ;
 I '$$^W4LKH S TXT=$J(TL,7,2)_" : yelz" D S1
 ;
 I '$$^W4LKH,$G(@$$^W4PRM@("TOTNA")) D
 .;;I $G(@$$^W4PRM@("MSD"))!$G(@$$^W4PRM@("MTAW")),$G(@$$^W4PRM@("MSL")) D
 ..S TXT=$J(SUMAMSD,7,2)_" : dcrqn   ly dtwd" D S1
 ..S TXT=$J(SUMAMSL,7,2)_" : migelyn ly dtwd" D S1
 ..I SUMADLP S TXT=$J(SUMADLP,7,2)_" (migelyn) zgwl ly dtwd" D S1
 .S TXT=$J(ASR,7,2)_" : dtwd k""dq "_$J($G(ASR(1)),3,0) D S1
 .S TXT="" D S1
 .S TXT=$J(ASR+TL+SHUM,7,2)_" : zexikn k""dq" D S1
 .S TXT="" D S1
 ;
 N TIPIM S TIPIM="mitih"
 I $L($G(@$$^W4PRM@("TIPPS"))) S TIPIM=@$$^W4PRM@("TIPPS")
 ;
 I '$$TIPNO^W4TIPPD($G(DT1)),'$$^W4LKH D
 .S TXT=$J(TMZ,7,2)_" :  onefna "_TIPIM D S1
 .S TXT=$J(TCA,7,2)_" :   `""ka "_TIPIM D S1
 .S TXT=$J(TASR,7,2)_" :  dtwda "_TIPIM D S1
 .S TXT=$J(TCHK,7,2)_" :   w'va "_TIPIM D S1
 .S TXT=$J(TIP,7,2)_" : "_TIPIM_" k""dq" D S1
 ;
 I $$^W4TIPPD($G(DT1)),'$$^W4LKH D
 .S TXT=$J(TIP*100/(100+AHMAM),7,2)_" : n""rn iptl "_TIPIM D S1
 ;
 ;;S TXT=$J(HNHS-$G(HNHL),7,2)_" : mildpn zegpd k""dq " D S1
 S TXT=$J(HNHS,7,2)_" : mildpn zegpd k""dq " D S1
      S TXT=$J($G(HNHL),7,2)_" : dtwd zegewll zegpd " D S1
 I $G(HNHCIB) S TXT=$J($G(HNHCIB),7,2)_" :'SODEXO' zegpd k""dq " D S1
 I '$$^W4LKH S TXT=$J($G(HNHT),7,2)_" :miyelz zegpd k""dq " D S1
 I $G(HNHP) S TXT=$J(HNHP,7,2)_" : mihixtl zegpd k""dq " D S1
 S TXT=$J(MIN3,7,2)_" : miekif k""dq " D S1
 S TXT=$J(DMSHS,7,2)_" : gelyn inc k""dq " D S1
 I '$$^W4LKH D
 .N SUMP S SUMP=SUMB-$G(BIT)-$S($G(@$$^W4PRM@("BRTDM")):DMSHS,1:0)
 .I $$TIPMIN^W4TIPPD S SUMP=SUMP-$G(TIP)
 .S TXT=$J(SUMP,7,2)_" : mekqa mihixt zexikn " D S1
 S TXT=$J($G(BIT),7,2)_" : milehia k""dq " D S1
 S TXT=$J(SUMB,7,2)_" : ehexa k""dq " D S1
 S TXT="" D S1
 K NOPC
 ;
 I $$^W4LKH D  G END
 .I '$G(DISP),$D(%MDP("CUT")) D
 ..D ^W4CUT(PRINT,%MDP("CUT"))
 ;
 I $G(@$$^W4PRM@("MSD")),'MSDMSL D
 .S TXT=$J(SSOAD,7,0)_" :  micreq k""dq " D S1
 .I SSOAD S TXT=$J(SHUM+ASR/SSOAD,7,2)_" :  creql rvenn " D S1
 I $$MSL^W4PRM,'MSDMSL S TXT=$J(SMSH,7)_" : migelyn k""dq " D S1
 ;
 I +$G(P1X)'=2,+$G(P1X)'=7,+$G(P1X)'=8,+$G(P1X)'=9,'$G(DISP),$D(%MDP("CUT")) D
 .D ^W4CUT(PRINT,%MDP("CUT"))
 ;
 I $G(@$$^W4PRM@("ZXBIT")),$G(@$$^W4PRM@("ZXBIT2TOT")) D
 .I $G(DOCH)="X",$G(@$$^W4PRM@("ZXBIT"))=1 Q
 .N SM1 S SM1=1
 .D ZXBIT^W4SGYOM(P1DZ),ZXHNH^W4SGYOM(P1DZ)
 ;
END Q
 ;
KAV S TXT=$TR($J("",28)," ","-") D S1 Q
KAV1 S TXT=$TR($J("",28)," ","=") D S1 Q
S1 ;
 D ^W4PCST(TXT,DISP)
 Q
 ;
PDN(DAT) ;
 N N,N1,N2,N3,J K Z
 S N1="" F  S N1=$O(@$$^W4GL("Z1")@(DAT,N1)) Q:N1=""  I $G(^(N1))'["ZM"!$D(ZMNEW) D
 .S N2="" F  S N2=$O(@$$^W4GL("Z1")@(DAT,N1,N2)) Q:N2=""  D
 ..I N2'="MTB" S Z(N2)=$G(^(N2,1))
 ..I N2="MTB" S N3="" F  S N3=$O(@$$^W4GL("Z1")@(DAT,N1,N2,N3)) Q:N3=""  S Z("MTB",N3)=$G(^(N3))
 .S Z("V")=0 F J=1:1:9 S Z("V")=Z("V")+$G(@("Z(""V"_J_""")"))
 .S Z("A")=$G(Z("A"))+$G(Z("F"))+$G(Z("G"))+$G(Z("V"))
 .I '$G(@$$^W4PRM@("TOTNA")) S Z("A")=Z("A")+$G(Z("H"))
 .I $$^W4TIPMIN S Z("A")=Z("A")-$G(Z("T"))
 .S $P(@$$^W4GL("Z1")@(DAT,N1),"^",2)="ZM"
 Q
 ;
PCD(IND) ;
 S TXT="" D S1
 N DM S DM=$S(IND="S":"dcrqn",IND="L":"migelyn",IND="W":"TAW",1:"")
 I '$D(P1TOT) S TXT=$$^%L1DC(P1DZ,1)_" jix`zl "_DM_" g""ec"
 I $D(P1TOT),P1TOT'["-" S TXT=P1TOT_" jix`zl "_DM_" g""ec"
 I $D(P1TOT),P1TOT["-" D
 .S TXT=$TR($J("",TXTL)," ","-") D S1
 .S TXT=$TR($J("",TXTL)," ","-") D S1
 .S TXT=" : dtewzl "_DM_" g""ec" D S1 S TXT="  "_$$RNGDAT(P1TOT)
 S TXTL=$L(TXT) D S1
 S TXT=$TR($J("",TXTL)," ","-") D S1
 S TXT=$J(MZM(IND),7,2)_" :    onefn" D S1
 N MZMN S MZMN=MZM(IND)
 I $$^W4TIPMIN S TXT=$J(TIP(IND),7,2)_" :   "_$$TIPPS^W4TOT("") D S1 D
 .S MZMN=MZM(IND)-TIP(IND)
 S TXT=$J(CHK(IND),7,2)_" :    d`gnd" D S1
 S TXT=$J(ISR(IND),7,2)_" :  hxk`xyi "_$J(ISR(IND_1),3,0) D S1
 S TXT=$J(VIZ(IND),7,2)_" :     dfie "_$J(VIZ(IND_1),3,0) D S1
 S TXT=$J(DNR(IND),7,2)_" :   qxpiic "_$J(DNR(IND_1),3,0) D S1
 S TXT=$J(AEX(IND),7,2)_" :      AEX "_$J(AEX(IND_1),3,0) D S1
 S TXT=$J(JCB(IND),7,2)_" :      JCB "_$J(JCB(IND_1),3,0) D S1
 S TXT=$J(ALPHA(IND),7,2)_" :    ine`l "_$J(ALPHA(IND_1),3,0) D S1
 I $G(MP(IND)) S TXT=$J(MP(IND),7,2)_" :    qtihlen "_$J($G(MP(IND_1)),3,0) D S1
 S TXT="" D S1
 N SCA S SCA=ISR(IND)+VIZ(IND)+DNR(IND)+AEX(IND)+JCB(IND)+ALPHA(IND)
 S SCA(IND_1)=ISR(IND_1)+VIZ(IND_1)+DNR(IND_1)+AEX(IND_1)+JCB(IND_1)+ALPHA(IND_1)
 ;
 I IND="S" D
 .S SUMMSD=SUMMSD+MZMN+CHK(IND)+SCA
 .S SUMAMSD=SUMAMSD+$G(ASR(IND))
 ;
 I IND="W" D
 .S SUMTAW=SUMTAW+MZMN+CHK(IND)+SCA
 .S SUMATAW=SUMATAW+$G(ASR(IND))
 ;
 I IND="L" D
 .S SUMMSL=SUMMSL+MZMN+CHK(IND)+SCA
 .I '$$PART S SUMMSL=SUMMSL-$G(SUMDLP)
 .S SUMAMSL=SUMAMSL+$G(ASR(IND))
 .I '$$PART S SUMAMSL=SUMAMSL-$G(SUMADLP)
 .I $$PART S SMSH=$G(CHK(IND_1))+$G(MZM(IND_1))+SCA(IND_1)
 ;
 S TXT=$J(SCA,7,2)_" : `""k k""dq "_$J(SCA(IND_1),3,0) D S1
 Q
 ;
 ;
ZMNEW ;
 N ZMNEW S ZMNEW="" I '$D(P1DZ) S P1DZ=$$^W4DZ
 K @$$^W4GL("ZM") N N,N1,I S N="",N1=""
 ;
 F I=1:1 S N=$O(@$$^W4GL("Z1")@(N)) Q:N=""  S:I=1 N1=N D
 .Q:$$^%L1DC(N,4)'<P1DZ
 .D PDN(N) S @$$^W4GL("ZM")=$G(@$$^W4GL("ZM"))+$G(Z("A"))
 .N DT S DT=$$^%L1DC(N,4)
 .I $G(@$$^W4GL("ZM")@("LAST"))<DT D
 ..S @$$^W4GL("ZM")@("LAST")=DT
 .I $G(@$$^W4GL("ZM")@("FIRST"))>DT!($G(@$$^W4GL("ZM")@("FIRST"))="") D
 ..S @$$^W4GL("ZM")@("FIRST")=DT
 Q
 ;
TIPNOZ(STAM) ;
 Q $G(@$$^W4PRM@("TIPNOZ"))
 ;
 ;
DMGRA ;
 I '$D(P1TOT) S TXT=$$^%L1DC(P1DZ,1)_" jix`zl dxibn g""ec" D S1
 I $D(P1TOT),P1TOT'["-" S TXT=P1TOT_" jix`zl dxibn g""ec"
 I $D(P1TOT),P1TOT["-" D
 .S TXT=" : dtewzl dxibn g""ec" D S1 S TXT="  "_$$RNGDAT(P1TOT) D S1
 ;
 D KAV
 S TXT=$J(MZMS,7,2)_" :    dxibn onefn" D S1
 S TXT=$J(CHKS+$G(CHKMS),7,2)_" :    dxibn z`gnd" D S1
 ;;S TXT=$J(CHKMS,7,2)_"  dxibn fn d`gnd" D S1
 I '$$^W4LKH S TXT=$J(TLS,7,2)_" :     dxibn yelz" D S1
 S TXT=$J(ISRS,7,2)_" :  dxibn hxk`xyi "_$J(ISR(1)+$G(HISR(1)),3,0) D S1
 S TXT=$J(VIZS,7,2)_" :   dxibn   dfie "_$J(VIZ(1)+$G(HVIZ(1)),3,0) D S1
 S TXT=$J(DNRS,7,2)_" :   dxibn qxpiic "_$J(DNR(1)+$G(HDNR(1)),3,0) D S1
 S TXT=$J(AEXS,7,2)_" :   dxibn    AEX "_$J(AEX(1)+$G(HAEX(1)),3,0) D S1
 S TXT=$J(JCBS,7,2)_" :   dxibn    JCB "_$J(JCB(1)+$G(HJCB(1)),3,0) D S1
 S TXT=$J(ALPHAS,7,2)_" :   dxibn   ine`l "_$J(ALPHA(1)+$G(HALPHA(1)),3,0) D S1
 S TXT=$J(MPS,7,2)_" :    dxibn   qtihlen "_$J($G(MP(1)),3,0) D S1
 S TXT="" D S1
 S TXT=$J(CAS,7,2)_" : dxibn `""k k""dq" D S1
 S TXT="" D S1
 Q
 ;
PART(STAM) ;
 I $G(P1X("PART"))!$G(P1X("ULAM")) Q 1
 Q 0
 ;
RNGDAT(P1TOT) ; 
 N DT1,DT2,DAT1,DAT2 
 S DAT1=$P(P1TOT,"-") 
 S DT1=$$^%L1DC(DAT1,3)
 S DAT1=$ZD(DT1,"DD.MM.YY")
 I P1TOT'["-" Q DAT1
 S DAT2=$P(P1TOT,"-",2) 
 S DT2=$$^%L1DC(DAT2,3)
 S DAT2=$ZD(DT2,"DD.MM.YY")
 Q DAT1_" - "_DAT2
 ;
MAM ; 
 S AHMAM=$G(@$$^W4PRM@("MAM"))
 I $D(P1TOT),P1TOT'["-" D
 .N DT S DT=$$^%L1DC(P1TOT,3)
 .S AHMAM=$$MAMD^W4L(DT)
 ;
 I $D(P1TOT),P1TOT["-" D
 .N DT1,DT2 S DT1=$$SPA^%L1FRM($P(P1TOT,"-",2))
 .S DT2=$$SPA^%L1FRM($P(P1TOT,"-",1))
 .S DT1=$$^%L1DC(DT1,3)
 .S DT2=$$^%L1DC(DT2,3)
 .S AHMAM=$$MAMD^W4L(DT2)
 ;
 S MAM=SHUM*AHMAM/(100+AHMAM)
 ;
 I $$SUPER^W3PRM D
 .S TXT=$J(SUMMAM,7,2)_" : n""rn llek" D S1
 .N NOMAM S NOMAM=SHUM-SUMMAM I NOMAM<0 S NOMAM=0
 .S TXT=$J(NOMAM,7,2)_" : n""rn `ll" D S1
 .S MAM=SUMMAM*AHMAM/(100+AHMAM)
 ;
 S TXT=$J(MAM,7,2)_" : n""rn" D S1
 I '$$SUPER^W3PRM S TXT=$J(SHUM-MAM,7,2)_" : n""rn iptl" D S1
 S TXT="" D S1
 Q
 ;
 ;
KHMK ; 
 I '$D(P1TOT) D
 .S TXT=$J($$^W4QHMK(P1DZ,P1DZ),7)_" : w""nyg k""dq " D S1
 ;
 I $D(P1TOT),P1TOT'["-" D
 .N DT S DT=$$^%L1DC(P1TOT,3)
 .S TXT=$J($$^W4QHMK(DT,DT),7)_" : w""nyg k""dq " D S1
 ;
 I $D(P1TOT),P1TOT["-" D
 .N DT1,DT2 S DT1=$$SPA^%L1FRM($P(P1TOT,"-",2))
 .S DT2=$$SPA^%L1FRM($P(P1TOT,"-",1))
 .S DT1=$$^%L1DC(DT1,3)
 .S DT2=$$^%L1DC(DT2,3)
 .S TXT=$J($$^W4QHMK(DT1,DT2),7)_" : w""nyg k""dq " D S1
 Q
 
 
 
 
 
 
 
 
 
 
 
