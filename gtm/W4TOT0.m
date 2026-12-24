W4TOT ; [ 15.01.13 02:58 ] [ 18.09.12 21:36 ] [ 11.09.12 11:15 ]
100 K M S M("MZM")="F",M("CHK")="G"
 S M("VIZ")="V2",M("ISR")="V1",M("DNR")="V3",M("AEX")="V4"
 S M("JCB")="V5",M("ALPHA")="V6"
 S M("CHKO")="GO",M("CHKB")="GB"
 S M("ASR")="H",M("HTK")="D",M("TL")="Z",M("HTL")="ZD"
 S M("HMZM")="FD",M("HCHK")="GD",M("HVIZ")="V2D",M("HISR")="V1D"
 S M("HDNR")="V3D"
 S M("HAEX")="V4D"
 S M("HJCB")="V5D"
 S M("HALPHA")="V6D"
 S M("HCHKM")="GDM",M("HCHKO")="GDO",M("HCHKB")="GDB"
 S M("HNHS")="MIN",M("DMSHS")="DMSH"
 S M("HNHT")="MINT"
 S M("HNHL")="HNHL"
 S M("HNHCIB")="CIBHN"
 S M("HNHS2")="MIN2"
 S M("MIN3")="MIN3"
 S M("BIT")="BIT"
 S M("TIP")="T"
 S M("TMZ")="TMZ"
 S M("MP")="MP"
 S M("TCA")="TCA"
 S M("TCHK")="TCHK"
 S M("TASR")="TASR"
 S M("SSOAD")="SD"
 S M("HB")="HB"
 S M("HBMAM")="HBMAM"
 S M("HBZ")="HBZ"
 S M("TM")="TM"
 S M("HBZMAM")="HBZMAM"
 S M("MZQ")="F#"
 S M("CHQ")="GO#"
 S M("BNQ")="GM#"
 S M("ISQ")="V1#"
 S M("VZQ")="V2#"
 S M("DNQ")="V3#"
 S M("AEQ")="V4#"
 S M("JCQ")="V5#"
 S M("ALQ")="V6#"
 S M("TIQ")="T#"
 S M("HBQ")="HB#"
 S M("HBZQ")="HBZ#"
 S M("TMQ")="TM#"
 ;
 N N S N="" F  S N=$O(M(N)) Q:N=""  K @N S @N=0
 Q
 ;
 ;----------------------------------------------------------------
101 S GLBL=$S(MRK:$$^W4GL("TOT")_"(DAT,MRK)",1:$$^W4GL("TOT")_"(DAT)")
1011 N EMT,J
 ; ------------- TOT ------------------
 F J=1:1 S EMT=$P("MZM,CHK,CHKB,CHKO,VIZ,ISR,DNR,AEX,JCB,ALPHA,MP,ASR,TL,DMSHS,HNHS,HNHS2,HNHT,HNHL,HNHCIB,MIN3,BIT,TIP,TMZ,TCA,TCHK,TASR,SSOAD,HB,HBMAM,HBZ,HBZMAM,TM",",",J) Q:EMT=""  D
 .S @EMT=$J($G(@EMT)+$G(@GLBL@(M(EMT),1)),2,2)
 .Q:EMT="SSOAD"
 .S @EMT@("S")=$J($G(@EMT@("S"))+$G(@GLBL@(M(EMT)_"S",1)),2,2)
 .S @EMT@("W")=$J($G(@EMT@("W"))+$G(@GLBL@(M(EMT)_"W",1)),2,2)
 .S @EMT@("L")=$J($G(@EMT@("L"))+$G(@GLBL@(M(EMT)_"L",1)),2,2)
 ;
 ;--------------- QN -------------------
 F J=1:1 S EMT=$P("CHK,CHKB,CHKO,VIZ,ISR,DNR,AEX,JCB,ALPHA,ASR,TL",",",J) Q:EMT=""  D
 .S @EMT@(1)=$J($G(@EMT@(1))+$G(@GLBL@(M(EMT)_"#",1)),2,2)
 .S @EMT@("S1")=$J($G(@EMT@("S1"))+$G(@GLBL@(M(EMT)_"S1",1)),2,2)
 .S @EMT@("W1")=$J($G(@EMT@("W1"))+$G(@GLBL@(M(EMT)_"W1",1)),2,2)
 .S @EMT@("L1")=$J($G(@EMT@("L1"))+$G(@GLBL@(M(EMT)_"L1",1)),2,2)
 ;
 F EMT="MZQ","CHQ","BNQ","ISQ","VZQ","DNQ","AEQ","JCQ","ALQ","TIQ","HBQ","HBZQ","TMQ" D
 .S @EMT=$G(@EMT)+$G(@GLBL@(M(EMT),1))
 ;
 ;---------------- HITKABEL --------------
 F J=1:1 S EMT=$P("HMZM,HCHK,HVIZ,HISR,HDNR,HAEX,HJCB,HALPHA,HCHKB,HCHKO,HTL",",",J) Q:EMT=""  D
 .S @EMT=$J($G(@EMT)+$G(@GLBL@(M(EMT),1)),2,2)
 ;
 F J=1:1 S EMT=$P("HCHK,HVIZ,HISR,HDNR,HAEX,HJCB,HALPHA,HCHKB,HCHKO,HTL,HCHKB",",",J) Q:EMT=""  D
 .S @EMT@(1)=$J($G(@EMT@(1))+$G(@GLBL@(M(EMT)_"#",1)),2,2) ; ---- QN
 ;----------------------------------------
 N SHUMDAY S SHUMDAY=0
 ;
 F J=1:1 S EMT=$P("MZM,CHK,VIZ,ISR,DNR,AEX,ALPHA,MP",",",J) Q:EMT=""  D
 .S SHUMDAY=SHUMDAY+$G(@GLBL@(M(EMT),1))
 ;
 S SHUMDAY=SHUMDAY-$S('$$^W4TIPMIN:0,1:$G(@GLBL@("T",1)))
 S MAMD=$$MAMD^W4L($$^%L1DC(DAT,4))
 S MAMS=$G(MAMS)+(SHUMDAY*MAMD/(100+MAMD))
 ;;W MAMS,! H 1
 ;
 I $G(W4LKH) S MAMS=MAMS+HBMAM-HBZMAM
 ;
 ;S CHKO=$G(CHKO)+$G(CHKM) S CHKM=0
 ;S HCHKO=$G(HCHKO)+$G(HCHKM) S HCHKM=0
 Q
 ;
102 ;--------------------------  SAH  ------------------------------------
 S SCA=$J(VIZ+ISR+DNR+AEX+JCB+ALPHA,2,2)
 S SCA(1)=$J($G(VIZ(1))+$G(ISR(1))+$G(DNR(1))+$G(AEX(1))+$G(JCB(1))+$G(ALPHA(1)),2,2) ; -- QN
 ;
 S SHUM=$J(MZM+$G(CHKB)+CHKO+$G(MP)+SCA-$S('$$^W4TIPMIN:0,1:TIP),2,2)
 ;
 S HSCA=$J(HVIZ+HISR+HDNR+HAEX+HJCB+HALPHA,2,2)
 S HSCA(1)=$J(HVIZ(1)+HISR(1)+HDNR(1)+HAEX(1)+HJCB(1)+HALPHA(1),2,2)
 S HSHUM=$J(HMZM+HCHKB+HCHKO+HSCA,2,2)
 ;
 S VIZS=$J(VIZ+HVIZ,2,2)
 S ISRS=$J(ISR+HISR,2,2)
 S MZMS=$J(MZM+HMZM,2,2)
 S TLS=$J(TL+HTL,2,2)
 S TIPS=$J(TIP,2,2)
 S CAS=$J(SCA+HSCA,2,2)
 S DNRS=$J(DNR+HDNR,2,2)
 S AEXS=$J(AEX+HAEX,2,2)
 S JCBS=$J(JCB+HJCB,2,2)
 S ALPHAS=$J(ALPHA+HALPHA,2,2)
 S MPS=$J($G(MP),2,2)
 S CHKS=$J(CHKO+HCHKO,2,2)
 S CHKBS=$J($G(CHKB)+HCHKB,2,2)
 S SHUMS=$J(SHUM+HSHUM,2,2)
 S ASRS=ASR+$G(TM)
 I $$^W4LKH S ASRS=ASRS+$G(HB)-$G(HBZ)
 S ASRS=$J(ASRS,2,2)
 I '$D(P1PCTOT) S HNHS=$J(HNHS-$G(HNHT)-$G(HNHCIB)-$G(HNHL),2,2) ; -- -HNHS2
 S SMHIRA=$J(SHUM+ASRS,2,2)
 S SUMP=$J(SMHIRA+$G(HNHS)+$G(HNHCIB)+$G(HNHT)+$G(HNHL)+$G(MIN3)-$G(DMSHS)-$S($$TIPPD:$G(TIP),1:0),2,2)
 S SUMB=$J(SUMP+$G(BIT),2,2)
 ;;I $$TIPNO S (TIP,TIPS,TIP1,TIPPS1,TIQ)=""
 I $G(@$$^W4PRM@("BRTDM")) S SUMB=SUMB+$G(DMSHS)+$G(TIP)
 ;;I $$TIPPD D
 .S TIPPS1=$$TIPPS("") S:TIP TIP1=TIP S (TIP,TIPS)="",TIPPS="",TIQ=""
 ;
 S MSDMSL=""
 I $G(@$$^W4PRM@("MSD"))!$G(@$$^W4PRM@("MTAW")),MISHL D  S MSDMSL=$$SPR^%L1FRM(MSDMSL)
 .I SUMDLP S MSDMSL=MSDMSL_$J(SUMDLP,8,2)_" : wtlc ehp oeict "
 .S MSDMSL=MSDMSL_$J(SUMMSL,8,2)_" : migelyn ehp oeict "
 .S MSDMSL=MSDMSL_$J(SUMMSD,8,2)_" : dcrqn ehp oeict "
 S MSDAMSL="" I $G(@$$^W4PRM@("MSD"))!$G(@$$^W4PRM@("MTAW")),MISHL D  S MSDAMSL=$$SPR^%L1FRM(MSDAMSL)
 .I SUMADLP S MSDAMSL=MSDAMSL_$J(SUMADLP,8,2)_" :    wtlc ly dtwd "
 .S MSDAMSL=MSDAMSL_$J(SUMAMSL,8,2)_" :   migelyn ly dtwd "
 .S MSDAMSL=MSDAMSL_$J(SUMAMSD,8,2)_" :   dcrqn ly dtwd "
 ;
 S SMSL="" I MISHL S SMSL=SMSH_"  migelyn 'qn"
 ;
 I $G(@$$^W4PL@("MATB")) D
 .N N,I,SHAAR
 .S N="",I=0
 .S SMTB=MZMS
 .F  S N=$O(SUMMTB(N)) Q:N=""  D
 ..S I=I+1 S @("MTB0"_I)=$P($G(@$$^W4GL("P1SUGM")@(N)),"\",2)
 ..S SHAAR=1 I $G(SUMMTB(N)) S SHAAR=$P(SUMMTB(N),"!",2)/SUMMTB(N)
 ..S @("MTB"_I)=$J(SUMMTB(N)*SHAAR,8,2)_"="_$J(SHAAR,8,4)_"*"_$J(SUMMTB(N),6,1)
 .S I=I+1,@("MTB0"_I)="g""y",@("MTB"_I)=$J(MZMS-$G(SUMMTB),8,2)_$J("",16)
 Q
 ;
TIPPS(DUMP) I $$TIPNO Q ""
 N MIN S MIN=$S($$TIPMIN:"(-) ",1:"")
 I $L($G(@$$^W4PRM@("TIPPS"))) Q MIN_$G(@$$^W4PRM@("TIPPS"))
 Q MIN_"mitih"
 ;
TIPPD(STAM) ;
 N DD S DD=$$DD($G(DAT))
 Q $$^W4TIPPD(DD)
 ;
TIPNT(STAM) ;
 N DD S DD=$$DD($G(DAT))
 Q $$TIPNT^W4TIPPD(DD)
 ;
TIPNO(STAM) ;
 N DD S DD=$$DD($G(DAT))
 Q $$TIPNO^W4TIPPD(DD)
 ;
TIPMIN(STAM) ;
 N DD S DD=$$DD($G(DAT))
 Q $$TIPMIN^W4TIPPD(DD)
 ;
DD(DAT) ;
 I $G(DAT)="" Q ""
 Q $$^%L1DC(DAT,4)
