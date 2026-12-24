W4HMH2HZ(ORD,WHO,CRED) ; [ 03.09.26 10:29 ] [ 22.07.26 14:06 ] [ 15.07.26 11:30 ] 
 N (JB,%ARG,%REM,ORD,WHO,CRED)
 S WHO=$G(WHO)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 I '$$^W4HZMH(ORD) Q "NOTBID"
TV ;
 N CDHZMH S CDHZMH=$$HZMH^W3PRM I 'CDHZMH Q "NOTCDBID"
 ;
 S DAT=$$TRH^W4HZMST(ORD)
 I $$^%L1DC(DAT,3)<$$^W4DZ Q "PASTDATE"
 ;
 S GLTMP=$$^W4MAIN("TMP") K @GLTMP S INDHZ=0
 ;
 N I,PAR,OK,DLM S OK=0
 N GL S GL=$$^W4ORD_"(ORD)",DLM="\"
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  I $E(N)?1N D
 .N A S A=$G(^(N))
 .S CD=$P(A,"\") Q:'CD
 .;;I CD=CDHZMH D DEL^%L1GSEQ(GL,N) Q
 .I CD=CDHZMH D
 ..S @GL@(N)="0\\zxye`n dpnfd"
 ;
 S OKPZL=$$IFPIZUL(ORD)
 ;
 I $$HZM^W4MSD(ORD) S OKPZL=0
 ;
 S N="",K=0 F  S N=$O(@GL@(N)) Q:N=""  I $E(N)?1N D
 .S A=$G(^(N))
 .S A0=$$SETNOMOD(A)
 .I '$$STAGE^W4HZMST(ORD) S A=$$DELNOMOD(A)
 .I $$STAGE^W4HZMST(ORD) S A=$$SETNOMOD(A)
 .S @GL@(N)=$S(OKPZL:A0,1:A)
 .
 .S N1="" F  S N1=$O(@GL@(N,N1)) Q:N1=""  D
 ..S A1=$G(^(N1))
 ..S A10=$$SETNOMOD(A1)
 ..I '$$STAGE^W4HZMST(ORD) S A1=$$DELNOMOD(A1)
 ..I $$STAGE^W4HZMST(ORD) S A1=$$SETNOMOD(A1)
 ..S @GL@(N,N1)=$S(OKPZL:A10,1:A1)
 ..
 ..S N2="" F  S N2=$O(@GL@(N,N1,N2)) Q:N2=""  D
 ...S A2=$G(^(N2)),A20=$$SETNOMOD(A2)
 ...I '$$STAGE^W4HZMST(ORD) S A2=$$DELNOMOD(A2)
 ...I $$STAGE^W4HZMST(ORD) S A2=$$SETNOMOD(A2)
 ...S @GL@(N,N1,N2)=$S(OKPZL:A20,1:A2)
 ;
 I 'OKPZL,'$$VVMSK^W4PRM D
 .I '$$^W4USHZPC(ORD) Q
 .I $$DLYPRN^W4PRM,$$HZM^W4MSL(ORD) D ^W4HZM(HZM,JB) Q
 .J TV^W4HZM(ORD,JB_".1")
 ;
 I OKPZL S @$$^W4GL("W4PIZUL")@(ORD)=""
 ;
 J SNDISHUR(JB,ORD,1,WHO)
 ;
 I $G(CRED) D
 .D PUT^W4HZMST(ORD,"CODTS",4)
 ;
 Q 1
 ;
 ;
DELNOMOD(A) ;
 N SMB S SMB=$P(A,"\",10)
 I SMB["!" Q A
 S SMB=$TR(SMB,"@+","")
 S $P(A,"\",10)=SMB
 Q A
 ;
 ;
SNDISHUR(JB,ORD,ISHUR,WHO)
 N (JB,%ARG,ORD,ISHUR,WHO)
 I $G(ISHUR) D
 .S @$$^W4ORD@(ORD,"ISHUR")=$ZD($H,"DD.MM.YY  24:60")_"\"_$$INVH^%L1FRM($G(WHO))_"\"_$$^W4MYDVN_"\"_$G(ISHUR)
 .S @$$^W4GL("W4ISH")@($$^W4DZ,ORD)=$ZD($H,"DD.MM.YY  24:60")_"\"_$$INVH^%L1FRM($G(WHO))_"\"_$$^W4MYDVN_"\"_$G(ISHUR)
 ;
 I $$PWRLNK^W4PRM J SBMBID^W4PWRLNK(JB,ORD)
 ;
 S EMAIL="" F  S EMAIL=$O(@$$^W4ORD@(ORD,"SENT2MAIL",EMAIL)) Q:EMAIL=""  D SNDISHUR1
 ;
 I $D(@$$^W4ORD@(ORD,"SENT2MAIL"))<10,$G(@$$^W4PRM@("BIDISHWH")) D
 .N PELE S PELE=$$SPA^%L1FRM($$PELE^W4HZMST(ORD)) Q:$L($TR(PELE,"-",""))<10
 .S EMAIL=$$EMAIL^W4HZMST(ORD)
 .N NMB S NMB=$$NMB^W4HZMST(ORD)
 .I EMAIL="",NMB S EMAIL=$$EMAIL^W4L(NMB)
 .D SNDISHUR1
 ;
 Q
 ;
 ;
SNDISHUR1 ;
 I ISHUR S PRM=ORD_";"_$S($$SF^W4PRM:"Order ",1:"Bid ")_ORD_" is approved;"_EMAIL_";HZMH^"_ISHUR
 I ISHUR=0 S PRM=ORD_";Order "_ORD_" is canceled;"_EMAIL_";HZMH^"_ISHUR
 S $P(PRM,";",7)=$G(@$$^W4PRM@("HOWSEND"),3)
 S RES=$$EMAILCONT^W4PCHBP(PRM)
 S @$$^W4GL("W4EMPROT")@($$^W4DZ,ORD,EMAIL)=$H_";"_RES_";"_PRM
 Q
 ;
 ;
SETNOMOD(A) ; 
 I $P(A,"\",10)'["@@" S $P(A,"\",10)="@@"
 Q A 
 ;
UCI(JB) ;
 N MSD
 S MSD=$$GETP^%W1PRM("MSD")
 I $G(MSD) S UCI=$$TV^%W1UCI(MSD) Q UCI
 Q $$^%W1UCI(JB)
 ;
DELIM(A) ;
 N CD S CD=$P(A,"\") I CD="" Q 0
 I '$$DELIM^W4P(CD) Q 0
 N HRP S HRP=$P(A,"\",8)
 I HRP'?.E1N1":"1N.E Q 0
 Q 1
 ;
IFPIZUL(ORD) ;
 I $$TSHL^W4HZMST(ORD)'>0 Q 0
 N OKPZL S OKPZL=0
 S N="" F  S N=$O(@$$^W4ORD@(ORD,N)) Q:N=""  I N D  Q:OKPZL
 .N A S A=$G(^(N))
 .I $$DELIM(A) S OKPZL=1
 Q OKPZL
 ;
DO(ORD,WHO,CRED)
 I $$STAGE^W4PRM,$$STAGE^W4HZMST(ORD)=1 D PUT^%W1PRM("HZM",ORD) Q $$SBMSTG^W4MENUBT
 Q $$W4HMH2HZ(ORD,$G(WHO),$G(CRED))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
