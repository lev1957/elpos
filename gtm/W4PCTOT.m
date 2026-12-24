W4PCTOT ; [ 25.11.26 14:36 ] [ 22.11.26 14:16 ] [ 19.11.26 12:44 ] 
 ;-- INPUT: P1X: 1 - ALL REPORTS
 ;               2 - PDJON NETTO
 ;               3 - WAITERS
 ;               4 - ONE WAITER
 N (JB,%ARG,%REM)
 D REST^W4PCPRM
 ;
 M ^AA("W4PCTOT","GFC")=GFC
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
 S TIP=$G(TIP)
 I 'TIP,$G(TIP1) N TIP S TIP=TIP1
 ;
 S SM=10
 S NZ=$G(@$$^W4GL("Z"))+1
 ;
 S TXT="" D S1
 ;
 I '$D(P1TOT) D
 .I $$HB S TXT=$$^%L1DC(P1DZ,1)_" "_$$PCTX("REPTODATE","S") Q
 .S TXT=$$PCTX("REPTODATE","S")_" "_$$^%L1DC(P1DZ,1)
 ;
 I $D(P1TOT),P1TOT'["-" D
 .I $$HB S TXT=DAT1_" "_$$PCTX("REPTODATE","S") Q
 .S TXT=$$PCTX("REPTODATE","S")_" "_DAT1
 ;
 I $D(P1TOT),P1TOT["-" D
 .S TXT=$G(%MDP("B"))_$$PCTX("REPTOPERIOD","S")_$G(%MDP("N")) D S1
 .S TXT="  "_DAT2_" - "_DAT1
 ;
 S TXTL=$L(TXT) D S1
 ;
 I $G(P1X("SHUL")) D
 .I $$HB S TXT=$J(P1X("SHUL")_" : "_$$PC^W4DICTBL,TXTL) D S1 Q
 .S TXT=$J($$PC^W4DICTBL,TXTL)_" : "_P1X("SHUL") D S1 Q
 ;
 I $G(P1X("PART")) D
 .I $$HB S TXT=$J(P1X("PART")_" : "_$$PCTX("POSNUMBER","S"),TXTL) D S1 Q
 .S TXT=$J($$PCTX("POSNUMBER","S")_" : "_P1X("PART"),TXTL) D S1 Q
 ;
 I $G(P1X("ULAM")) D
 .N UL S UL=P1X("ULAM")
 .S TXT=$G(@$$^W4GL("W4ATAR")@(UL))
 .I $$HB S TXT=$J(TXT_" "_UL_" : xz`",TXTL) D S1 Q
 .S TXT=$J($$PCTX("ULAM","S")_" : "_UL,TXTL) D S1 Q
 ;
 S TXT=$TR($J("",TXTL)," ","-") D S1
 S PRPTKUP=0,PTKUP=0
 N HFKP
 D
 .I '$D(P1TOT) D
 ..S PTKUP=$$PTKUP(NZ,P1DZ)
 ..I $G(PTKUP) S MZM=MZM+PTKUP,MZMS=MZMS+PTKUP,PRPTKUP=1
 .I $$HB S TXT=$J(MZM,7,2)_" :    onefn "_$J($G(MZQ),3) D S1 Q
 .S TXT=$J($G(MZQ),3)_" "_$$PCTX("CASH")_" : "_$J($G(MZM),7,2) D S1 Q
 ;
 I PRPTKUP D
 .I $$HB S TXT=$J(PTKUP,7,2)_" : (-) dtew zgizt " D S1 Q
 .S TXT=$J("",4)_$$PCTX("HFKSUM")_" (-) : "_$J($G(PTKUP),7,2) D S1 Q
 ;
 I $$MATB^W4PRM D
 .N SM S SM=0
 .S TXT="" D S1
 .N N,I S N=1,I=0
 .F  S N=$O(SUMMTB(N)) Q:N=""  D
 ..N SHAAR S SHAAR=1 I SUMMTB(N) S SHAAR=$P(SUMMTB(N),"!",2)/SUMMTB(N)
 ..S I=I+1 S TXT=$J(SUMMTB(N)*SHAAR,7,2)_" = "_$J(SHAAR,7,3)_" *"_$J(+SUMMTB(N),7,2)_" : "_$J($P($G(@$$^W4GL("P1SUGM")@(N)),"\",2),5) D S1
 .S TXT=$J(MZM-$G(SUMMTB),7,2)_$J("",19)_" : "_$$PCTX("NIS") D S1
 .S TXT="" D S1
 ;
 S TIP=$G(TIP)
 I $$^W4TIPMIN,$G(TIP) D
 .I $$^W4TIPCBU($G(P1DZ)) Q
 .D
 ..I $$HB S TXT=$J(TIP,7,2)_" :  "_$$TIPPS^W4TOT("")_" "_$J($G(TIQ),3) D S1 Q
 ..S TXT=$J($G(TIQ),3)_" "_$$ENG^%L1FRM($$TIPPS^W4TOT(""),$$WD^W4PCTX)_" : "_$J(TIP,7,2) D S1 Q
 ;
 I $$^W4TIPMIN&$G(TIP)!$G(PTKUP) D
 .I $$HB S TXT=$J(MZM-$S($$^W4TIPMIN:TIP,1:0)-$G(PTKUP),7,2)_" : ehp onefn "_$J("",3) D S1 Q
 .S TXT=$$BFSP_$$PCTX("CASHNETTO")_" : "_$J(MZM-$S($$^W4TIPMIN:TIP,1:0)-$G(PTKUP),7,2) D S1
 ;
 D
 .I $$HB S TXT=$J(CHKO,7,2)_" :    d`gnd "_$J($G(CHQ),3) D S1 Q
 .S TXT=$J($G(CHQ),3)_" "_$$PCTX("CHECK")_" : "_$J(CHKO,7,2)
 D
 .I $$HB,$G(CHKM) S TXT=$J(CHKM,7,2)_" : zi`wpa dxard "_$J($G(BNQ),3) D S1 Q
 .S TXT=$J($G(BNQ),3)_" "_$$PCTX("CHECK")_" : "_$J(CHKM,7,2)
 ;
 D
 .I $$HB S TXT=$J(ISR,7,2)_" :  hxk`xyi "_$J($G(ISR(1)),3,0) D S1 Q
 .S TXT=$J(ISR(1),3,0)_" "_$$PCTX("ISRACARD")_" : "_$J(ISR,7,2)
 D
 .I $$HB S TXT=$J(VIZ,7,2)_" :     dfie "_$J($G(VIZ(1)),3,0) D S1 Q
 .S TXT=$J(VIZ(1),3,0)_" "_$$PCTX("VISA")_" : "_$J(VIZ,7,2)
 D
 .I $$HB S TXT=$J(DNR,7,2)_" :   qxpiic "_$J($G(DNR(1)),3,0) D S1 Q
 .S TXT=$J(DNR(1),3,0)_" "_$$PCTX("DINERS")_" : "_$J(DNR,7,2)
 ;
 D
 .I $$HB S TXT=$J(AEX,7,2)_" : .qw` 'n` "_$J($G(AEX(1)),3,0) D S1 Q
 .S TXT=$J(AEX(1),3,0)_" "_$$PCTX("AEX")_" : "_$J(AEX,7,2)
 D
 .I $$HB S TXT=$J(ALPHA,7,2)_" :    ine`l "_$J($G(ALPHA(1)),3,0) D S1 Q
 .S TXT=$J(ALPHA(1),3,0)_" "_$$PCTX("LEUMI")_" : "_$J(ALPHA,7,2)
 ;
 D
 .I $$HB S TXT=$J(KK,7,2)_" : "_$J($$^W4VT(7),8)_" "_$J($G(KK(1)),3,0) D S1 Q
 .S TXT=$J(KK(1),3,0)_" "_$$PCTX("KK")_" : "_$J(KK,7,2)
 ;
 I $G(@$$^W4PRM@("MP")) D
 .I $$HB S TXT=$J(MP,7,2)_" :   qtihlen "_$J($G(MP(1)),3,0) D S1 Q
 .S TXT=$J(MP(1),3,0)_" "_$$PCTX("MP")_" : "_$J(MP,7,2)
 ;
 D
 .I $$HB S TXT=$J(FI,7,2)_" :   ihipit "_$J($G(FI(1)),3,0) D S1 Q
 .S TXT=$J(FI(1),3,0)_" "_$$PCTX("FI")_" : "_$J(FI,7,2)
 ;
 D
 .I $$HB S TXT=$J(GFC,7,2)_" :cx`w htib "_$J($G(GFC(1)),3,0) D S1 Q
 .S TXT=$J(GFC(1),3,0)_" "_$$PCTX("GFC")_" : "_$J(GFC,7,2)
 ;
 D
 .D KAV
 .I $$HB D  Q
 ..S TXT=$J(SCA,7,2)_" : `""k k""dq "_$J(SCA(1),3,0) D S1
 ..S TXT=$J(CAOUT,7,2)_" : uega eaiegy `""k k""dq"_$J($G(CAOUT(1)),3,0) D S1
 .
 .S TXT=$J(SCA(1),3,0)_" "_$$PCTX("TOTALCA")_" : "_$J(SCA,7,2)
 .S TXT=$J($G(CAOUT(1)),3,0)_" "_$$PCTX("TOTALCAOUT")_" : "_$J(CAOUT,7,2)
 ;
 I $G(SMC) D
 .I $$HB S TXT=$J(SMC,7,2)_" : ""w'v iin""-a mley mkezn"_$J($G(SMC(1)),3,0) D S1
 .I '$$HB S TXT=$J(SMC(1),3,0)_" "_$$PCTX("SMC")_" : "_$J(SMC,7,2)
 .I $$HB D
 ..S TXT=$J(SCA-SMC,7,2)_" : zkxrna mley"_$J($G(SCA(1))-$G(SMC(1)),3,0) D S1
 .I '$$HB D
 ..S TXT=$J(SCA(1)-SMC(1),3,0)_" "_$$PCTX("PAIDINSYSTEM")_" : "_$J(SCA-SMC,7,2)
 ;
 S TXT="" D S1
 D KAV
 I $$HB S TXT=$J(SHUM,7,2)_" : ehp oeict k""dq" D S1
 I '$$HB S TXT=$$BFSP_$$PCTX("TOTALNETTO")_" : "_$J(SHUM,7,2) D S1
 ;
 D MAM
 ;
 I '$$^W4LKH D
 .I $$HB D
 ..S TXT=$J($G(ASR),7,2)_" : dtwd k""dq "_$J($G(ASR(1)),3,0) D S1
 ..N MHIROT S MHIROT=$G(ASR)+$G(TL)+SHUM
 ..S TXT=$J(MHIROT,7,2)_" : zexikn k""dq" D S1
 ..I $G(DT1),'$$NOMAM^W4PRM D
 ...S TXT=$J(MHIROT*100/(100+$$MAMD^W4L(DT1)),7,2)_" : n""rn iptl zexikn k""dq" D S1
 ..S TXT="" D S1
 ..S TXT=$J($G(@$$^W4GL("P1MG")@(P1DZ)),7,0)_" : dxibn zegizt 'qn " D S1
 ..;;I $$SF^W4PRM S TXT=$J(MZMS,7,2)_" :    dxibn onefn" D S1
 .
 .I '$$HB D
 ..S TXT=$J($G(ASR(1)),3,0)_" "_$$PCTX("TOTCRED")_" : "_$J($G(ASR),7,2) D S1
 ..S TXT=$$BFSP_$$PCTX("TOTSALES")_" : "_$J($G(ASR)+$G(TL)+SHUM,7,2) D S1
 ..S TXT="" D S1
 ..S TXT=$$BFSP_$$PCTX("TOTOPNDRW")_" "_$J($G(@$$^W4GL("P1MG")@(P1DZ)),7,0)
 ;
 D KHMK
 ;
 I $$^W4LKH,'$$PART D
 .S TXT=$J(HB,7,2)_" :  qn zeipeayg k""dq"_$J(HBQ,4) D S1
 .S TXT="[-] "_$J(HBZ,7,2)_" : iekif qn 'yg k""dq"_$J(HBZQ,4) D S1
 .S TXT=$J(TM,7,2)_" : gelyn zecerz k""dq"_$J(TMQ,4) D S1
 .S TXT="" D S1
 .D KAV
 .S TXT=$J(SHUM+HB+TM-HBZ,7,2)_" : zexikn k""dq" D S1
 .S TXT="" D S1
 ;
 I $G(@$$^W4PRM@("ZM")),$G(DOCH)="Z",'$$PART D  ; --- Z MIZTABER
 .N N,N1,I,DAT,Z,ZM S ZM=0
 .I $D(@$$^W4GL("ZM"))#2,$D(@$$^W4GL("ZM")@("LAST"))#2 D  G ZME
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
 .I $$HB S TXT=$J(ZM,9,2)_" : xahvn oeict k""dq" D S1
 .I '$$HB S TXT=$$BFSP_$$PCTX("NETTOACCUM")_" : "_$J(ZM,9,2) D S1
 .D ^%S2GLSV($$^W4GL("ZM"),$$^W4FGIB)
 .Q
 ;
 ;
 S MSDMSL=0,TAWMSD=+$$TAWMSD^W4PRM
 ;
 I '$$KZR,'$$^W4LKH,'$$SUPER^W3PRM,$$MSD^W4PRM!$$TAW^W4PRM!$$MSL^W4PRM I '$G(P1X("SHUL")) D
 .S MSDMSL=1
 .
 .N SUMMSD,SUMAMSD,SUMTAW,SUMATAW,SUMMSL,SUMAMSL D
 ..I $$PART N SMSH S SMSH=0
 ..S (SUMMSD,SUMAMSD,SUMTAW,SUMATAW,SUMMSL,SUMAMSL)=0
 .
 .I '$$MSD^W4PRM G TAW
 .
 .D PCD("S") S TXT="" D S1
 .;
 .D KAV
 .N SD S SD=SSOAD I $G(TAWMSD) S SD=SOADR
 .N TXMSD S TXMSD="dcrqn"
 .I $$TAW^W4PRM!$$SUPER^W3PRM S TXMSD="dtew"
 .I $$HB D
 .        .S TXT=$J(SUMMSD,7,2)_" : "_TXMSD_" ehp oeict k""dq" D S1
 .       .S TXT=$J(SUMAMSD,7,2)_" : "_TXMSD_" ly dtwd k""dq" D S1
 ..S TXT=$J(SUMMSD+SUMAMSD,7,2)_" : "_TXMSD_" ly zexikn k""dq" D S1
 ..
 ..S TXT=$J(SD,7,0)_" :  zegewl k""dq " D S1
 ..I SD S TXT=$J(SUMMSD+SUMAMSD/SD,7,2)_" :  gewll rvenn " D S1
 .
 .I '$$HB D
 . .S TXT=$$PCTX("TOTNETTOREST")_" : "_$J(SUMMSD,7,2) D S1
 . .S TXT=$$PCTX("TOTCREDREST")_" : "_$J(SUMAMSD,7,2) D S1
 . .S TXT=$$PCTX("TOTALREST")_" : "_$J(SUMMSD+SUMAMSD,7,2) D S1
 . .S TXT=$$PCTX("TOTALGUESTS")_" : "_$J(SD,7,0) D S1
 . .I SD S TXT=$$PCTX("AVERAGE2DINER")_" : "_$J(SUMMSD+SUMAMSD/SD,7,2)
 .;
 .S TXT="" D S1
TAW .
 .I '$G(TAWMSD) D  G MSL
 ..N RKV F RKV="MZM","TIP","CHK","ISR","VIZ","DNR","AEX","JSB","ALPHA","MP","KK","FI","GFC" D
 ...S @RKV@("L")=$G(@RKV@("L"))+$G(@RKV@("T"))
 ...S @RKV@("L1")=$G(@RKV@("L1"))+$G(@RKV@("T1"))
 .
 .D PCD("W") S TXT="" D S1
 .D KAV
 .;
 .D
 ..N SUMT S SUMT=$G(SUMTAW)+$G(SUMATAW)
 ..I $$HB D
 ...S TXT=$J($G(SUMTAW),7,2)_" : TAW ehp oeict k""dq" D S1
 ...S TXT=$J($G(SUMATAW),7,2)_" : TAW   ly dtwd" D S1
 ...S TXT=$J(SUMT,7)_" :  TAW k""dq " D S1
 ...S TXT=$J($G(SMSDW),7)_" :  TAW zepnfd 'qn" D S1
 ...I $G(SMSDW) S TXT=$J(SUMT/SMSDW,7,2)_" :  TAW dpnfdl rvenn" D S1
 ..I '$$HB D
 ...S TXT=$$PCTX("TOTNETTOTAW")_" : "_$J($G(SUMTAW),7,2) D S1
 ...S TXT=$$PCTX("TOTCREDTAW")_" : "_$J($G(SUMATAW),7,2) D S1
 ...S TXT=$$PCTX("TOTALTAW")_" : "_$J(SUMT,7,2) D S1
 ...S TXT=$$PCTX("TOTALTAWORDS")_" : "_$J(SMSDW,7,2) D S1
 ...I $G(SMSDW) S TXT=$$PCTX("TOTALTAWAV")_" : "_$J(SUMT/SMSDW,7,2) D S1
 .
MSL .I '$$MSL^W4PRM G MSLE
 .D PCD("L") S TXT="" D S1
 .D KAV
 .
 .I $$HB D
 ..S TXT=$J(SUMMSL,7,2)_" : migelyn ehp oeict k""dq" D S1
 ..;
 ..I SUMDLP,'$$PART D
 ...S TXT=$J(SUMDLP,7,2)_" :  (migelyn) zgwl "_$S($$TAWMSD^W4PRM:"k""dq",1:" ekeza") D S1
 ..S TXT=$J(SUMAMSL,7,2)_" : migelyn ly dtwd" D S1
 .
 .I '$$HB D
 ..S TXT=$$PCTX("TOTNETTODLV")_" : "_$J($G(SUMMSL),7,2) D S1
 ..I SUMDLP,'$$PART S TXT=$$PCTX("TOTNETTOTAW")_" : "_$J($G(SUMDLP),7,2) D S1
 ..S TXT=$$PCTX("TOTCREDDLV")_" : "_$J($G(SUMAMSL),7,2) D S1
 .
 .N SAHMSL S SAHMSL=SUMMSL+SUMAMSL ;;+SUMDLP+SUMADLP
 .I $$PART S SAHMSL=SUMMSL+SUMAMSL
 .
 .I '$$PART D
 ..I SUMADLP D
 ...I $$HB S TXT=$J(SUMADLP,7,2)_" : (migelyn) zgwl ly dtwd" D S1 Q
 ...I '$$HB S TXT=$$PCTX("TOTCREDTAW")_" : "_$J($G(SUMADLP),7,2) D S1
 .
 .I $$HB D
 ..S TXT=$J(SAHMSL,7,2)_" : migelyn zexikn k""dq" D S1
 ..S TXT=$J(SMSH,7)_" : migelyn zenk k""dq " D S1
 ..S TXT=$J(SMSHT,7)_" : ""zgwl"" zenk ekeza" D S1
 ..I SMSH S TXT=$J(SAHMSL/SMSH,7,2)_" : gelynl rvenn" D S1
 ..I SMSHT S TXT=$J(SUMDLP+SUMADLP/SMSHT,7,2)_" :  zgwl rvenn" D S1
 .
 .I '$$HB D
 ..S TXT=$$PCTX("TOTSALESDLV")_" : "_$J($G(SAHMSL),7,2) D S1
 ..S TXT=$$PCTX("TOTQNDLV")_" : "_$J($G(SMSH),7) D S1
 ..I SMSH S TXT=$$PCTX("TOTAVRGDLV")_" : "_$J($G(SAHMSL)/(SMSH-SMSHT),7,2) D S1
 ..I SMSHT S TXT=$$PCTX("TOTAVRGTAW")_" : "_$J(SUMDLP+SUMADLP/SMSHT,7,2) D S1
 .
 .S TXT="" D S1
 .D KAV1
MSLE .S TXT="" D S1
 .I $$HB S TXT=$J(SHUM,7,2)_" : ehp oeict k""dq" D S1
 .I '$$HB S TXT=$$PCTX("TOTALNETTO")_" : "_$J(SHUM,7,2) D S1
 ;
 I $$LL^W4PRM D
 .I $$HB D
 ..S TXT=$J(LLQNS,7)_" : ""zayl"" zepnfd zenk" D S1
 ..S TXT=$J(LLSUMS,7,2)_" : ""zayl"" zepnfd k""dq" D S1
 ..S TXT=$J(LLQNT,7)_" : ""zgwl"" zepnfd zenk" D S1
 ..S TXT=$J(LLSUMT,7,2)_" : ""zgwl"" zepnfd k""dq" D S1
 ..I $$PODNOS^W4PRM D
 ...S TXT=$J(LLQNM,7)_" : ""ybnd lr"" zepnfd zenk" D S1
 ...S TXT=$J(LLSUMM,7,2)_" : ""ybnd lr"" zepnfd k""dq" D S1
 .I '$$HB D
 ..S TXT=$$PCTX("TOTQNSITORD")_" : "_$J(LLQNS,7) D S1
 ..S TXT=$$PCTX("TOTSITORD")_" : "_$J(LLSUMS,7) D S1
 ..S TXT=$$PCTX("TOTQNTAKEORD")_" : "_$J(LLQNT,7) D S1
 ..S TXT=$$PCTX("TOTTAKEORD")_" : "_$J(LLSUMT,7) D S1
 .S TXT="" D S1
 ;
 I HSHUM D
 .S TXT=$TR($J("",TXTL)," ","-") D S1
 .S TXT="" D S1
 .I '$D(P1TOT) D
 ..I $$HB S TXT=$$^%L1DC(P1DZ,1)_" jix`zl zelaw g""ec" D S1 Q
 ..I '$$HB S TXT=$$PCTX("RECEIPTREPORT2DATE")_" "_$$^%L1DC(P1DZ,1) D S1 Q
 .I $D(P1TOT),P1TOT'["-" D
 ..I $$HB S TXT=P1TOT_" jix`zl zelaw g""ec" D S1 Q
 ..I '$$HB S TXT=$$PCTX("RECEIPTREPORT2DATE")_" "_P1TOT D S1 Q
 .I $D(P1TOT),P1TOT["-" D
 ..I $$HB S TXT=" : dtewzl zelaw g""ec" D S1
 ..I '$$HB S TXT=$$PCTX("RECEIPTREPORT2PERIOD") D S1
 .I $D(P1TOT) S TXT="  "_$$RNGDAT(P1TOT) D S1
 .D KAV
 .
 .I $$HB D
 ..S TXT=$J(HMZM,7,2)_" :    onefn" D S1
 ..S TXT=$J(HCHKO+$G(HCHKM),7,2)_" :    d`gnd" D S1
 ..S TXT=$J(HCHKB,7,2)_" : 'pa dxard" D S1
 ..I '$$^W4LKH S TXT=$J(HTL,7,2)_" :     yelz" D S1
 ..S TXT=$J(HISR,7,2)_" :  hxk`xyi "_$J($G(HISR(1)),3,0) D S1
 ..S TXT=$J(HVIZ,7,2)_" :     dfie "_$J($G(HVIZ(1)),3,0) D S1
 ..S TXT=$J(HDNR,7,2)_" :   qxpiic "_$J($G(HDNR(1)),3,0) D S1
 ..S TXT=$J(HAEX,7,2)_" :      AEX "_$J($G(HAEX(1)),3,0) D S1
 ..S TXT=$J(HALPHA,7,2)_" :    ine`l "_$J($G(HALPHA(1)),3,0) D S1
 ..S TXT=$J(HKK,7,2)_" : "_$J($$^W4VT($$GFC^W4VT),8)_" "_$J($G(HKK(1)),3,0) D S1
 ..S TXT=$J(HFI,7,2)_" :   ihipit "_$J($G(HFI(1)),3,0) D S1
 ..S TXT="" D S1
 ..S TXT=$J(HSCA,7,2)_" : `""k k""dq "_$J($G(HSCA(1)),3,0) D S1
 ..S TXT="" D S1
 ..S TXT=$J(HSHUM,7,2)_" : lawzd k""dq" D S1
 .
 .I '$$HB D
 ..S TXT=$$BFSP_$$PCTX("CASH")_" : "_$J(HMZM,7,2)
 ..S TXT=$$BFSP_$$PCTX("CHECK")_" : "_$J(HCHKO+$G(HCHKM),7,2)
 ..S TXT=$$BFSP_$$PCTX("MVBANK")_" : "_$J(HCHKB,7,2)
 ..I '$$^W4LKH S TXT=$$BFSP_$$PCTX("COUPON")_" : "_$J(HTL,7,2)
 ..S TXT=$J($G(HISR(1)),3,0)_" "_$$PCTX("ISRACARD")_" : "_$J(HISR,7,2)
 ..S TXT=$J($G(HVIZ(1)),3,0)_" "_$$PCTX("VISA")_" : "_$J(HVIZ,7,2)
 ..S TXT=$J($G(HDNR(1)),3,0)_" "_$$PCTX("DINERS")_" : "_$J(HDNR,7,2)
 ..S TXT=$J($G(HAEX(1)),3,0)_" "_$$PCTX("AEX")_" : "_$J(HAEX,7,2)
 ..S TXT=$J($G(HALPHA(1)),3,0)_" "_$$PCTX("LEUMI")_" : "_$J(HALPHA,7,2)
 ..S TXT=$J($G(HKK(1)),3,0)_" "_$$PCTX("KK")_" : "_$J(HKK,7,2)
 ..S TXT=$J($G(HFI(1)),3,0)_" "_$$PCTX("FI")_" : "_$J(HFI,7,2)
 ..S TXT="" D S1
 ..S TXT=$J($G(HSCA(1)),3,0)_" "_$$PCTX("TOTALCA")_" : "_$J(HSCA,7,2)
 ..S TXT="" D S1
 ..S TXT=$$BFSP_$$PCTX("TOTALRCV")_" : "_$J(HSHUM,7,2)
 .D KAV
 .S TXT="" D S1
 ;
 I $G(@$$^W4PRM@("DMGRA"))!HSHUM D DMGRA
 ;
 S TXT="" D S1
 ;
 I HSHUM D
 .I $$HB S TXT=$J(SHUM,7,2)_" : ehp oeict k""dq" D S1 Q
 .I '$$HB S TXT=$$PCTX("TOTALNETTO")_" : "_$J(SHUM,7,2) D S1 Q
 ;
 I '$$^W4LKH D
 .I $$HB S TXT=$J(TL,7,2)_" : yelz" D S1 Q
 .I '$$HB S TXT=$$PCTX("COUPON")_" : "_$J(TL,7,2) D S1 Q
 ;
 I '$$^W4LKH,$G(@$$^W4PRM@("TOTNA")) D
 .I $$HB D
 ..S TXT=$J(ASR,7,2)_" : dtwd k""dq "_$J($G(ASR(1)),3,0) D S1
 ..S TXT="" D S1
 ..S TXT=$J(ASR+TL+SHUM,7,2)_" : zexikn k""dq" D S1
 .I '$$HB D
 ..S TXT=$$BFSP_$$PCTX("TOTALCREDIT")_" : "_$J(ASR,7,2) D S1
 ..S TXT="" D S1
 ..S TXT=$$BFSP_$$PCTX("TOTALSALES")_" : "_$J(ASR+TL+SHUM,7,2)
 .S TXT="" D S1
 ;
 N TIPIM S TIPIM="mitih"
 I '$$HB S TIPIM="Tips"
 I $L($G(@$$^W4PRM@("TIPPS"))) S TIPIM=@$$^W4PRM@("TIPPS")
 ;
 I '$$KZR,'$$TIPNO^W4TIPPD($G(DT1)),'$$^W4LKH,'$$NOTIPALL^W4PRM D
 .I $$HB D
 ..S TXT=$J($G(TMZ),7,2)_" :  onefna "_TIPIM D S1
 ..S TXT=$J($G(TCA),7,2)_" :   `""ka "_TIPIM D S1
 ..S TXT=$J($G(TASR),7,2)_" :  dtwda "_TIPIM D S1
 ..S TXT=$J($G(TCHK),7,2)_" :   w'va "_TIPIM D S1
 ..S TXT=$J($G(TIP),7,2)_" : "_TIPIM_" k""dq" D S1
 .I '$$HB D
 ..S TXT=TIPIM_" "_$$PCTX("INCASH")_" : "_$J($G(TMZ),7,2) D S1
 ..S TXT=TIPIM_" "_$$PCTX("INCREDCA")_" : "_$J($G(TCA),7,2) D S1
 ..S TXT=TIPIM_" "_$$PCTX("INCRED")_" : "_$J($G(TASR),7,2) D S1
 ..S TXT=TIPIM_" "_$$PCTX("INCHECK")_" : "_$J($G(TCHK),7,2) D S1
 ..S TXT=TIPIM_" : "_$J($G(TIP),7,2) D S1
 ;
 I '$$KZR,$$^W4TIPPD($G(DT1)),'$$NOMAM^W4PRM,'$$^W4LKH,'$$NOTIPALL^W4PRM D
 .I $$^W4TIPCBU($G(DT1)) Q
 .I $$HB S TXT=$J(TIP*100/(100+AHMAM),7,2)_" : n""rn iptl "_TIPIM D S1 Q
 .I '$$HB S TXT=TIPIM_" "_$$PCTX("BEFORETAX")_" : "_$J(TIP*100/(100+AHMAM),7,2) D S1 Q
 ;
 I $$HB D
 .S TXT=$J(HNHS,7,2)_" : mildpn zegpd k""dq " D S1
 .     S TXT=$J($G(HNHL),7,2)_" : dtwd zegewll zegpd " D S1
 .I $G(HNHCIB) S TXT=$J($G(HNHCIB),7,2)_" :'SODEXO' zegpd k""dq " D S1
 .I '$$^W4LKH S TXT=$J($G(HNHT),7,2)_" :miyelz zegpd k""dq " D S1
 .I $G(HNHP) S TXT=$J(HNHP,7,2)_" : mihixtl zegpd k""dq " D S1
 .S TXT=$J(MIN3,7,2)_" : miekif k""dq " D S1
 .S TXT=$J(DMSHS,7,2)_" : gelyn inc k""dq " D S1
 ;
 I '$$HB D
 .S TXT=$$PCTX("TOTALDISC")_" : "_$J(HNHS,7,2) D S1 Q
 .S TXT=$$PCTX("TOTCREDDISC")_" : "_$J(HNHL,7,2) D S1 Q
 .I $G(HNHCIB) S TXT=$$PCTX("TOTCIBDISC")_" : "_$J(HNHCIB,7,2) D S1 Q
 .I '$$^W4LKH S TXT=$$PCTX("TOTCOUPDISC")_" : "_$J(HNHT,7,2) D S1 Q
 .I $G(HNHP) S TXT=$$PCTX("TOTITEMDISC")_" : "_$J(HNHP,7,2) D S1 Q
 .S TXT=$$PCTX("TOTALZIC")_" : "_$J(MIN3,7,2) D S1 Q
 .S TXT=$$PCTX("TOTDLVFEE")_" : "_$J(DMSHS,7,2) D S1 Q
 ;
 I '$$^W4LKH D
 .N SUMP S SUMP=SUMB-$G(BIT)-$S($G(@$$^W4PRM@("BRTDM")):DMSHS,1:0)
 .I $$TIPMIN^W4TIPPD S SUMP=SUMP-$G(TIP)
 .I $$HB S TXT=$J(SUMP,7,2)_" : mekqa mihixt zexikn " D S1
 .I '$$HB S TXT=$$PCTX("TOTALITEMSALES")_" : "_$J(SUMP,7,2) D S1
 ;
 I $$HB D
 .I '$G(@$$^W4PRM@("BITA")) S TXT=$J($G(BIT),7,2)_" : milehia k""dq " D S1
 .I $G(@$$^W4PRM@("BITA")) S TXT=$J($G(BIT),7,2)_" :miitqk milehia k""dq " D S1
 .S TXT=$J(SUMB,7,2)_" : ehexa k""dq " D S1
 ;
 I '$$HB D
 .S TXT=$$PCTX("TOTALDEL")_" : "_$J($G(BIT),7,2) D S1
 .S TXT=$$PCTX("TOTALBRUTTO")_" : "_$J($G(SUMB),7,2) D S1
 ;
 S TXT="" D S1
 K NOPC
 ;
 I $D(GFC("GFCA"))>9 D GFCA
 ;
 I $$^W4LKH D  G END
 .I '$G(DISP),$D(%MDP("CUT")) D
 ..D ^W4CUT(PRINT,%MDP("CUT"))
 ;
 I $G(@$$^W4PRM@("MSD")),'MSDMSL D
 .I $$HB D
 ..S TXT=$J(SSOAD,7,0)_" :  zegewl k""dq " D S1
 ..I SSOAD S TXT=$J(SHUM+ASR/SSOAD,7,2)_" :  gewll rvenn " D S1
 .I '$$HB D
 ..S TXT=$$PCTX("TOTALGUESTS")_" : "_$J($G(SSOAD),7,0) D S1
 ..I SSOAD S TXT=$$PCTX("AVRG2DINER")_" : "_$J(SHUM+ASR/SSOAD,7,2) D S1
 ;
 I $$MSL^W4PRM,'MSDMSL D
 .I $$HB S TXT=$J(SMSH,7)_" : migelyn k""dq " D S1 Q
 .S TXT=$$PCTX("TOTALDLV")_" : "_$J($G(SMSH),7,0) D S1
 ;
 I +$G(P1X)'=2,+$G(P1X)'=7,+$G(P1X)'=8,+$G(P1X)'=9,'$G(DISP),$D(%MDP("CUT")) D
 .I $G(@$$^W4PRM@("DOCHP")) Q
 .D ^W4CUT(PRINT,%MDP("CUT"))
 ;
 I $G(@$$^W4PRM@("OPNZDRV")),$G(DOCH)="Z",'$G(DISP),$D(%MDP("P")),$G(PRINT)'="" D
 .N ST S ST=%MDP("P") D S11^W4PCST
 ;
 I '$$KZR,$G(@$$^W4PRM@("ZXBIT")),$G(@$$^W4PRM@("ZXBIT2TOT")) D
 .I $G(DOCH)="X",$G(@$$^W4PRM@("ZXBIT"))=1 Q
 .N SM1 S SM1=1
 .D ZXBIT^W4SGYOM(P1DZ),ZXHNH^W4SGYOM(P1DZ)
 ;
END Q
 ;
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
 .S Z("V")=0 F J=1:1:9 D
 ..;;I J=$$GFC^W4VT,$$PAPJ^W4PRM Q
 ..S Z("V")=Z("V")+$G(@("Z(""V"_J_""")"))
 .
 .S Z("A")=$G(Z("A"))+$G(Z("F"))+$G(Z("G"))+$G(Z("V"))
 .I '$G(@$$^W4PRM@("TOTNA")) S Z("A")=Z("A")+$G(Z("H"))
 .I $$^W4TIPMIN S Z("A")=Z("A")-$G(Z("T"))
 .S $P(@$$^W4GL("Z1")@(DAT,N1),"^",2)="ZM"
 Q
 ;
PCD(IND) ;
 N TXT,TXTL
 S TXT="" D S1
 N DM D
 .I $$HB S DM=$S(IND="S":"dcrqn",IND="L":"migelyn",IND="W":"TAW",1:"") Q
 .S DM=$S(IND="S":$$PCTX("RESTAURANT"),IND="L":$$PCTX("DELIEVERIES"),IND="W":"TAW",1:"") Q
 ;
 I '$D(P1TOT) D
 .I $$HB S TXT=$$^%L1DC(P1DZ,1)_" jix`zl "_DM_" g""ec" Q
 .I '$$HB S TXT=$$PCTX("RESTREPORT","S",DM_"<>"_$$^%L1DC(P1DZ,1))
 ;
 I $D(P1TOT),P1TOT'["-" D
 .I $$HB S TXT=P1TOT_" jix`zl "_DM_" g""ec" Q
 .I '$$HB S TXT=$$PCTX("RESTREPORT","S",DM_"<>"_P1TOT)
 ;
 S TXTL=$L(TXT)
 ;
 I $D(P1TOT),P1TOT["-" D
 .S TXT=$TR($J("",TXTL)," ","-") D S1
 .I $$HB S TXT=" : dtewzl "_DM_" g""ec" D S1
 .I '$$HB S TXT=$$PCTX("RESTPERIODREPORT","S",DM) D S1
 .S TXT="  "_$$RNGDAT(P1TOT)
 ;
 S TXTL=$L(TXT) D S1
 S TXT=$TR($J("",TXTL)," ","-") D S1
 ;
 N MZMN
 ;
 I $$HB D
 .S TXT=$J($G(MZM(IND)),7,2)_" :    onefn" D S1
 .S MZMN=$G(MZM(IND))
 .I $$^W4TIPMIN,'$$NOTIPALL^W4PRM S TXT=$J($G(TIP(IND)),7,2)_" :   "_$$TIPPS^W4TOT("") D S1 D
 ..S MZMN=$G(MZM(IND))-$G(TIP(IND))
 .S TXT=$J($G(CHK(IND)),7,2)_" :    d`gnd" D S1
 .S TXT=$J($G(ISR(IND)),7,2)_" :  hxk`xyi "_$J($G(ISR(IND_1)),3,0) D S1
 .S TXT=$J($G(VIZ(IND)),7,2)_" :     dfie "_$J($G(VIZ(IND_1)),3,0) D S1
 .S TXT=$J($G(DNR(IND)),7,2)_" :   qxpiic "_$J($G(DNR(IND_1)),3,0) D S1
 .S TXT=$J($G(AEX(IND)),7,2)_" :      AEX "_$J($G(AEX(IND_1)),3,0) D S1
 .S TXT=$J($G(ALPHA(IND)),7,2)_" :    ine`l "_$J($G(ALPHA(IND_1)),3,0) D S1
 .S TXT=$J($G(KK(IND)),7,2)_" : "_$J($$^W4VT($$GFC^W4VT),8)_" "_$J($G(KK(IND_1)),3,0) D S1
 .I $G(MP(IND)) S TXT=$J(MP(IND),7,2)_" :   qtihlen "_$J($G(MP(IND_1)),3,0) D S1
 .S TXT=$J($G(FI(IND)),7,2)_" :   ihipit "_$J($G(FI(IND_1)),3,0) D S1
 .S TXT=$J($G(GFC(IND)),7,2)_" :  cx`w htib "_$J($G(GFC(IND_1)),3,0) D S1
 ;
 I '$$HB D
 .S TXT=$$BFSP_$$PCTX("CASH")_" : "_$J($G(MZM(IND)),7,2) D S1
 .S MZMN=$G(MZM(IND))
 .I $$^W4TIPMIN,'$$NOTIPALL^W4PRM D
 ..S TXT=$$BFSP_$$TIPPS^W4TOT("")_" : "_$J($G(TIP(IND)),7,2) D S1 
 ..S MZMN=$G(MZM(IND))-$G(TIP(IND))
 .S TXT=$$BFSP_$$PCTX("CHECK")_" : "_$J($G(CHK(IND)),7,2) D S1
 .S TXT=$J($G(ISR(IND_1)),3,0)_" "_$$PCTX("ISRACARD")_" : "_$J($G(ISR(IND)),7,2) D S1
 .S TXT=$J($G(VIZ(IND_1)),3,0)_" "_$$PCTX("VISA")_" : "_$J($G(VIZ(IND)),7,2) D S1
 .S TXT=$J($G(DNR(IND_1)),3,0)_" "_$$PCTX("DINERS")_" : "_$J($G(DNR(IND)),7,2) D S1
 .S TXT=$J($G(AEX(IND_1)),3,0)_" "_$$PCTX("AEX")_" : "_$J($G(AEX(IND)),7,2) D S1
 .S TXT=$J($G(ALPHA(IND_1)),3,0)_" "_$$PCTX("LEUMI")_" : "_$J($G(ALPHA(IND)),7,2) D S1
 .S TXT=$J($G(KK(IND_1)),3,0)_" "_$$PCTX("KK")_" : "_$J($G(KK(IND)),7,2) D S1
 .I $G(MP(IND)) S TXT=$J(MP(IND_1),3,0)_" "_$$PCTX("MP")_" : "_$J(MP(IND),7,2) D S1
 .S TXT=$J($G(FI(IND_1)),3,0)_" "_$$PCTX("FI")_" : "_$J($G(FI(IND)),7,2) D S1
 .S TXT=$J($G(GFC(IND_1)),3,0)_" "_$$PCTX("GIFTCARDS")_" : "_$J($G(GFC(IND)),7,2) D S1
 ;
 S TXT="" D S1
 N KK S KK=$G(KK(IND))
 N KK1 S KK1=$G(KK(IND_1))
 ;;I $$PAPJ^W4PRM S (KK,KK1)=0
 N SCA S SCA=$G(ISR(IND))+$G(VIZ(IND))+$G(DNR(IND))+$G(AEX(IND))+KK+$G(ALPHA(IND))+$G(FI(IND))
 S SCA(IND_1)=$G(ISR(IND_1))+$G(VIZ(IND_1))+$G(DNR(IND_1))+$G(AEX(IND_1))+KK1+$G(ALPHA(IND_1))+$G(FI(IND))
 ;
 S MZMN=$G(MZMN)
 ;
 I IND="S" D
 .S SUMMSD=SUMMSD+MZMN+$G(CHK(IND))+SCA+$G(GFC(IND))
 .S SUMAMSD=SUMAMSD+$G(ASR(IND))
 ;
 I IND="W" D
 .S SUMTAW=SUMTAW+MZMN+$G(CHK(IND))+SCA+$G(GFC(IND))
 .S SUMATAW=SUMATAW+$G(ASR(IND))
 ;
 I IND="L" D
 .S SUMMSL=SUMMSL+MZMN+$G(CHK(IND))+SCA+$G(GFC(IND))
 .S SUMAMSL=SUMAMSL+$G(ASR(IND))
 .I $$PART S SMSH=$G(CHK(IND_1))+$G(MZM(IND_1))+$G(SCA(IND_1))
 ;
 I $$HB S TXT=$J(SCA,7,2)_" : `""k k""dq "_$J($G(SCA(IND_1)),3,0) D S1
 I '$$HB S TXT=$J(SCA(IND_1),3,0)_" "_$$PCTX("TOTALCA")_" : "_$J(SCA,7,2) D S1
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
 I $$NOTIPALL^W4PRM Q 1
 Q $G(@$$^W4PRM@("TIPNOZ"))
 ;
 ;
DMGRA ;
 I '$D(P1TOT) D
 .I $$HB S TXT=$$^%L1DC(P1DZ,1)_" jix`zl dxibn g""ec" D S1 Q
 .I '$$HB S TXT=$$PCTX("REPORTCSRDRW","S")_" "_$$^%L1DC(P1DZ,1) D S1 Q
 I $D(P1TOT),P1TOT'["-" D
 .I $$HB S TXT=P1TOT_" jix`zl dxibn g""ec" Q
 .S TXT=$$PCTX("REPORTDRW2DATE","S")_" "_P1TOT D S1 Q
 ;
 I $D(P1TOT),P1TOT["-" D
 .I $$HB S TXT=" : dtewzl dxibn g""ec" D S1
 .I '$$HB S TXT=$$PCTX("REPORTDRW2PERIOD","S")_" "_P1TOT D S1 Q
 .S TXT="  "_$$RNGDAT(P1TOT) D S1
 ;
 D KAV
 ;
 I $$HB D
 .S TXT=$J(MZMS,7,2)_" :    dxibn onefn" D S1
 .S TXT=$J(CHKS+$G(CHKMS),7,2)_" :    dxibn z`gnd" D S1
 .I '$$^W4LKH S TXT=$J(TLS,7,2)_" :     dxibn yelz" D S1
 .S TXT=$J(ISRS,7,2)_" : dxibn   hxk`xyi "_$J($G(ISR(1))+$G(HISR(1)),3,0) D S1
 .S TXT=$J(VIZS,7,2)_" : dxibn      dfie "_$J($G(VIZ(1))+$G(HVIZ(1)),3,0) D S1
 .S TXT=$J(DNRS,7,2)_" : dxibn    qxpiic "_$J($G(DNR(1))+$G(HDNR(1)),3,0) D S1
 .S TXT=$J(AEXS,7,2)_" : dxibn       AEX "_$J($G(AEX(1))+$G(HAEX(1)),3,0) D S1
 .S TXT=$J(ALPHAS,7,2)_" :   dxin    ine`l "_$J($G(ALPHA(1))+$G(HALPHA(1)),3,0) D S1
 .S TXT=$J(KKS,7,2)_" : dxibn "_$J($$^W4VT(7),9)_" "_$J($G(KK(1))+$G(HKK(1)),3,0) D S1
 .S TXT=$J(MPS,7,2)_" : dxibn   qtihlen "_$J($G(MP(1)),3,0) D S1
 .S TXT=$J(FIS,7,2)_" : dxibn    ihipit "_$J($G(FI(1))+$G(HFI(1)),3,0) D S1
 .S TXT=$J(GFCS,7,2)_" : dxibn  cx`whtib "_$J($G(GFC(1)),3,0) D S1
 .S TXT="" D S1
 .S TXT=$J(CAS,7,2)_" : dxibn `""k k""dq" D S1
 ;
 I '$$HB D
 .S TXT=$$BFSP_$$PCTX("TOTCASHDRW")_" : "_$J(MZMS,7,2) D S1
 .S TXT=$$BFSP_$$PCTX("TOTCHKDRW")_" : "_$J(CHKS+$G(CHKMS),7,2) D S1
 .I '$$^W4LKH D
 ..S TXT=$$BFSP_$$PCTX("TOTCOUPDRW")_" : "_$J(TLS,7,2) D S1
 .S TXT=$J($G(ISR(1))+$G(HISR(1)),3,0)_" "_$$PCTX("TOTISRDRW")_" : "_$J(ISRS,7,2) D S1
 .S TXT=$J($G(VIZ(1))+$G(HVIZ(1)),3,0)_" "_$$PCTX("TOTVISDRW")_" : "_$J(VIZS,7,2) D S1
 .S TXT=$J($G(DNR(1))+$G(HDNR(1)),3,0)_" "_$$PCTX("TOTDNRDRW")_" : "_$J(DNRS,7,2) D S1
 .S TXT=$J($G(AEX(1))+$G(HAEX(1)),3,0)_" "_$$PCTX("TOTAEXDRW")_" : "_$J(AEXS,7,2) D S1
 .S TXT=$J($G(ALPHA(1))+$G(HALPHA(1)),3,0)_" "_$$PCTX("TOTLEUMIDRW")_" : "_$J(ALPHAS,7,2) D S1
 .S TXT=$J($G(KK(1))+$G(HKK(1)),3,0)_" "_$$PCTX("TOTKKDRW")_" : "_$J(KKS,7,2) D S1
 .S TXT=$J($G(MP(1))+$G(HMP(1)),3,0)_" "_$$PCTX("TOTMPDRW")_" : "_$J(MPS,7,2) D S1
 .S TXT=$J($G(FI(1))+$G(HFI(1)),3,0)_" "_$$PCTX("TOTFIDRW")_" : "_$J(FIS,7,2) D S1
 .S TXT=$J($G(GFC(1)),3,0)_" "_$$PCTX("TOTGFCDRW")_" : "_$J(GFCS,7,2) D S1
 .S TXT="" D S1
 .S TXT=$$BFSP_$$PCTX("TOTCADRW")_" : "_$J(CAS,7,2) D S1
 S TXT="" D S1
 Q
 ;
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
 I $$NOMAM^W4PRM D
 .I $$HB S TXT=$J(SUMMAM,7,2)_" : n""rnl setk oeictn" D S1
 .I '$$HB S TXT=$$PCTX("AFTERTAX")_" : "_$J(SUMMAM,7,2) D S1
 .;;N NOMAM S NOMAM=SHUM-SUMMAM I NOMAM<0 S NOMAM=0 ; --> 27.01.21 CMNT
 .N NOMAM S NOMAM=SUMNOMAM
 .S TXT=$J(NOMAM,7,2)_" : n""rn xeht oeict" D S1
 .S MAM=SUMMAM*AHMAM/(100+AHMAM)
 ;
 I $$HB S TXT=$J(MAM,7,2)_" : n""rn" D S1
 I '$$HB S TXT=$$PCTX("MAM")_" : "_$J(MAM,7,2) D S1
 ;
 I '$$NOMAM^W4PRM D
 .I $$HB S TXT=$J(SHUM-MAM,7,2)_" : n""rn iptl" D S1 Q
 .S TXT=$$PCTX("BEFORETAX")_" : "_$J(SHUM-MAM,7,2) D S1
 ;
 S TXT="" D S1
 Q
 ;
 ;
KHMK ; 
 I '$D(P1TOT) D
 .I $$HB S TXT=$J($$^W4QHMK(P1DZ,P1DZ),7)_" : w""nyg k""dq " D S1 Q
 .S TXT=$$PCTX("TOTALHMK")_" : "_$J($$^W4QHMK(P1DZ,P1DZ),7) D S1 Q
 ;
 I $D(P1TOT),P1TOT'["-" D
 .N DT S DT=$$^%L1DC(P1TOT,3)
 .I $$HB S TXT=$J($$^W4QHMK(DT,DT),7)_" : w""nyg k""dq " D S1 Q
 .I '$$HB S TXT=$$PCTX("TOTALHMK")_" : "_$J($$^W4QHMK(DT,DT),7) D S1 Q
 ;
 I $D(P1TOT),P1TOT["-" D
 .N DT1,DT2 S DT1=$$SPA^%L1FRM($P(P1TOT,"-",1))
 .S DT2=$$SPA^%L1FRM($P(P1TOT,"-",2))
 .S DT1=$$^%L1DC(DT1,3)
 .S DT2=$$^%L1DC(DT2,3)
 .I $$HB S TXT=$J($$^W4QHMK(DT1,DT2),7)_" : w""nyg k""dq " D S1
 .I '$$HB S TXT=$$PCTX("TOTALHMK")_" : "_$J($$^W4QHMK(DT1,DT2),7) D S1 Q
 Q
 ;
HB(STAM) ; 
 I $$^%W1LNG="H" Q 1 
 Q 0 
 ;
PCTX(KEY,L,PRM) ; 
 Q $$^W4PCTX(KEY,$G(L),$G(PRM))
 ;
BFSP(STAM) ;
 Q $J("",4)
 ;
WD(STAM) ; 
 Q 38 
 ;
PTKUP(NZ,DZ) ; 
 I $G(@$$^W4PRM@("PTKUPKV")) Q ^("PTKUPKV")
 Q $$HFKDSUM^W4CASH(NZ,"",DZ) 
 ;
KZR() ; 
 I $G(@$$^W4PRM@("KZR"))=1&($G(DOCH)="Z") Q 1
 Q $G(@$$^W4PRM@("KZR"))>1 Q 1
 Q 0
 ;
GFCA ; 
 D KAV1
 S TXT="" D S1
 S TXT="" D S1
 S TXT=$$TV^%W1DICT($$^%W1LNG,"GIFTCARDREP") D S1
 S TXT="" D S1
 D KAV
  N N1 S N1=50 F  S N1=$O(GFC("GFCA",N1)) Q:N1=""  D 
  . S TXT=$$HBR^%L1FRM($G(@$$^W4GL("W4SLK")@(N1)),20)
  . S TXT=$J($G(GFC("GFCA#",N1)),3)_" "_TXT
  . S TXT=$J($G(GFC("GFCA",N1)),7,2)_" "_TXT
  . D S1
  S TXT="" D S1
  D KAV 
  S TXT="" D S1
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
