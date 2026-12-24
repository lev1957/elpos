W3HZMST ; [ 25.11.26 10:47 ] [ 21.10.26 13:52 ] [ 19.10.26 10:24 ] 
NMB(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~")
 ;
NAME(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",2)
 ;
STREET(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $$SPA^%L1FRM($P($G(@GL),"~",3))
 ;
DAT(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",5)
 ;
DATCB(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",4)
 ;
SHAA(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",6)
 ;
ADSHAA(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 I $P($G(@GL),"~",63)?.P,$L($G(@GL@("ADSHAA"))) D
 .S $P(@GL,"~",63)=@GL@("ADSHAA")
 Q $P($P($G(@GL),"~",63),"\")
 ;
COMMENT(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",7)
 ;
TZ(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",64)
 ;
CMNTIN(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",65)
 ;
HRA(JB,GL) ;
 N CMNT S CMNT=$$COMMENT(JB,$G(GL))
 N HRAED S HRAED=$$CMHD(JB,$G(GL))
 N HRA S HRA=""
 D
 .I $L(CMNT),$L(HRAED) S HRA=CMNT_" [ "_HRAED_" ]" Q
 .I '$L(HRAED) S HRA=CMNT Q
 .S HRA=HRAED 
 Q HRA
 ;
HNH(JB,GL) I '$G(JB) Q 0
 D GL(JB)
 Q +$P($G(@GL),"~",8)
 ;
HNH2(JB,GL) I '$G(JB) Q 0
 D GL(JB)
 Q +$P($G(@GL),"~",19)
 ;
SHULA(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",17)
 ;
MKBL(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",18)
 ;
HRA2(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",44)
 ;
AHUZ(JB,GL) ;
 D GL(JB)
 Q $P($G(@GL),"~",38)
 ;
COMP(JB,GL) ;
 D GL(JB)
 Q $P($G(@GL),"~",47)
 ;
CIBCOMP(JB,GL) ;
 D GL(JB)
 Q $P($G(@GL),"~",45)
 ;
CIBCARD(JB,GL) ;
 D GL(JB)
 N CIBC S CIBC=$P($G(@GL),"~",46)
 I CIBC="" Q ""
 Q $$DESCR^W3ENCR(JB,CIBC)
 ;
CIBPAY(JB,GL) ;
 D GL(JB)
 N CIBC S CIBC=$P($G(@GL),"~",68)
 Q CIBC
 ;
CIBTOT(JB,GL) 
 N CIB,TOT S TOT=0
 N CIBPAY S CIBPAY=$$CIBPAY(JB,$G(GL))
 N J F J=1:1:$L(CIBPAY,";") D
 .S TOT=TOT+$P($P(CIBPAY,";",J),":")
 Q TOT
 ;
CIBTIP(JB,GL) ;
 D GL(JB)
 N CIBPAY,TOT S TOT=0
 S CIBPAY=$$CIBPAY(JB,GL)
 N J F J=1:1:$L(CIBPAY,";") D
 .S TOT=TOT+$P($P(CIBPAY,";",J),":",2)
 Q TOT
 ;
CPHPAY(JB,GL) ;
 D GL(JB)
 N CPHC S CPHC=$P($G(@GL),"~",73)
 Q CPHC
 ;
TNBCOMP(JB,GL) ;
 D GL(JB)
 Q $P($G(@GL),"~",52)
 ;
TNBCARD(JB,GL) ;
 D GL(JB)
 N TNBC S TNBC=$P($G(@GL),"~",53)
 I TNBC="" Q ""
 Q $$DESCR^W3ENCR(JB,TNBC)
 ;
TNBPAY(JB,GL) ;
 D GL(JB)
 N TNBPAY S TNBPAY=$P($G(@GL),"~",54)
 Q TNBPAY
 ;
TNBTOT(JB,GL) 
 N TNB,TOT S TOT=0
 N TNBPAY S TNBPAY=$$TNBPAY(JB,$G(GL))
 N J F J=1:1:$L(TNBPAY,";") D
 .S TOT=TOT+$P(TNBPAY,";",J)
 Q TOT
 ;
TNBTIP(JB,GL) ;
 D GL(JB)
 N TNBPAY,TOT S TOT=0
 S TNBPAY=$$TNBPAY(JB,GL)
 N J F J=1:1:$L(TNBPAY,";") D
 .S TOT=TOT+$P($P(TNBPAY,";",J),":",2)
 Q TOT
 ;
 ;
CREDCARD(JB,GL) ;
 D GL(JB)
 N CC S CC=$P($G(@GL),"~",48) I CC="" Q ""
 I $L(CC)=1 Q CC
 Q $$DESCR^W3ENCR(JB,CC)
 ;
CREDMMYY(JB,GL) ;
 D GL(JB)
 Q $P($G(@GL),"~",49)
 ;
CREDTZ(JB,GL) ;
 D GL(JB)
 N CTZ S CTZ=$P($G(@GL),"~",50)
 I CTZ="" Q ""
 Q $$DESCR^W3ENCR(JB,CTZ)
 ;
CREDCVV2(JB,GL) ;
 D GL(JB)
 N CCVV2 S CCVV2=$P($G(@GL),"~",61)
 I CCVV2="" Q ""
 Q CCVV2
 ;
CREDSUM(JB,GL) ;
 D GL(JB)
 N CCSUM S CCSUM=$P($G(@GL),"~",62)
 Q CCSUM
 ;
CREDTOT(JB,GL) 
 N CREDSUM,TOT S TOT=0
 S CREDSUM=$$CREDSUM(JB,$G(GL))
 N J F J=1:1:$L(CREDSUM,";") D
 .S TOT=TOT+$P($P(CREDSUM,";",J),":")
 Q TOT
 ;
CREDTIP(JB,GL) ;
 D GL(JB)
 N CREDSUM,TOT S TOT=0
 S CREDSUM=$$CREDSUM(JB,$G(GL))
 N J F J=1:1:$L(CREDSUM,";") D
 .S TOT=TOT+$P($P(CREDSUM,";",J),":",2)
 Q TOT
 ;
CASH(JB,GL) ;
 D GL(JB)
 N CASH S CASH=$P($G(@GL),"~",67)
 Q CASH
 ;
CASHTIP(JB,GL) ;
 D GL(JB)
 N CASH S CASH=$P($G(@GL),"~",67)
 Q $P(CASH,":",2)
 ;
POOLED(JB,GL) ;
 D GL(JB)
 N POOLED S POOLED=$P($G(@GL),"~",70)
 Q POOLED
 ;
MYDISC(JB,GL) ;
 D GL(JB)
 N MYDISC S MYDISC=$P($G(@GL),"~",71)
 Q MYDISC
 ;
PICUL(JB,GL) ;
 D GL(JB)
 Q $D(@GL@("PICUL"))
 ;
MKR(JB,GL) ;
 D GL(JB)
 N MKR S MKR=$P($G(@GL),"~",51)
 S MKR=$$MKR^W3MKR(MKR)
 Q MKR
 ;
MKR1(JB,GL) ;
 D GL(JB)
 N MKR S MKR=$P($G(@GL),"~",76)
 S MKR=$$MKR^W3MKR(MKR)
 Q MKR
 ;
KINDORD(JB,GL) ;
 D GL(JB)
 N KINORD S KINORD=$P($G(@GL),"~",74)
 Q KINORD
 ;
COORD(JB,GL) ;
 D GL(JB)
 N COORD S COORD=$P($G(@GL),"~",75)
 Q COORD
 ;
MSD(HZ) ;
 Q $G(@$$^W3ORD(HZ)@(HZ,"MSD"))
 ;
PSL(JB,GL)
 I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",55)
 ;
WEBORD(JB,GL)
 I '$G(JB) Q ""
 D GL(JB)
 Q $$HZMLAK(JB,GL)?1"W"1N.N
 ;
 ;
DMSH2ZERO(DMSH)
 S DMSH=$G(DMSH)
 I DMSH["^" S DMSH=$P(DMSH,"^",$L(DMSH,"^"))
 Q "0^"_DMSH
 ;
DMSH(JB,GL,SUM) I '$G(JB) Q 0
 N DMSH,TOT S DMSH=""
 N NEW
 I JB["!" S JB=+JB,NEW=1
 D GL(JB)
 N DMSHMSD S DMSHMSD=$$DMSHMSD(JB,GL)
 N HZM S HZM=$$GETP^%W1PRM("HZM") 
 I HZM,$$CLOSE^W4HZMST(HZM) Q DMSHMSD
 I $$CLOSE(JB) Q DMSHMSD
 ;
 I $G(W3FAXHTM)!$D(W3FAXHTM("SNDMAIL")) Q DMSHMSD
 I $$^W4ELPOS,$E($$HZMLAK(JB,GL))="W" Q DMSHMSD
 I GL="W3ORD"!$G(W3ORDLS)!$D(@$$^W3ORD(JB)@(JB)) Q DMSHMSD
 ;
 N DMSAH S DMSAH=$$DMSAH(JB,GL)
 N NMB S NMB=$$NMB(JB,GL)
 I '$D(SUM) S SUM=$$TOTORD(JB,"",$G(GL)) ; -- LIFNEY ANAHA & DMSH
 ;
 I $$TAKEAWAY(JB,GL) D  Q 0
 .D PUT(JB,"DMSH",0)
 .D PUT(JB,"DMSAH",0)
 .I DMSHMSD D PUT(JB,"TSHL",$$TSH(JB,GL)-DMSHMSD,$G(GL))
 ;
 I $$^W4MSD(NMB),DMSAH="" Q DMSHMSD
 I $$^W4MSL(NMB),'$$DLVWEB^W4DLVCSR,DMSHMSD["!" Q DMSHMSD
 ;
 ;;I HZM>0,'SUM,DMSHMSD'["!" Q 0  ; -- 22.10.22 --> COMMENT
 ;
 S TOT=SUM
 N TSH S TSH=$$TSH(JB,GL)
 ;
 S DMSH=DMSHMSD
 ;
 ;;I DMSAH?1N.E D CALCDMSH ; -- 13/06/23
 ;
 I DMSAH D CALCDMSH ; -- 13/06/23
 I $$^W4MSD(NMB) Q DMSH
 ;
 I DMSH["!" Q DMSH
 ;
 N LK S LK=$$NMB(JB,GL)
 I LK,$D(@$$^W4GL("W4DMSPEC")@(LK)) Q $G(^(LK))
 ;
 S DMSH=DMSHMSD
 ;
 I $$^W4MSL(NMB) D
 .N MHCNC S MHCNC=$$MHCNC^W3SP($$CITY(JB))
 .I 'MHCNC,$G(@$$^W4PRM@("TSHLDM")) S MHCNC=$G(@$$^W4PRM@("TSHLDM"))
 .
 .I MHCNC,TOT'<MHCNC,TOT>0,DMSHMSD D  Q
 ..S DMSH=$$DMSH2ZERO(DMSH)
 ..D PUT(JB,"DMSH",DMSH,$G(GL))
 ..D PUT(JB,"TSHL",TSH-DMSHMSD,$G(GL))
 .;
 .I MHCNC,TOT<MHCNC,TOT>0 D  Q
 ..D
 ...I DMSH["^",'DMSAH S DMSH=$P(DMSH,"^",2) Q
 ...I DMSAH?1N.E S DMSH=$J(TOT*DMSAH*.01,2,2)
 ..D PUT(JB,"DMSH",DMSH,$G(GL))
 ..D PUT(JB,"TSHL",TSH-DMSHMSD+DMSH,$G(GL))
 ;
EDMSH Q DMSH
 ;
 ;
DEFMHCNC(CITY) ;
 Q $$MHCNC^W3SP(CITY)
 ;
CALCDMSH ;
 I DMSAH'?1N.E Q
 N DMSHO S DMSHO=DMSHMSD
 S DMSH=$J(TOT*DMSAH*.01,2,2)
 D PUT(JB,"DMSAH",DMSAH)
 D PUT(JB,"DMSH",DMSH)
 D PUT(JB,"TSHL",$J(TSH-DMSHO+DMSH,2,2))
 Q
 ;
DMSHMSD(JB,GL)
 I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",9)
 ;
DMSHCITY(JB,PRM,PR) ;
 N CODE S CODE=$P(PRM,"^")
 N CITY,CITY0,CITY1 S CITY0=$P(PRM,"^",2)
 N STREET,STREET0,STREET1 S STREET0=$P(PRM,"^",3)
 ;
 I $G(PR) D
 .S CITY0=$$CNWEB^%L1FRM(CITY0)
 .S STREET0=$$CNWEB^%L1FRM(STREET0)
 ;
 S CITY0=$TR(CITY0,"-"," ")
 S STREET0=$TR(STREET0,"-"," ")
 ;
 N HOME S HOME=$P(PRM,"^",4)
 N SUM S SUM=$P(PRM,"^",5)
 ;
 D PUT^%W3DEB("W3HZMST-DMSHCITY","CODE=CODE&CITY0=CITY0&STREET0=STREET0&HOME0=HOME&SUM=SUM")
 ;
 S (CITY,CITY1)=CITY0
 S (STREET,STREET1)=STREET0
 ;
 I '$G(PR) D
 .S CITY=$$INVH^%L1FRM(CITY0)
 .S STREET=$$INVH^%L1FRM(STREET0)
 ;
 I $G(PR) D
 .S CITY1=$$INVH^%L1FRM(CITY0)
 .S STREET1=$$INVH^%L1FRM(STREET0)
 ;
 I 'HOME S HOME=1
 S CITY=CITY_":"_STREET_":"_HOME
 D PUT^%W3DEB("W3HZMST-DMSHCITY","CITY=CITY")
 ;
 N DMS S DMS=$$DMS^W3SP(CITY)
 ;
 N MHCNC S MHCNC=$$MHCNC^W3SP(CITY1)
 I MHCNC,SUM'<MHCNC S DMS=0
 I '$G(CODE) Q DMS
 ;
 I $D(@$$^W4GL("P1LKDM")@(CODE)),$$D^W3L(CODE) S DMS=0 G EDMSHCITY
 I $G(@$$^W4GL("P1EZL")@(CODE)) S CODR=^(CODE) I CODR,$D(@$$^W4GL("P1LKDM")@(CODR)),$$D^W3L(CODR) G EDMSHCITY
 ;
EDMSHCITY ;
 Q DMS
 ;
 ;
COMPENSREASON(HZM,GL) ;
 I $G(GL)="" S GL=$$^W3ORD
 I $G(HZM)="" Q ""
 Q $G(@GL@(HZM,"PIZUIM","SIBA"))
 ;
COMPENSUPTO(HZM,GL) ;
 I $G(HZM)="" Q ""
 I $G(GL)="" S GL=$$^W3ORD
 Q $G(@GL@(HZM,"PIZUIM","AD"))
 ;
COMPENSORD(HZM,GL) ;
 I $G(HZM)="" Q ""
 I $G(GL)="" S GL=$$^W3ORD
 Q $G(@GL@(HZM,"PIZUIM","ORD"))
 ;
PIZUIM(HZM,GL) ;
 I $G(HZM)="" Q ""
 I $G(GL)="" S GL=$$^W3ORD
 Q $G(@GL@(HZM,"PIZUIM"))
 ;
COMPENSSOURCE(HZM,GL) ;
 I $G(HZM)="" Q ""
 I $G(GL)="" S GL=$$^W3ORD
 Q $G(@GL@(HZM,"MIMUSHPZM"))
 ;
PUTLKHN(JB,LK,GL)
 S GL=$G(GL)
 N LKO S LKO=$$LKHN(JB,GL)
 D PUT(JB,"LKHN",LK,GL)
 D RESET(JB,GL)
 N AHO S AHO=$$AH^W4L(LKO)
 N AHL S AHL=$$AH^W4L(LK)
 N AHZ S AHZ=$$AHUZ(JB,GL)
 N CHN S CHN=0
 I AHL>AHZ S CHN=1
 I LKO,+AHZ=+AHO S CHN=1
 ;
 I CHN D
 .D PUT^%W1PRM("AHL",AHL)
 .D PUT(JB,"AHUZ",AHL,GL)
 .N TOT S TOT=$$TOTORD(JB)
 .N HNH S HNH=$$HNH^W4HZORD
 .D PUT(JB,"HNH",HNH,GL)
 .N DMSH S DMSH=$$DMSHMSD(JB,GL)
 .D PUT^W4TMPORD("TSHL",$J(TOT-HNH+DMSH,2,2))
 ;
 D SAVE1^W4TMPORD
 Q
 ;
 ;
RESET(JB,GL)
 N MH
 S GL=$G(GL) D GL(JB)
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 N CD0 S CD0=""
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  I N?1N.N D
 .N UR S UR=$$LVST(JB,N)
 .S CD=$$CDST(JB,N,GL) I UR=0 S CD0=CD
 .S MH=$$MHORD(NMB,CD,UR,CD0)
 .S $P(@GL@(N),"~",4)=MH
 .D SETHNHSHAA(N)
 ;
 N A S A=$$GETSUM(JB,1,GL)
 Q
 ;
MHORD(NMB,COD,UR,CD0) ;
 N PRMHNMB,ZMANK I $G(COD)="" Q ""
 ;;S ZMANK=$$DATCB^W3HZMST(JB)
 ;;I 'ZMANK Q $ZD($H,"DD.MM.YY  24:60")
 N LKHN S LKHN=$$LKHN^W3HZMST(JB)
 S PRMHNMB=NMB S MH=$J($$MH^W4P(COD),2,2)
 I UR,CD0,$$^W4EZAT(CD0) D
 .I UR>1 S:$G(@$$^W4PRM@("AINOTSF"))!$G(@$$^W4PRM@("AINOTSFMH")) MH=0 Q
 .I CD0 S MH=$$MHT^W4HZTSF(CD0,COD)
 Q MH
 ;
TSH(JB,GL) ;
 D GL(JB)
 Q $J($P($G(@GL),"~",11),2,2)
 ;
TSHL(JB,GL) I '$G(JB) Q 0
 D GL(JB)
 I $$^W4ELPOS,$$TSH(JB,$G(GL))="",$$TOTORD(JB,"",GL) S $P(@GL,"~",11)=$$CALC(JB,GL) G TSHLE
 I '$$^W4ELPOS!'$$WEBORD(JB),'$$CLOSE(JB) S $P(@GL,"~",11)=$$CALC(JB,GL)
TSHLE Q +$$TSH(JB,$G(GL))
 ;;I GL["W3ORD"!$$CLOSE(JB) Q +$$TSH(JB,$G(GL))
 ;;Q $$CALC(JB,GL)
 ;
CALC(JB,GL) ;
 D GL(JB)
 N SUM,SUMD S SUM=$$TOTORD(JB,"",GL),SUMD=$$TOTORD(JB,"D",GL)
 N DMSH S DMSH=$$DMSHMSD(JB,GL) ; $$DMSH(JB,GL,SUM) -- 05/04/17
 S SUM=SUM+DMSH
 N HN S HN=$$HNH^W4HZORD
 I '$$^W4ELPOS S HN=$$HNH(JB,GL)
 S SUM=SUM-HN
 Q SUM
 ;
TOTORD(JB,PR,GL,BG) ;
 Q $$TOTORD^W4GETSUM(JB,$G(PR),$G(GL),$G(BG))
 ;
DISCA(JB,GL)
 D GL(JB)
 N SUMD S SUMD=$$TOTORD(JB,"D",GL)
 Q SUMD*$$AHUZ(JB)*.01
 ;
GETSUM(JB,PRM,GL)
 Q $$^W4GETSUM(JB,$G(PRM),$G(GL))
 ;
 ;
TOTQN(JB,GL,PR,PR1) ;
 D GL(JB)
 N I,SUM S SUM=0
 ;
 F I=1:1 Q:'$D(@GL@(I))  D
 .N A S A=$G(^(I))
 .I $G(PR)=0,$$LV(A) Q
 .N QN S QN=$$QNMH(A)
 .N CD S CD=$$CD(A) Q:CD=""
 .I $D(@$$^W4GL("W4NOITCN")@(CD)) Q
 .I $$^W4CDSRV(CD) Q
 .I $$MSK^W4P(CD)!$P(QN,".",2) S QN=$S(QN>0:1,+QN=0:0,1:-1)
 .
 .I $G(PR1)=1 D
 ..N KF S KF=$G(@$$^W4GL("W4KFM")@(CD))
 ..I KF S QN=QN*KF
 ..I 'KF S QN=0
 .
 .I $G(PR1)=2 D
 ..N KF S KF=$G(@$$^W4GL("W4KFM2")@(CD))
 ..I KF S QN=QN*KF
 ..I 'KF S QN=0
 .
 .S SUM=SUM+QN
 Q SUM
 ;
 ;
QNMULTY(QN) ;
 I $G(QN)'["*" Q $$QNPIZZA(QN)
 N QN1,QN2 S QN1=$P(QN,"*"),QN2=$P(QN,"*",2)
 I QN2="" S QN2=1
 N QN3 S QN3=$P(QN,"*",3) I 'QN3 S QN3=1
 I QN1["+" S QN1=$$QNPIZZA(QN1)
 I QN2["+" S QN2=$$QNPIZZA(QN2)
 N SUM S SUM=QN1*QN2*QN3
 I QN1<0!(QN2<0)!(QN3<0),SUM>0 S SUM=-SUM 
 Q SUM
 ;
QNMH(A) ;
 N QN S QN=$P(A,"~",5)
 I QN["*" S QN=$$QNMULTY(QN)
 Q $$QNPIZZA(QN)
 ;
QNPIZZA(QN) ;
 I QN'["+" Q +QN
 N QNMH S QNMH=0
 N END S END=0
 I QN["+" D
 .N J F J=1:1:10 D  Q:END
 ..I $E(QN,J)="+" S QNMH=QNMH+1
 ..I QNMH,$E(QN,J)="|"!($E(QN,J)=":") S END=1
 Q QNMH
 ;
UPDTS(SUM,DMS,GL) ;
 D GL(JB)
 I '$D(@GL) Q
 I $$CLOSE(JB) Q
 S $P(@GL,"~",9)=DMS
 S $P(@GL,"~",11)=SUM
 Q
 ;
FLOOR(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",13)
 ;
FLAT(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $E($P($G(@GL),"~",14),1,5)
 ;
HOME(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",15)
 ;
ENTRANCE(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",16)
 ;
KTV(JB,GL) ;
 N KTV S KTV=""
 I '$G(JB) Q ""
 D GL(JB)
 N STREET,HOME,FLAT,CITY,MIKUD,KOMA,CNISA
 S STREET=$$STREET(JB,GL)
 S HOME=$$HOME(JB,GL)
 S FLAT=$$FLAT(JB,GL)
 S KOMA=$$FLOOR(JB,GL)
 S CITY=$$CITY(JB,GL)
 S MIKUD=$$MIKUD(JB,GL)
 N HMFL S HMFL=HOME I FLAT S HMFL=HOME_"/"_FLAT
 I $L(KOMA),KOMA'="ihxt",$G(NOIR)<2 S HMFL=KOMA_" 'w "_HMFL
 N CN S CN=$$ENTRANCE(JB,GL) I $L(CN),$G(NOIR)<2 S HMFL=CN_" 'k "_HMFL
 I CITY="TAKEAWAY",STREET'?1N.N S KTV=$$TV^%W1DICT($$^%W1LNG,"TAKEAWAY!")
 I CITY'="TAKEAWAY" D
 .S KTV=$$SPA^%L1FRM(CITY)_" "_$$SPA^%L1FRM(HMFL)_" "_$$SPA^%L1FRM(STREET)
 .I $L(MIKUD) S KTV=MIKUD_" , "_KTV
 Q KTV
 ;
CODTS(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",21)
 ;
DMSAH(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",23)
 ;
CODE(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",27)
 ;
LASTU(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",26)
 ;
HZMLAK(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",60)
 ;
MKRNOM(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",77)
 ;
TRID(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",78)
 ;
STAGE(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",79)
 ;
TSHSTAGE(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",80)
 ;
CITY(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $$SPA^%L1FRM($P($G(@GL),"~",31))
 ;
TAKEAWAY(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 N IR S IR=$TR($$CITY(JB,$G(GL))," .","")
 Q IR="TAKEAWAY"!(IR="TAW")
 ;
SNIF(JB,GL) I '$G(JB) Q ""
 S GL=$G(GL)
 N MSD I GL'["W3ORD(" S MSD=$$GET^%W1PRM("MSD")
 I GL["W3ORD(" S MSD=$G(@GL@("MSD"))
 S CITY=$$CITY(JB,GL)
 I MSD=1!(MSD=99999),$TR(CITY,"-","")["aia` lz" Q 1
 I MSD=1!(MSD=99999) Q 2
 Q 1
 ;
PELE(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 N PELE S PELE=$P($G(@GL),"~",32)
 I PELE=$$NMBKSK^W4KIOSKO Q ""
 I PELE="",$E($$TELB(JB,GL),1,2)="05" S PELE=$$TELB(JB,GL)
 Q PELE
 ;
MHMIN(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",33)
 ;
MHCNC(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",37)
 ;
CMHD(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",34)
 ;
DATK(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",29)
 ;
SOAD(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",24)
 ;
LKHN(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",27)
 ;
LKHN1(JB,GL) I '$G(JB) Q ""
 D GL(JB)
 N LKHN S LKHN=$$LKHN(JB,GL)
 N LKHN1 S LKHN1=""
 I $L(LKHN)>3 S LKHN1=$$LKH^W4L(LKHN)
 Q LKHN1
 ;
FAX(JB,GL)
 I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",58)
 ;
EMAIL(JB,GL)
 I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",56)
 ;
MIKUD(JB,GL)
 I '$G(JB) Q ""
 D GL(JB)
 Q $P($G(@GL),"~",57)
 ;
TELB(JB,GL)
 I '$G(JB) Q ""
 D GL(JB)
 N TELB
 S TELB=$P($G(@GL),"~",59)
 Q $TR(TELB,"CMNT","")
 ;
GET(JB,RKV,GL) ;
 I $T(@RKV)="" Q ""
 Q @("$$"_RKV_"(JB,GL)")
 ;
GETST(JB,RKV,IND,GL) ;
 I $T(@RKV)="" Q ""
 Q @("$$"_RKV_"(JB,IND,GL)")
 ;
 ;
LI(JB,GL) ;
 D GL(JB)
 Q $O(@GL@(999999),-1)
 ;
HRP(JB,IND,GL)
 D GL(JB)
 N CMST S CMST=""
 S CMST=$P($G(@GL@(IND)),"~",7)
 Q CMST
 ;
CMST0(JB,IND,GL) ;
 D GL(JB)
 N SH0 S SH0=$$SH0(JB,IND,GL)
 I 'SH0 Q ""
 Q $$CMST(JB,SH0,GL)
 ;
CMST(JB,IND,GL) ;
 D GL(JB)
 N HRP S HRP=$$HRP(JB,IND,GL)
 I $L(HRP) Q HRP
 Q $$CMNST(JB,IND,GL)
 ;
CMNST(JB,IND,GL)
 D GL(JB)
 N NEXT S NEXT=$G(@GL@(IND+1))
 I '$P(NEXT,"~") Q ""
 I $P(NEXT,"~",2)'["-C",$P(NEXT,"~",2)'["-H" Q ""
 Q $P(NEXT,"~",3)
 ;
CMST11(JB,IND,GL)
 D GL(JB)
 N CMST S CMST=$$CMST(JB,IND,GL)
 ;;I CMST["[[",CMST["]]",CMST["1+1",+$$MHST(JB,IND,GL)=0 Q 1
 I CMST["[[",CMST["]]",CMST["+1" Q 1
 Q 0
 ;
QN11(JB,IND,GL) ;
 N QN S QN=1
 D GL(JB)
 N CMST S CMST=$$CMST(JB,IND,GL)
 I CMST["[[",CMST["]]",CMST["+1" D
 .S QN=$TR($P($P(CMST,"[[",2),"+")," ","")
 Q QN
 ;
GLIST(JB,IND,GL) ;
 D GL(JB)
 Q $G(@GL@(IND,"GLIST"))
 ;
MANA(JB,IND,GL) ;
 D GL(JB)
 Q $G(@GL@(IND,"MANA"))
 ;
LVST(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@(IND)),"~",1)
 ;
LV(A)
 Q $P(A,"~")
 ;
CDST(JB,IND,GL) ;
 I $G(JB)=""!($G(IND)="") Q ""
 D GL(JB)
 Q $P($G(@GL@(IND)),"~",2)
 ;
CDSTC(JB,IND,GL) ;
 D GL(JB)
 I $$CDST(JB,IND,GL)["-C" Q 1
 Q 0
 ;
CDSTA(JB,IND,GL) ;
 D GL(JB)
 I $$CDST(JB,IND,GL)?1"A"1N.N Q 1
 Q 0
 ;
CD(A) ;
 Q $P(A,"~",2)
 ;
NM(A) ;
 Q $P(A,"~",3)
 ;
MH(A) ;
 Q $P(A,"~",4)
 ;
CDA(A)
 Q $$CD(A)?1"A"1N.N
 ;
CDC(A) Q $$CD(A)["-C"
 ;
QN(A) ;
 Q $P(A,"~",5)
 ;
QNA(A) ;
 N QN S QN=$$QN(A)
 I QN["*" S QN=$P(QN,"*",2) S:QN="" QN=1
 Q QN
 
PREVSH0(JB,IND,GL,PR)
 D GL(JB) N A
 N II S II=IND+$G(PR)
 F  S II=$O(@GL@(II),-1) Q:II=""  I II S A=$G(^(II)) Q:$$LV(A)=0
 Q II
 ;
PREVSH1(JB,IND,GL,PR)
 D GL(JB)
 N I1,A S I1=IND+$G(PR)
 F  S I1=$O(@GL@(I1),-1) Q:I1=""  I I1 S A=$G(^(I1)) Q:$$LV(A)<2&'$$CDSTC(JB,I1,GL)
 Q I1
 ;
EZAT(JB,IND,GL)
 D GL(JB)
 N OK S OK=0
 I $$LVST(JB,IND,GL)=0 D  Q OK
 .N CD S CD=$$CDST(JB,IND,GL)
 .I $$DD^W4EZA(CD) S OK=1 Q
 .I $$DD^W4EZT(CD) S OK=2 Q
 ;
 I $$LVST(JB,IND,GL)>0 D  Q OK
 .N II S II=$$PREVSH0(JB,IND,GL,1)
 .Q:'II
 .N CD S CD=$$CDST(JB,II,GL)
 .I $$DD^W4EZA(CD) S OK=3 Q
 .I $$DD^W4EZT(CD) S OK=4 Q
 Q OK
 ;
PREZATI(JB,IND,QNDEL,GL) ;
 D GL(JB)
 N A N PREZAT S PREZAT=0,A=""
 D
 .N II S II=$$PREVSH0(JB,IND,GL,1)
 .Q:'II
 .S A=$G(@GL@(II))
 .N ITR S ITR=$$ITRAST(JB,II,GL)
 .S PREZAT=$$PREZAT(A)
 .I PREZAT,$G(QNDEL),ITR>QNDEL S PREZAT=2
 ;
 Q PREZAT
 ;
PREZAT(A) ;
 N PREZAT S PREZAT=0
 N CD S CD=$$CD(A)
 I $$^W4EZAT(CD),'$$^W4AIN,'$$LV(A) S PREZAT=1
 Q PREZAT
 ;
NMST(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@(IND)),"~",3)
 ;
NMP(A) Q $P(A,"~",3)
 ;
MHST(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@(IND)),"~",4)
 ;
MHP(A) ;
 Q $P(A,"~",4)
 ;
QNST(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@(IND)),"~",5)
 ;
QNSTA(JB,IND,GL) ;
 D GL(JB) N QN
 S QN=$$QNST(JB,IND,GL)
 I QN["*" S QN=$P(QN,"*",$L(QN,"*")) S:QN="" QN=1
 Q QN
 ;
QNDIF(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@(IND)),"~",11)
 ;
QNP(A) ;
 Q $P(A,"~",5)
 ;
AHST(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@(IND)),"~",6)
 ;
AHP(A) Q $P(A,"~",6)
 ;
NOTSFMVC(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@(IND)),"~",8)
 ;
MVC(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@(IND)),"~",17)
 ;
MVC2(JB,IND,GL) ;
 D GL(JB)
 Q ($$MVC(JB,IND,GL)="MVC2")
 ;
LMVC(JB,IND,GL) ;
 D GL(JB)
 Q ($$MVC(JB,IND,GL)="LMVC")
 ;
COUP(JB,IND,GL) ;
 D GL(JB)
 Q ($$MVC(JB,IND,GL)["COUP:")
 ;
ITRAST(JB,IND,GL,PR) ;
 D GL(JB) N QN S QN=$$QNST(JB,IND,GL)
 N ITR S ITR=$$QNMH($G(@GL@(IND)))
 ;
 I $$^W4DLVCSR,$$DLVMOUSE^W4PRM D  Q ITR
 .N N1 S N1=IND F  S N1=$O(@GL@("FROM",N1)) Q:N1=""  I N1 D
 ..I $G(@GL@("FROM",N1))=IND S ITR=ITR+$$QNMH($G(@GL@(N1))) 
 ;
 S ITR=ITR-$$MRG(JB,IND,GL)
 ;
 I $G(PR) S ITR=ITR-$$TS(JB,IND,GL)
 Q ITR
 ;
 ;
MRG(JB,IND,GL,PRM) ;
 I $G(PRM)="" S PRM="MRG"
 D GL(JB)
 N A S A=$G(@GL@(IND))
 N QN S QN=1
 N MRG S MRG=$G(@GL@(PRM,IND))
 N LV S LV=$$LV(A)
 ;
 I 'MRG,LV=1 D  ; -- TOSAFOT RAGILOT
 .S QN=$$QNST(JB,IND,GL) I QN'["*" Q
 .S QN=$P(QN,"*",2) S:QN="" QN=1
 .N I S I=IND F  S I=$O(@GL@(I),-1) Q:I=""  I I Q:'$$LVST(JB,I,GL)
 .Q:'I
 .N CD0 S CD0=$$CDST(JB,I,GL) I '$$^W4EZI(CD0) Q
 .S IND=I
 ;
 I LV=2 D
 .N QN2 S QN2=$$QNST(JB,IND,GL)
 .S QN=$$QNSTA(JB,IND,GL)
 .N I S I=IND F  S I=$O(@GL@(I),-1) Q:I=""  I I Q:$$LVST(JB,I,GL)<2&'$$CDSTC(JB,I,GL)
 .Q:'I
 .N A1 S A1=$G(@GL@(I))
 .;
 .I $$LV(A1)=1 D
 ..S IND=I
 ..N QN1 S QN1=$$QNSTA(JB,I,GL)
 ..I QN2'["*",QN1,QN2\QN1*QN1=QN2 S QN=QN2\QN1
 ;
 Q ($G(@GL@(PRM,IND))*QN)
 ;
 ;
TS(JB,IND,GL) ;
 D GL(JB)
 N TS S TS=0
 ;
 N N S N="" F  S N=$O(@GL@("TS",IND,N)) Q:N=""  D
 .N TS1 S TS1=$G(^(N))
 .I N S TS=TS+TS1
 ;
 I TS S @GL@("TS",IND)=TS
 Q TS
 ;
 ;
NEXT1(JB,IND,GL)
 D GL(JB)
 ;;N I F I=IND+1:1 Q:'$D(@GL@(I))  Q:$$LVST(JB,IND,GL)<2&'$$CDSTC(JB,IND,GL)
 N I S I=IND F  S I=$O(@GL@(I)) Q:I=""  I I Q:$$LVST(JB,I,GL)<2&'$$CDSTC(JB,I,GL)
 I I="" Q ""
 Q I
 ;
NEXT0(JB,IND,GL)
 D GL(JB)
 ;;N I F I=IND+1:1 Q:'$D(@GL@(I))  Q:$$LVST(JB,IND,GL)<1&'$$CDSTC(JB,IND,GL)
 N I S I=IND F  S I=$O(@GL@(I)) Q:I=""  I I Q:$$LVST(JB,I,GL)<1&'$$CDSTC(JB,I,GL)
 I I="" Q ""
 Q I
 ;
QNR(JB,IND,GL) ;
 D GL(JB)
 N QN S QN=$$QNST(JB,IND,GL)
 Q $$QNMULTY(QN)
 ;
HNST(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@(IND)),"~",6)
 ;
EX2KITCH(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@("BIT",IND)),"*",6)
 ;
WHODEL(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@("BIT",IND)),"*",2)
 ;
WHODEL1(JB,IND,GL) ;
 D GL(JB)
 N WHO S WHO=$$WHODEL(JB,IND,GL)
 I WHO="" Q ""
 Q $$SHORT^W4NAME(WHO)
 ;
SIBA(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@("BIT",IND)),"*",3)
 ;
SIBA1(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@("BIT",IND)),"*",4)
 ;
TIMEDEL(JB,IND,GL) ;
 D GL(JB)
 N TM S TM=$P($G(@GL@("BIT",IND)),"*",5)
 Q $$T^%L1TIME(TM)
 ;
WHOHNH(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@("HNH",IND)),"*",2)
 ;
LL(JB,GL) ;
 D GL(JB)
 Q $G(@GL@("LL"))
 ;
MZMNM(JB,GL) ;
 D GL(JB)
 Q $G(@GL@("MZMNM"))
 ;
FIRE(JB,GL) ;
 D GL(JB)
 Q $G(@GL@("FIRE"))
 ;
BSCARD(JB,GL)
 D GL(JB)
 Q $G(@GL@("BSL","CARD"))
 ;
BSNAME(JB,GL)
 D GL(JB)
 Q $G(@GL@("BSL","NAME"))
 ;
BSCLUB(JB,GL)
 D GL(JB)
 Q $G(@GL@("BSL","CLUB"))
 ;
BSCLUB1(JB,GL)
 D GL(JB)
 Q $G(@GL@("BSL","CLUB1"))
 ;
BSASM(JB,GL)
 D GL(JB)
 Q $G(@GL@("BSL","ASM"))
 ;
LKMCARD(JB,GL)
 D GL(JB)
 Q $G(@GL@("LKM","CARD"))
 ;
LKMNAME(JB,GL)
 D GL(JB)
 Q $G(@GL@("LKM","NAME"))
 ;
LKMNKD(JB,GL)
 D GL(JB)
 Q $G(@GL@("LKM","NKD0"))
 ;
LKMBON(JB,GL)
 D GL(JB)
 Q $G(@GL@("LKM","BON"))
 ;
NOMOD(JB,IND,GL) ;
 D GL(JB)
 I $$DELIS^W4PRM Q 0
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 I HZM>0,$$^W4HZMH(+HZM) Q 0
 ;
 Q $P($G(@GL@(IND)),"~",12)["@@"
 ;
WASHZ(JB,IND,GL) ;
 D GL(JB)
 Q $P($G(@GL@(IND)),"~",13)["HZ"
 ;
SETNOMOD(JB,IND,GL,SMB) ;
 D GL(JB)
 S $P(@GL@(IND),"~",12)="@@"_$G(SMB)
 Q
 ;
GETSMB(JB,IND,GL,SMB) ;
 D GL(JB)
 N A S A=$P(@GL@(IND),"~",12)
 I $G(SMB)="" S SMB="@@"
 Q $P(A,SMB,2)
 ;
STGIT(JB,IND,GL)
 D GL(JB)
 Q $P($G(@GL@(IND)),"~",19)
 ;
SH0(JB,I,GL)
 D GL(JB)
 I '$G(I) S I=$O(@GL@(99999),-1)
 N I1 F I1=$$PREVSH0(JB,I,GL,1)
 I 'I1 Q ""
 I $$LVST(JB,I1)=0 Q I1
 Q ""
 ;
LASTI0(JB,GL) ;
 D GL(JB)
 N N S N=$O(@GL@(99999),-1) I N="" Q 0
 I +$P($G(@GL@(N)),"~")=0 Q N
 F  S N=$O(@GL@(N),-1) Q:N=""  Q:$P($G(@GL@(N)),"~")<1
 I N="" Q 0
 Q N
 ;
LAST0(JB,GL) ;
 D GL(JB)
 I '$G(JB) Q ""
 N N0 S N0=$$LASTI0(JB,GL) I 'N0 Q ""
 Q $G(@GL@(N0))
 ;
QNIT0(JB,I,GL,PR)
 I '$G(JB) Q ""
 D GL(JB)
 N I1 S I1=$$SH0(JB,I)
 I I1 Q $$ITRAST(JB,I1,GL,$G(PR))
 Q ""
 ;
QNIT1(JB,I,GL,PR)
 I '$G(JB) Q ""
 D GL(JB)
 N I1 S I1=$$PREVSH1(JB,I,GL,1) I 'I1 Q ""
 I $$LVST(JB,I1,GL)=1 Q $$ITRAST(JB,I1,GL,$G(PR))
 Q ""
 ;
QN1(JB,I,GL)
 I '$G(JB) Q ""
 D GL(JB)
 N I1 S I1=$$PREVSH1(JB,I,GL,1) I 'I1 Q ""
 I $$LVST(JB,I1,GL)=1 Q $$QNR(JB,I1,GL)
 Q ""
 ;
CLOSE(JB) ;
 I '$G(JB) Q 0
 I $$PSL(JB) Q 1
 I $D(@$$^W3ORD(JB)@(JB,"S")) Q 1
 Q 0
 ;
PUT(HZ,NM,VL,GL) ;
 S VL=$$RPL^%L1FRM(VL,$C(226,128,172),"")
 S VL=$$RPL^%L1FRM(VL,$C(226,128,173),"")
 ;
 I $G(GL)="" S GL=$$^W3TMPORD_"("_HZ_")"
 I NM="NMB" S $P(@GL,"~",1)=VL
 I NM="NAME" S $P(@GL,"~",2)=VL
 I NM="STREET" S $P(@GL,"~",3)=VL
 I NM="DATCB" S $P(@GL,"~",4)=VL
 I NM="DAT" S $P(@GL,"~",5)=VL
 I NM="SHAA" S $P(@GL,"~",6)=VL
 I NM="COMMENT" S $P(@GL,"~",7)=VL
 I NM="HNH" S $P(@GL,"~",8)=VL
 I NM="DMSH" S $P(@GL,"~",9)=VL
 I NM="MAM" S $P(@GL,"~",10)=VL
 I NM="TSHL" S $P(@GL,"~",11)=VL
 I NM="SHUL" S $P(@GL,"~",12)=VL
 I NM="FLOOR" S $P(@GL,"~",13)=VL
 I NM="FLAT" S $P(@GL,"~",14)=VL
 I NM="HOME" S $P(@GL,"~",15)=VL
 I NM="ENTRANCE" S $P(@GL,"~",16)=VL
 I NM="SHULA" S $P(@GL,"~",17)=VL
 I NM="MKBL" S $P(@GL,"~",18)=VL
 I NM="HNH2" S $P(@GL,"~",19)=VL
 I NM="HESH" S $P(@GL,"~",20)=VL
 I NM="CODTS" S $P(@GL,"~",21)=VL
 I NM="DMSAH" S $P(@GL,"~",23)=VL
 I NM="SOAD" S $P(@GL,"~",24)=VL D SETSOAD^W4TMPHD(VL)
 I NM="LASTU" S $P(@GL,"~",26)=VL
 I NM="LKHN" S $P(@GL,"~",27)=VL
 I NM="CODE" S $P(@GL,"~",27)=VL
 I NM="DATK" S $P(@GL,"~",29)=VL
 I NM="CITY" S $P(@GL,"~",31)=VL
 I NM="PELE" S $P(@GL,"~",32)=VL
 I NM="MHMIN" S $P(@GL,"~",33)=VL
 I NM="CMHD" S $P(@GL,"~",34)=VL
 I NM="MHCNC" S $P(@GL,"~",37)=VL
 I NM="AHUZ" S $P(@GL,"~",38)=VL
 I NM="HRA2" S $P(@GL,"~",44)=VL
 I NM="CIBCOMP" S $P(@GL,"~",45)=VL
 I NM="CIBCARD" S $P(@GL,"~",46)=VL
 I NM="COMP" S $P(@GL,"~",47)=VL
 I NM="CREDCARD" S $P(@GL,"~",48)=VL
 I NM="CREDMMYY" S $P(@GL,"~",49)=VL
 I NM="CREDTZ" S $P(@GL,"~",50)=VL
 I NM="MKR" S $P(@GL,"~",51)=VL
 I NM="TNBCOMP" S $P(@GL,"~",52)=VL
 I NM="TNBCARD" S $P(@GL,"~",53)=VL
 I NM="TNBPAY" S $P(@GL,"~",54)=VL
 I NM="PSL" S $P(@GL,"~",55)=VL
 I NM="EMAIL" S $P(@GL,"~",56)=VL
 I NM="MIKUD" S $P(@GL,"~",57)=VL
 I NM="FAX" S $P(@GL,"~",58)=VL
 I NM="TELB" S $P(@GL,"~",59)=VL
 I NM="HZMLAK" S $P(@GL,"~",60)=VL
 I NM="CREDCVV2" S $P(@GL,"~",61)=VL
 I NM="CREDSUM" S $P(@GL,"~",62)=VL
 I NM="ADSHAA" S $P(@GL,"~",63)=VL
 I NM="TZ" S $P(@GL,"~",64)=VL
 I NM="CASH" S $P(@GL,"~",67)=VL
 I NM="CIBPAY" S $P(@GL,"~",68)=VL
 I NM="POOLED" S $P(@GL,"~",70)=VL
 I NM="MYDISC" S $P(@GL,"~",71)=VL
 I NM="CPHPAY" S $P(@GL,"~",73)=VL
 I NM="KINDORD" S $P(@GL,"~",74)=VL
 I NM="MKRNOM" S $P(@GL,"~",77)=VL
 ;
 I NM["," D
 .N II F II=1:1:$L(NM,",") D
 ..N NMFLD S NMFLD=$P(NM,",",II) D PUT(HZ,NMFLD,VL,$G(GL))
 ;
 Q
 ;
PAID(JB) ;
 Q $$CASH(JB)+$$CREDTOT(JB)+$$TNBTOT(JB)+$$CIBTOT(JB)
 ;
PAIDNOTIP(JB) ;
 N CASH S CASH=$$CASH(JB)-$$CASHTIP(JB)
 N CREDSUM S CREDSUM=$$CREDTOT(JB)-$$CREDTIP(JB)
 N TNBPAY S TNBPAY=$$TNBTOT(JB)-$$TNBTIP(JB)
 N CIBPAY S CIBPAY=$$CIBTOT(JB)-$$CIBTIP(JB)
 Q CASH+CREDSUM+TNBPAY+CIBPAY
 ;
GL(JB) ;
 I $G(GL)'="",$G(GL)'["(" S GL=GL_"(JB)" Q  ; -- IF NOT TMPORD THEN JB - ORDER NUMBER
 S JB=+JB
 ;
 I $G(GL)="" D
 .S GL=$$^W4TMPORD I '$$DLVWEB^W4DLVCSR Q:$$CSR^W4DLVCSR
 .I '$D(@GL),$D(@$$^W3ORD(JB)@(+JB)) S GL=$$^W3ORD_"(JB)"
 Q
 ;
SETHNHSHAA(SH) ;
 N GORD S GORD="^[$$^W3MAIN]TMPORD(JB)"
 N ST S ST=$G(@GORD@(SH))
 N CDPAR S CDPAR=$$CD(ST) Q:'CDPAR
 I $$MH^W4P(CDPAR)["%",$$AHP(ST) Q
 N NMB S NMB=$$GET^%W1PRM("NMB") Q:'NMB
 N LKHN S LKHN=$$LKHN^W3HZMST(JB)
 N ZMANK S ZMANK=$$DATCB^W3HZMST(JB)
 N HNHSHAA S HNHSHAA=$$^W4HNHSHA(CDPAR,NMB)
 ;
 I 'HNHSHAA D SETHNHMVC(SH) Q
 ;
 I '$$DISCPRC^W4PRM D
 .S $P(@GORD@(SH),"~",6)=$S(HNHSHAA:$J(HNHSHAA,2,2),1:"")
 .S $P(@GORD@(SH),"~",7)=$S(HNHSHAA:$$TV^%W1DICT($$^%W1LNG,"DISCOUNTPERHOUER"),1:"")
 .S $P(@GORD@(SH),"~",8)=$$NOTSFMVC^W4PRM
 ;
 I $$DISCPRC^W4PRM D
 .N PRMHNMB,MH S PRMHNMB=NMB S MH=$J($$MH^W4P(CDPAR),2,2)
 .S $P(@GORD@(SH),"~",4)=MH
 .S $P(@GORD@(SH),"~",6)=""
 .S $P(@GORD@(SH),"~",7)=$S(HNHSHAA:$$TV^%W1DICT($$^%W1LNG,"DISCOUNTPERHOUER"),1:"")
 .S $P(@GORD@(SH),"~",8)=$$NOTSFMVC^W4PRM
 Q
 ;
COLSH0(JB) ;
 N I,A S I=0
 N N S N="" F  S N=$O(@$$^W4TMPORD@(N)) Q:N=""  I N?."-"1N.E D
 .S A=$G(^(N))
 .I $P(A,"~")=0 S I=I+1
 Q I
 ;
SETHNHMVC(SH) ;
 N PAR,MVC,A,DT1,DT2,SET,QNORD,QNMVC,HNHMVC,HNAH,MVCMX,GLMVC,GLSET,GORD,P1DZ
 S P1DZ=$$^W4DZ
 S GLMVC=$$^W4GL("W4MVCAH")
 S GLSET=$$^W4GL("P1SETM")
 S GORD="^[$$^W3MAIN]TMPORD(JB)"
 ;
 S PAR=$$CDST(JB,SH) Q:'PAR
 S QNORD=$$QNST(JB,SH)
 ;
 S HNHMVC=0,MVCMX=0
 N A,DT1,DT2,MWSHAA,ADSHAA,MEMIN,ADMIN,MIN
 ;
 S MVC="" F  S MVC=$O(@GLMVC@(MVC)) Q:MVC=""  D
 .S A=$G(^(MVC,1))
 .S DT1=$$GETMVC(MVC,"DT1")
 .S DT2=$$GETMVC(MVC,"DT2")
 .S SHAA1=$$GETMVC(MVC,"SHAA1")
 .S SHAA2=$$GETMVC(MVC,"SHAA2")
 .S MIN1=SHAA1*60+$P(SHAA1,":",2)
 .S MIN2=SHAA2*60+$P(SHAA2,":",2)
 .N MIN S MIN=$ZD($H,"24:60")
 .S MIN=MIN*60+$P(MIN,":",2)
 .I MIN1,'MIN2 S MIN2=24*60
 .I MIN1>MIN2 S MIN2=MIN2+(24*60)
 .;
 .I MIN1!MIN2,MIN<MIN1!(MIN>MIN2) Q
 .;
 .I P1DZ<DT1!(P1DZ>DT2) Q
 .
 .S SET=$$GETMVC(MVC,"SET") Q:'SET
 .I $D(@GLSET@(SET,PAR)) D
 ..S HNAH=$$GETMVC(MVC,"HNAH") Q:'HNAH
 ..I HNAH>HNHMVC S HNHMVC=HNAH,MVCMX=MVC
 ;
 I HNHMVC D
 .S $P(@GORD@(SH),"~",6)=$J(HNHMVC,2,2)
 .N SALENM S SALENM=$G(@$$^W4GL("W4MVCAH")@(MVCMX))
 .S $P(@GORD@(SH),"~",7)=$$TV^%W1DICT($$^%W1LNG,"SALE",SALENM)
 .S $P(@GORD@(SH),"~",8)=$$NOTSFMVC^W4PRM
 Q
 ;
GETMVC(MVC,PRM) ;
 N A S A=$G(@GLMVC@(MVC,1))
 I PRM="SET" Q $P(A,"\",1)
 I PRM="HNAH" Q $P(A,"\",2)
 I PRM="DT1" Q $$^%L1DC($P(A,"\",3),3)
 I PRM="DT2" Q $$^%L1DC($P(A,"\",4),3)
 I PRM="SHAA1" Q $P(A,"\",5)
 I PRM="SHAA2" Q $P(A,"\",6)
 Q ""
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

