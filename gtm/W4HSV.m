W4HSV ; ----> HASAVSHEVET   [ 16.09.25 10:55 ] [ 09.10.24 13:18 ] [ 15.03.22 09:56 ] 
 N (JB,%ARG,REG)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(REG)="" S REG=2
 
 I $G(%ARG("SHOW"))=0 D SHOWHSV Q  ; -- SHOW PREVIOUS
 ;
 I $G(%ARG("SBM")) S (DT1,DT2)="" G HZGM
 ;
 D ^W4HSVDT ; --> DT1,DT2, ^HSV
 S DT=DT2,DAT1=$$^%L1DC(DT,1),DAT=$$^%L1DC(DAT1,2)
 D ^W4HSVIN ;---> HSB(),TN(),FILE,PATH,GLBL,MRK,REG
 ;
HZGM ;---------------------- HAZAGAT MANA ------------------
 ;
 D ^W4HSVHZG(DT1,DT2)
 ;
END ;
 ;---------------------------------- END OF BODY ----
 Q
 ;
 ;
HV(DT,NP) ;
 N DAT,DAT1,ID
 S DAT1=$$^%L1DC(DT,1)
 S DAT=$$^%L1DC(DAT1,2)
 ;
 S ID=DT
 I $$HSVZ^W4PRM S ID=+$G(@GLBL@("NP"))
 ;
 S ASM=""
 I $G(@$$^W4PRM@("HSVCA")) S ASM=$$ASM(DT)
 ;
 S GMAM=$$MAMD^W4L(DT)
 N TOT S TOT=$G(@GLBL@("F","CMAM"))+$G(@GLBL@("G","CMAM"))+$$SVCMAM
 N TOTMAMPD S TOTMAMPD=$G(@GLBL@("CMAM",1))
 N KFMAM S KFMAM=1 ;; I TOTMAMPD S KFMAM=TOT/TOTMAMPD ; *** 04/07/21
 I KFMAM<1.02!(KFMAM>0.98) S KFMAM=1
 ;;S ^AA("W4HSV","KFMAM")=KFMAM
 N KPH S KPH=$G(@$$^W4PL@("HSV","KPH"))
 ;
 N SG
 S SG="znyex"
 I $G(@$$^W4PL@("HSV","NOHMK")) G HB ; --- NO HMK PARAMETER
 ;
 N SSUM,SSUMMTB S SSUM=0
 K SUM D SUM("F")
 ;
 I '$G(@$$^W4PL@("MATB")) D
 .D HMK("F","onefn")
 ;
 I $G(@$$^W4PL@("MATB")) D
 .S SUMMTB=0
 .N N S N="" F  S N=$O(@$$^W4GL("P1SUGM")@(N)) Q:N=""  Q:N'?1N.N  D
 ..D SUMMTB(N,$P($G(@$$^W4GL("P1SUGM")@(N)),"\",2))
 .K SUM D SUM("F") D HMK("F","wng g""y")
 ;
 I $L($G(HSB("T"))),$$^W4TIPPD(DT) D  ; --- TIPIM IN PIDYON
 .S SUM=SUMT,KM=KMT,SUM1=$J($G(SUM)*100/(100+GMAM),2,2),SUM2=SUM-SUM1
 .I 'KPH D
 ..D ZAP(TN("HFTP"),SUM,HSB("T"),0,0,SUM1,HSB("MH"),SUM2,HSB("MAMMH"),ID,KM,DAT1,DAT1,KM_" "_SG_" mitih")
 .I KPH D
 ..D ZAP(TN("HFTP"),SUM,HSB("T"),0,0,0,0,0,0,ID,KM,DAT1,DAT1,KM_" "_SG_" dtew-mitih") S SSUM=SSUM+SUM
 ;
 K SUM
 D SUM("GO") ; -- ?
 D HMK("GO","wiy")
 ;
 K SUM D SUM("GB")
 D HMK("GB","wpa dxard")
 ;
 K SUM F II="I","V1" D SUM(II)
 D HMK("IK","hxk`xyi","dtew-k`xyi")
 ;
 K SUM F II="J","V2" D SUM(II)
 D HMK("JK","l`k","dtew-l`k")
 ;
 K SUM F II="K","V3" D SUM(II)
 D HMK("KK","qxpiic","dtew-piic")
 ;
 K SUM F II="L","V4" D SUM(II)
 D HMK("LK","AMEX","dtew-AMEX")
 ;
 ;K SUM F II="M","V5" D SUM(II)
 ;D HMK("MK","JCB","dtew-JCB")
 ;
 K SUM F II="N","V6" D SUM(II)
 D HMK("NK","ine`l","dtew-ine`l")
 ;
 K SUM F II="O","V7" D SUM(II)
 D HMK("OK","KK","dtew-mewcx`w")
 ;
 K SUM F II="Q","V9" D SUM(II)
 D HMK("QK","FI","dtew-ihipit")
 ;
 K SUM D SUM("Z") I $L(HSB("ZK")) D
 .D HMK("ZK","iekif")
 ;
 I KPH D
 .N SUM1,SUM2
 .S SUM1=$J($G(SSUM)*100/(100+GMAM),2,2),SUM2=SSUM-SUM1
 .D ZAP(TN("HMK"),0,0,0,0,SUM1,HSB("KUPA"),SUM2,HSB("MAMMH"),ID,KM,DAT1,DAT1,KM_" "_SG_" tew zeqpkd")
 ;
HB ;------------------------ HESHBONIOT MAS & KABALOT -----------
 ;^HSV(DAT,KUP,LKH,SUGDOC-CABN-SUGPL)=SUMPL
 ;          N   N1 SUGTD   TD    VT    VL
 ;---------------------------------------------------------------
 ;
 D HBCB^W4HSVCB ;--- HESHBONIOT MAS & KABALOT
 ;
 ;
 ;--------------------  HESHBONIOT MI SAPAKIM  ------------------
 ;
 I $$^W4IFMLY,'$D(REG) D HSBMLY(DT,MRK)
 ;
 ;---------------------  HAFKADOT  --------------------
 Q:$G(@$$^W4PL@("HSV","NOHFK"))
 ;
 D ^W4HSVFK
 Q
 ;
 ;
HSBMLY(DT,MRK) ;
 N DAT,DAT1
 S DAT1=$$^%L1DC(DT,1)
 S DAT=$$^%L1DC(DAT1,2)
 D ^W4HSVML(MRK) ;
 Q
 ;
 ;
SUM(II) ;
 S KM=0,KMT=0
 N N S:'$D(SUM) SUM=0
 S N="" F  S N=$O(@GLBL@(II,N)) Q:N=""  I N S SUM=SUM+$G(^(N))
 S N="" F  S N=$O(@GLBL@(II_"#",N)) Q:N=""  I N S KM=KM+$G(^(N))
SUMT ;;---- IM TIP HUZAG BDOCH HU YORED MI MEZUMAN
 N TIPMIN
 S SUMT=0
 S TIPMIN=0
 I $$TIPMIN^W4TIPPD(DT)!('$$TIPMIN^W4TIPPD(DT)&$L($G(HSB("T")))),'$$TIPNO^W4TIPPD(DT) S TIPMIN=1
 ;
 I II="F",TIPMIN D  ; -- SUB TIPS FROM CASH
 .N N S N="" F  S N=$O(@GLBL@("T",N)) Q:N=""  I N S SUMT=SUMT+$G(^(N))
 .N N S N="" F  S N=$O(@GLBL@("T#",N)) Q:N=""  I N S KMT=KMT+$G(^(N))
 .S SUM=SUM-SUMT
 .S KM=KM ;;-KMT
 ;
 I $$NOMAM^W4PRM D  Q
 .S SUM1=$J($G(@GLBL@(II,"CMAM"))*KFMAM*100/(100+GMAM),2,2)
 .S SUM2=$J($G(@GLBL@(II,"CMAM"))*KFMAM*GMAM/(100+GMAM),2,2)
 ;
 S SUM1=$J($G(SUM)*100/(100+GMAM),2,2),SUM2=SUM-SUM1
 Q
 ;
 ;
HMK(VT,NVT1,NVT2) ;
 I '$G(SUM),'$G(SUM1),$G(SUM2) Q
 I $G(VT)="" Q
 I '$D(HSB(VT)) Q
 ;
 I $G(NVT2)="" S NVT2="dtew "_NVT1
 ;
 I '$$NOMAM^W4PRM D  Q
 .I '$G(@$$^W4PL@("HSV","KPH")) D
 ..D ZAP(TN("HMK"),SUM,HSB(VT),0,0,SUM1,HSB("MH"),SUM2,HSB("MAMMH"),ID,KM,DAT1,DAT1,KM_" "_SG_" "_NVT1)
 .;
 .I $G(@$$^W4PL@("HSV","KPH")) D
 ..D ZAP(TN("HMK"),SUM,HSB(VT),0,0,0,0,0,0,ID,KM,DAT1,DAT1,KM_" "_SG_" "_NVT2) S SSUM=SSUM+SUM
 ;
 I $$NOMAM^W4PRM D  Q
 .I '$G(@$$^W4PL@("HSV","KPH")) D
 ..D ZAP(TN("HMK"),SUM1+SUM2,HSB(VT),0,0,SUM1,HSB("MH"),SUM2,HSB("MAMMH"),ID,KM,DAT1,DAT1,"nrnl tk "_KM_" "_SG_" "_NVT1)
 ..;;D ZAP(TN("HMK"),SUM-SUM1-SUM2,HSB(VT),0,0,SUM-SUM1-SUM2,HSB("NOMAM"),0,HSB("MAMMH"),ID,KM,DAT1,DAT1,"nrn xeht "_KM_" "_SG_" "_NVT1)
 ..D ZAP("",SUM-SUM1-SUM2,HSB(VT),0,0,SUM-SUM1-SUM2,HSB("NOMAM"),0,"",ID,KM,DAT1,DAT1,"nrn ht "_KM_" "_SG_" "_NVT1)
 .;
 .I $G(@$$^W4PL@("HSV","KPH")) D
 ..D ZAP(TN("HMK"),SUM,HSB(VT),0,0,0,0,0,0,ID,KM,DAT1,DAT1,KM_" "_SG_" "_NVT2) S SSUM=SSUM+SUM
 Q
 ;
 ;
SUMMTB(MB,NM) ;
 N KPH S KPH=$G(@$$^W4PL@("HSV","KPH"))
 S SUM=$P($G(@GLBL@("MTB",MB)),"!",2)
 S SUM1=$J($G(SUM)*100/(100+GMAM),2,2),SUM2=SUM-SUM1
 S SUMMTB=$G(SUMMTB)+$P($G(@GLBL@("MTB",MB)),"!",2)
 ;
 I '$D(HFK) D
 .I 'KPH,SUM D
 ..D ZAP(TN("HMK"),SUM,HSB("F",MB),0,0,SUM1,HSB("MH"),SUM2,HSB("MAMMH"),ID,KM,DAT1,DAT1,"dlaw/qn 'yg "_NM)
 .I KPH,SUM D
 ..D ZAP(TN("HMK"),SUM,HSB("F","MB"),0,0,0,0,0,0,ID,KM,DAT1,DAT1,"dtew <- wng "_NM)
 ;
 I $D(HFK) D
 .I KPH D ZAP(TN("HFMZ"),SUM,HSB("BANK"),0,0,SUM,HSB("KUPA"),0,0,ID,KM,DAT1,DAT1,"dcwtd "_NM)
 .I 'KPH,$G(HSB("F",MB))'="" D ZAP(TN("HFMZ"),SUM,HSB("BANK"),0,0,SUM,HSB("F",MB),0,0,ID,KM,DAT1,DAT1,"dcwtd "_NM)
 Q
 ;
 ;
ZAP(TN,SH1,H1,SH2,H2,SZ1,Z1,SZ2,Z2,TD2,TD1,DAT1,DAT2,TXT) ; -- TD1,TD2 --> TD2,TD1 *** LEV 05/12/15
 I $G(ASM) S TD1=ASM
 D ^W4HSVZP(TN,SH1,H1,SH2,H2,SZ1,Z1,SZ2,Z2,TD1,TD2,DAT1,DAT2,TXT) ;
 Q
 ;
SHOWHSV ;
 N (JB,%ARG,%REM,REG)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 D ^W4BUTTON("new",$$^%W1DICT("CREATENEWFILE2HASHAVSHEVET"),"CreateNewFile('"_$G(REG)_"')")
 W $$NBSP^%L1FRM(5)
 S W4BCK("SZ")=12 D ^W4BCK
 W "<br><br>",!
 ;
 D ^W4HSVHST
 ;
 W "</div>",!
 Q
 ;
 ;
CALC(JB,MEDAT,ADDAT,REG,MEMRK,ADMRK)
 N (JB,%ARG,%REM,MEDAT,ADDAT,REG,MEMRK,ADMRK)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(REG)="" S REG=2
 K @$$^W4MAIN("HHH") S @$$^W4MAIN("HHH")=1,HSV=""
 D PUT^%W3DEB("W4HSV-CALC","JB=JB&MEDAT=MEDAT&ADDAT=ADDAT&REG=REG&MEMRK=MEMRK&ADMRK=ADMRK")
 S %ARG("MEDAT")=$G(MEDAT)
 S %ARG("ADDAT")=$G(ADDAT)
 S %ARG("REG")=REG
 ;;I '$$^W4IFMLY!$G(@$$^W4PL@("HSV","NOMLY")),'$G(@$$^W4PL@("HSV","PAR")) S REG=2 G BG1
 ;
BG1 K @$$^W4MAIN("TMPS111"),@$$^W4MAIN("S222")
 I '$G(ADMRK) S ADMRK=9999
 ;
 D ^W4HSVDT ; --> DT1,DT2, ^HSV
 ;
 S DT=DT2,DAT1=$$^%L1DC(DT,1),DAT=$$^%L1DC(DAT1,2)
 ;
 D ^W4HSVIN ;---> HSB(),TN(),FILE,PATH,GLBL,MRK,REG
 ;
 I REG=1 D  G ENDC
 .N UCIML S UCIML=$G(^[$$^W3MAIN]UCI("MLG")) Q:UCIML=""
 .F DT=DT1:1:DT2 F MRK=MEMRK:1:ADMRK D
 ..I $D(^[UCIML]YZRN(MRK)),$P($G(^[UCIML]YZRN(MRK,10)),"*",2)="k" D
 ...D HSBMLY(DT,MRK)
 ;
 I REG=3 D  G ENDC  ;   ---------------- ITEMS SALES
 .F DT=DT1:1:DT2 D ^W4HSVP(DT)
 ;
 I '$$HSVZ^W4PRM F DT=DT1:1:DT2 D HV(DT) ; ---------------- HMK, HB , CB
 I $$HSVZ^W4PRM D
 .N NP
 .F DT=DT1:1:DT2 D
 ..N DAT S DAT=$ZD(DT,"YYMMDD")
 ..S NP="" F  S NP=$O(@GLBL) Q:NP=""  S @GLBL@("NP")=NP D HV(DT,NP)
 ;
ENDC D PUT^%W1PRM("W4HSV",1)
 Q
 ;
 ;
SVCMAM(STAM) ; 
 N SUM S SUM=0
 N J F J=1:1:6 D
 .S SUM=SUM+$G(@GLBL@("V"_J,"CMAM"))
 Q SUM
 ;
 ;
ASM(DT) ; 
 N DT0,DT1 S DT0=(DT+1)_"000000"
 S DT1=$O(@$$^W4GL("DUMP1")@(DT0)) Q:DT1="" ""
 ;
 I $E(DT1,6,10)>(14*3600) D  Q:DT1="" ""
 .S DT0=DT_"000000"
 .S DT1=$O(@$$^W4GL("DUMP1")@(DT0))
 ;
 N NP S NP=$G(@$$^W4GL("DUMP1")@(DT1)) Q:NP="" ""
 N A S A=$P($G(@$$^W4GL("DUMP")@(NP)),"|",5) Q:A="" ""
 Q A
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
