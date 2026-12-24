W4DLVORD(OPT) ; [ 29.05.19 08:43 ] [ 16.05.19 18:48 ] [ 08.05.19 07:00 ] 
 ; ===      OPT=PC     ===
 ; --- OPT=0 -- ; COPY PREV ORDER
 ;
 ; --- OPT=1 -- NO SUBMIT ORDER LIST FOR RESTAURANT ; w3rcvhd -> SbmRadio -> w3rcvord PC=1
 ; --- OPT=2 -- SUBMIT ORDER LIST FOR RESTAURANT ;w3rcvhd -> SbmRadio -> w3rcvord PC=2
 ; --- OPT=3 -- DELETE ORDER LIST FOR RESTAURANT ;w3rcvhd -> SbmRadio -> w3rcvord PC=3
 ; --- OPT=4 -- ALL ORDERS ( ELPOS )
 ;        WITH PHONE  - UNREGISTER CUSTOMER REPORT ; w3guest -> ShowStat -> w3rcvord (PC=4, PHONE,HOME)
 ;        WITH CODE - REGISTER CUSTOMER REPORT ; - w3member
 ;        WITHOUT CODE,PHONE  - RESTAURANT REPORT ; -- w3rcvhd -> SbmRadio -> w3rcvord PC=4
 ;-------------------------------------------------------
 N (JB,CODE,OPT,HOME,PHONE,%ARG,LKH,LKHR,SUGT,%REM)
 I '$G(JB) Q
 ;
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 I $D(@$$^W4GL("W4LINKDR"))<10 D CRLINKDR
 ;
 D CLRCOPY^W4MENU
 ;
 I $$SNDKTC D
 .K %ARG("DISPATH")
 .D KILL^%W1PRM("DISPATH")
 ;
 I $$TOMORROW D
 .N DT0 S DT0=$H+1
 .S %ARG("MEDAT")=$ZD(DT0,"DD.MM.YY")
 .N DT S DT=DT0
 .I $$^%L1DC(DT0,8)>5,$$SF^W4PRM D
 ..N DT1 F DT1=DT0:1:DT0+100 Q:$$^%L1DC(DT1,8)=1
 ..S DT=DT1
 .S %ARG("ADDAT")=$ZD(DT,"DD.MM.YY")
 .S %ARG("FUTUREORDS")=1
 ;
 D INIT
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 I $$CUSTLASTORDS D  G TOTLAB
 .D INITVIB
 .N N,I,LK S LK=$$CUSTLASTORDS
 .S TXTMRQ=""
 .S FIRSTLINE=1
 .W "<br>"
 . N STYLE S STYLE="font-size:"_$$^W3FSZ(16)
 . I $$CUSTALL D
 . .D ^W4BUTTON("lastords","SHOWLASTORDS","CustLastOrders1('"_LK_"','0')",STYLE) 
 . I '$$CUSTALL D
 . .D ^W4BUTTON("allords","SHOWALLORDS","CustLastOrders1('"_LK_"','1')",STYLE) 
 .W "<br><br>"
 .D TBORD
 .D PUT^%W1PRM("CUSTLASTORDS",LK)
 .S N="",I=0 F  S N=$O(@$$^W4GL("W4LINKI")@(LK,MSD,N),-1) Q:N=""  I N D
 ..S I=I+1 I '$$CUSTALL,I>9 Q
 ..S W4DLVORD=N
 ..D SHOWORD(MSD,N,0)
 ;
 I $$MIKUM D
 .S %ARG("TIMESORT")=1
 .S %ARG("SHORTSHOW")=1
 .S %ARG("NOSENDEDORDS")=0
 .S %ARG("SENDEDORDS")=1
 .S %ARG("BIDS")=0
 .S %ARG("DELETEDORDS")=0
 .S %ARG("NOPAIDORDS")=1
 .S %ARG("PAIDORDS")=1
 .S %ARG("SHOWTAW")=0
 .S %ARG("ASCENDING")=0
 .S %ARG("FUTUREORDS")=0
 .S %ARG("SIK")=0
 ;
 I $$DISPATH D
 .S %ARG("NOSENDEDORDS")=1
 .I $G(%ARG("TIMESORT"))'=0 S %ARG("TIMESORT")=1
 .I $G(%ARG("ASCENDING"))'=0 S %ARG("ASCENDING")=1 
 .I $G(%ARG("SHORTSHOW"))'=0 S %ARG("SHORTSHOW")=1 
 .I $G(%ARG("DELETEDORDS"))="" S %ARG("DELETEDORDS")=0
 .I $G(%ARG("NOSENDEDORDS"))="" S %ARG("NOSENDEDORDS")=1
 .I $G(%ARG("NOPAIDORDS"))="" S %ARG("NOPAIDORDS")=1
 .I $G(%ARG("PAIDORDS"))="" S %ARG("PAIDORDS")=1
 .S %ARG("BIDS")=1
 .I $G(%ARG("SHOWTAW"))="" S %ARG("SHOWTAW")=1
 ;
 I '$$DISPATH D SETARG
 ;
 I $G(%ARG("NOSENDEDORDS"))=0 D
 .S %ARG("FUTUREORDS")=0
 .S %ARG("BIDS")=0
 ;
 I $$VIEWRCV G DIR
 ;
 I $$SHOW4COPY D  ; -- SHOW FOR COPY
 .W "<h2 style=""color:red;font-size:"_$$^W3FSZ(16)_""">"_$$^%W1DICT("CLICK4COPY")_"</h2>",!
 ;
 I '$$SHOW4COPY,'$$MY,'$$REPTRH D
 .;;W "<h2 style=""color:red"">"_$$T^%L1TIME($P($H,",",2))_"</h2>",!
 .N MEDAT,ADDAT,KOT,GLLINK
 .S MEDAT=$G(%ARG("MEDAT")),ADDAT=$G(%ARG("ADDAT"))
 .S GLLINK=$G(%ARG("GLLINK"))
 .I GLLINK="" D
 ..I MEDAT=ADDAT S KOT=$$^%W1DICT("ORDERSLIST2DAY",MEDAT)
 ..I MEDAT'=ADDAT S KOT=$$^%W1DICT("ORDERSLIST2PERIOD",MEDAT_"<>"_ADDAT)
 .I GLLINK="W4LINKDR" D
 ..I MEDAT=ADDAT S KOT=$$^%W1DICT("ORDERSRCV2DAY",MEDAT)
 ..I MEDAT'=ADDAT S KOT=$$^%W1DICT("ORDERSRCV2PERIOD",MEDAT_"<>"_ADDAT)
 .W "<h2 style=""color:brown"">"_KOT_"</h2>",!
 .I $$TOMORROW D 
 ..D BUTTON("printords1",$$^%W1DICT("PRINTALLORDSMDB"),"PrintAllOrds('1')","color:blue;font-size:"_$$^W3FSZ(16))
 ..W $$NBSP^%L1FRM(5)
 ..D BUTTON("printords2",$$^%W1DICT("PRINTALLORDSNOMDB"),"PrintAllOrds('0')","color:blue;font-size:"_$$^W3FSZ(16))
 ..I $$SF^W4PRM D
 ...W $$NBSP^%L1FRM(5)
 ...D BUTTON("printords3",$$^%W1DICT("PRINTALLKOTMDB"),"PrintAllKotMdb()","color:blue;font-size:"_$$^W3FSZ(16))
 ;
DIR ;
 S DRC=$S($G(%ARG("ASCENDING")):1,1:-1)
 ;
 S TXTMRQ=""
 S FIRSTLINE=1
 ;
 K @$$^W4MAIN("VIB")
 K @$$^W4MAIN("TMP")
 ;
 ;;I $G(%ARG("KNDO"))="BID" D
 .D ^W4BTN("SENDALLBID2MAIL","SendAllBid2Mail()")
 ;
 D CRVIB(1) ; -- PROYTI VES CYCL NE POKAZYVAYA
 ;
 I $$MY D
 .W "<table dir="""_$$^%W1DIR_""">"
 .W " <tr>"
 . W " <td style=""color:darkgreen;font-size:"_$$^W3FSZ(18)_""">"
 .  W $$SHOW^W4KOTMLZ($$MY,"12B")
 . W " </td>"
 .W " </tr>",!
 .W "</table>",!
 .W "<br>",!
 ;
 I $$REPTRH D KOTREPTRH
 ;
 I '$$VIEWRCV,'$$SNDKTC,'$$REPTRH D KOT
 ;
 I '$$REPTRH,'$$MIKUM D DIVPSL
 ;
 K @$$^W4MAIN("TMPIRTM")
 ;
 D TBORD
 ;
 I $E($G(%ARG("ORDER")))="W"!($E($G(%ARG("ORDER")))="w") D
 .N ORD S ORD=+$E(%ARG("ORDER"),2,20)
 .I $G(@$$^W4GL("HZLINKI")@(ORD)) S %ARG("ORDER")=$P(^(ORD),"\") Q 
 .S HZMLAK=$E($G(%ARG("ORDER")),2,12)
 .K %ARG("ORDER")
 ;
 I $G(%ARG("ORDER")) D  G TOTLAB ; -- SHOW ONE ORDER
 .N MSDHZ S MSDHZ=$P($G(@$$^W4GL("W4LINK")@(%ARG("ORDER"))),"~") Q:'MSDHZ
 .I $G(MSD),MSDHZ'=MSD Q
 .I $G(%ARG("MSDR")),'$D(^[$$^W3MAIN]W3MSDR(%ARG("MSDR"),MSDHZ)) Q
 .N JB S W4DLVORD=%ARG("ORDER"),JB=W4DLVORD
 .D SHOWORD(MSDHZ,%ARG("ORDER"),0)
 ;
 ;
 I '$G(%ARG("SIK")) D CRVIB(0) ; -- PROYTI VES CYCL & POKAZAT
 ;
TOTLAB ;
 I '$$DISPATH,'$$VIEWRCV,'$$SNDKTC D TOT
 W "</table>",!
 ;
 W "<br />",!
 ;
 I '$$VIEWRCV,'$$REPTRH D BUTTONS
 ;
 W "</div>",!
 ;
 W "<br /><br /><br />",!
 ;
 ;K ^[$$^W3MAIN]TMPORD(JB)
 ;I $D(^[$$^W3MAIN]TMPORDB(JB)) D
 ;.M ^[$$^W3MAIN]TMPORD(JB)=^[$$^W3MAIN]TMPORDB(JB)
 ;
END Q
 ;
 ;
GLLINK(STAM) ;
 N GLLINK
 S GLLINK=$$^W4GL("W4LINKD")
 I $L($G(%ARG("GLLINK"))) S GLLINK=$$^W4GL(%ARG("GLLINK"))
 Q GLLINK
 ;
 ;
TBORD ;
 W "<table id=""TblOrd"" dir="""_$$^%W1DIR_""" class=""vw"" border=1 width=""100%"" >",!
 D KOTTB
 Q
 ;
INITVIB ;
 K SPAY,SHZ,SDMS,SNEW,SMKR,SHNH
 S (SPAY,SHZ,SDMS,SHNH,SNEW,SNEWDM,SNEWHN,SNEWPAY,SDEL,SSBM,SNOSHUD,SNOSBM,SNOSHUL,SNODLV)=0
 S (SPAYM,SHZM,SDMSM)=0 K SMSD,SCODTS
 Q
 ;
CRVIB(NOPC) ;
 N HZMH
 D INITVIB
 ;;S ^LV("W4DLVORD-CRVIB","NOPC")=$G(NOPC)
 I '$G(NOPC) G CRVIB1
 N SHAAGV S SHAAGV=$$SHAAGV
 ;
 ;;W "  MEDT="_$G(MEDT)_"  ADDT="_ADDT,! ; ***
 N DT
 I $G(MEDT),$G(ADDT) F DT=MEDT:1:ADDT+1 D
 .N DTTO,SHAA,SL,N
 .S N="" F  S N=$O(@$$GLLINK@(DT,N)) Q:N=""  D
 ..I '$$MSL^W4MSL(N) Q
 ..S DTTO=$$^%L1DC($$TRH^W4HZMST(N),3)
 ..S SHAA=$$SHAA^W4HZMST(N)
 ..
 ..I $G(%ARG("GLLINK"))="W4LINKDR" D
 ...S DTTO=$$^%L1DC($P($$DATCB^W4HZMST(N),"  "),3)
 ...S SHAA=$P($$DATCB^W4HZMST(N),"  ",2)
 ..
 ..I DTTO>ADDT,$$SHAA^W4HZMST(N)'<$$SHAAGV Q
 ..I 'DTTO S DTTO=$$^%L1DC($P($$DATCB^W4HZMST(N)," "),3)
 ..I $$DISPATH!$$SNDKTC,DTTO<P1DZ!(DTTO>($H+1)) Q
 ..I $$DISPATH!$$SNDKTC,DTTO<P1DZ!(DTTO=($H+1)&(SHAA'<SHAAGV)) Q
 ..I $$DISPATH!$$SNDKTC,DTTO=P1DZ,SHAA<SHAAGV Q
 ..I DTTO=MEDT,SHAA<SHAAGV,SHAA'="00:00" Q
CRVIBM .. ;
 ..N MN S MN=$TR($J(SHAA*60+$P(SHAA,":",2),4)," ",0)
 ..I '$G(%ARG("TIMESORT")) S @$$^W4MAIN("TMP")@(999999999_$J(N,9))=""
 ..I $G(%ARG("TIMESORT")) D
 ...I $$MIKUM S SL=$$PSL^W4HZMST(N) Q:'SL
 ...I $$MIKUM S @$$^W4MAIN("TMP")@(SL_"^"_DTTO_MN_"^"_$J(N,9))="" Q
 ...S @$$^W4MAIN("TMP")@(DTTO_MN_$J(N,9))=""
 ;
 ;;W "   T2="_$H
 ; 
 I $$REPTRH=3,$G(MEDT),$G(ADDT) F DT=MEDT:1:ADDT D
 .N HZ S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 ..Q:$$HZM^W4MSL(HZ)
 ..S @$$^W4MAIN("TMP")@(999999999_$J(HZ,9))=""
 ;
 K MPSL
 S N="" F  S N=$O(@$$^W4MAIN("TMP")@(N),DRC) Q:N=""  D
 .N HZ S HZ=$$HZ(N)
 .D VIB(N,HZ,$G(NOPC))
 ;;W "   T3="_$H
 Q
 ;
 ;
MIKUM(STAM) ; 
 Q $G(%ARG("MIKUMSL"))
 ;
HZ(N) ;
 N HZ S HZ=$TR($E(N,10,20)," ","")
 I $$MIKUM S HZ=$$SPA^%L1FRM($P(N,"^",3))
 Q HZ
 ;
CRVIB1 ;
 S FIRSTLINE=1
 N A,IND,N,MSDHZ,W4DLVORD
 ;;S ^LV("W4DLVORD-CRVIB1")=$G(NOPC)
 S IND="" F  S IND=$O(@$$^W4MAIN("VIB")@(IND),DRC) Q:IND=""  D
 .S N=$$HZ(IND)
 .S A=$G(@$$^W4GL("W4LINK")@(N))
 .S MSDHZ=$P(A,"~")
 .S W4DLVORD=N
 .D SHOWORD(MSDHZ,N,0)
 ;
 Q
 ;
 ;
VIB(FULLIND,N,NOPC) ;
 N A,MSDHZ,HZMH,HZ
 S HZMH=$$^W4HZMH(N)
 ;
 S A=$G(@$$^W4GL("W4LINK")@(N))
 ;
 S MSDHZ=$P(A,"~")
 I $$^W4MM S MSDHZ=$P(A,"~",5)
 ;
 I $$REPTRH=3,$$HZM^W4MSD(N) G VIBSHOW1
 I 'MSDHZ G VIB1
 ;
 I $G(MSD),MSDHZ'=MSD Q
 ;
 D D(1)
 I $G(%ARG("REST")),MSDHZ'=%ARG("REST") Q
 D D(2)
 ;
 I $G(%ARG("MSDR")),MSDHZ,'$G(^[$$^W3MAIN]W3MSDR(%ARG("MSDR"),MSDHZ)) Q
VIB1 ;
 D D(3)
 S W4DLVORD=N ;;N JB S JB=N
 N CODEHZ S CODEHZ=$$NMB^W4HZMST(N)
 ;
 I $G(MKBL),MKBL'=$$MKBL^W4HZMST(N) Q
 I $G(SLH),SLH'=$$PSL^W4HZMST(N) Q
 D D(4)
 S LKHR=$G(LKHR)
 ;
 I $G(LKH),'$D(@$$^W4GL("LKH")@(LKH)) D
 .N LK S LK=$O(@$$^W4GL("KLLKTH")@(LKH,""))
 .I LK,$D(@$$^W4GL("LKH")@(LK)) S LKH=LK
 ;
 I $G(LKH),$$^W4ISCDLK(LKH),CODEHZ'=$P($$SPA^%L1FRM(LKH)," ") Q
 D D(5)
 ;
 I $G(LKHR),$$^W4ISCDLK(LKHR),$G(CODEHZ),LKHR'=$G(@$$^W4GL("P1EZL")@(CODEHZ)) Q
 D D(6)
 ;
 I $G(SUGT),$$CODTS^W4HZMST(N)'=SUGT Q
 D D(7)
 ;
 S IR=$$IR^W4HZMST(N) I $$HZM^W4MSL(N),IR="" S IR="TAKEAWAY"
 I $L($G(%ARG("IR"))),$G(%ARG("IR"))'="ALL",IR'=$$INVH^%L1FRM(%ARG("IR")) Q
 D D(8)
 ;
 S CUSTOM=$G(CUSTOM)
 ;;I $L(CUSTOM),$TR(CUSTOM,"-","")'?1N.N,$G(NAME)="" S NAME=CUSTOM,CUSTOM=""
 I $L($G(NAME)),'$$SRCH^W1SRCH($$NAME^W4HZMST(N),NAME),'$$SRCH^W1SRCH($$MAZMIN^W4HZMST(N),NAME) Q
 D D(9)
 ;
 I $L($G(COMP)),'$$SRCH^W1SRCH($$COMP^W4HZMST(N),COMP) Q
 D D(10)
 ;
 I $L($G(TELB)),$TR(TELB," -","")'=$TR($$TELB^W4L(CODEHZ)," -",""),$TR(TELB," -","")'=$TR(CODEHZ," -","") Q
 D D(11)
 ;
 I $L($G(PELE)),$TR(PELE," -","")'=$TR($$PELE^W4L(CODEHZ)," -",""),$TR(PELE," -","")'=$TR(CODEHZ," -","") Q
 D D(12)
 ;
 I $G(MKR)?1N.N,MKR'=99,MKR'=$$MKRDLV^W4HZMST(N) Q
 I $G(MKR)=99,$$MKRDLV^W4HZMST(N)'="",$$MKRDLV^W4HZMST(N)'=99 Q
 D D(12.5)
 N TSHL S TSHL=$$TSHL^W4HZMST(N)
 I $G(MESUM),TSHL<MESUM Q
 D D(13)
 ;
 I $G(ADSUM),TSHL>ADSUM Q
 D D(14)
 ;
 N HZMLAKHZ S HZMLAKHZ=$$HZMLAK^W4HZMST(N) S:$E(HZMLAKHZ)="W" HZMLAKHZ=$E(HZMLAKHZ,2,10)
 I $G(HZMLAK)'="",HZMLAK'=HZMLAKHZ,HZMLAK'=+$$HRAED^W4HZMST(N),HZMLAK'=$$INVH^%L1FRM(HZMLAKHZ) Q
 D D(15)
 ;
 I $TR(CUSTOM,"-","")?1N.N,CUSTOM'=$$NMB^W4HZMST(N) Q
 I $L(CUSTOM),$TR(CUSTOM,"-","")'?1N.N,'$$SRCH^W1SRCH($$NAME^W4HZMST(N),CUSTOM),'$$SRCH^W1SRCH($$MAZMIN^W4HZMST(N),CUSTOM) Q
 ;
 I $G(NCA),'$$CMPR(N,NCA) Q
 D D(16)
 ;
 I $G(OPT)=1,$$SENDEDORD(N)!$$DELORD(N) D D(16.1) Q  ;-- WAITING
 ;
 I $G(%ARG("SUGTS")),%ARG("SUGTS")'=$$CODTS^W4HZMST(N) D D(16.5) Q
 ;
 I $$DISPATH,$$TAW,'$$TAKEAWAY^W4HZMST(N) Q
 I $$DISPATH,$$PIZUL(N) Q
 ;
 I '$$TAW,'$G(%ARG("SHOWTAW")),$$TAKEAWAY^W4HZMST(N) Q
 ;
 I $$KNDO="NSND",$$SENDEDORD(N) Q
 I $$KNDO="SND",'$$SENDEDORD(N) Q
 I $$KNDO="FTR",'$$FUTURE(N) Q
 I $$KNDO="DEL",'$$DELORD(N) Q
 I $$KNDO="TAW",'$$TAKEAWAY^W4HZMST(N) Q
 I $$KNDO="BID",'HZMH Q
 I $$KNDO="PD",$$NOSHUL(N) Q
 I $$KNDO="NPD",'$$NOSHUL(N) Q
 I $$KNDO="TBIDS",'HZMH Q
 ;
 I '$G(%ARG("DELETEDORDS")),$$DELORD(N),'$G(%ARG("NCA")) D D(19.5) Q
 ;
 I $G(%ARG("FUTUREORDS")),$$FUTURE(N),'$$DELORD(N),'HZMH G VIBSHOW
 ;
 ;;I $G(%ARG("SHOWTAW")),$$TAKEAWAY^W4HZMST(N),'$$DELORD(N),'HZMH,'$$DISPATH G VIBSHOW
 ;
 I $G(%ARG("DELETEDORDS")),$$DELORD(N) G VIBSHOW
 ;
 ;;I $G(%ARG("BIDS")),HZMH,'$$DELORD(N) G VIBSHOW
 ;
 I '$G(%ARG("SENDEDORDS")),'$G(%ARG("ALLORDS")),$$SENDEDORD(N),'$$DELORD(N),'HZMH D D(16.2) Q
 I '$G(%ARG("NOSENDEDORDS")),'$$SENDEDORD(N),'$$DELORD(N),'HZMH D D(16.3) Q
 
 D D(17)
 ;
 I $G(OPT)=2,'$$SENDEDORD(N)!$$DELORD(N) D D(18) Q  ; -- SUBMIT
 I $G(OPT)=3,'$$DELORD(N) D D(19) Q  ; -- DELETE
 ;
 D D(19.6)
 I $$SNDKTC,$$KINDORD="NOSENDED",$$SNDKTCORD(N) D D(19.8) Q
 ;
 I '$G(%ARG("NOPAIDORDS")),$$NOSHUL(N),'$$DELORD(N),'HZMH Q
 I '$G(%ARG("PAIDORDS")),'$$NOSHUL(N),'$$DELORD(N),'HZMH Q
 ;
 D D(21)
 ;
 N DATHZ S DATHZ=$$DTHZ(N)
 ;;W "N="_N_"  MEDT="_MEDT_" ADDT="_ADDT_" DATHZ="_DATHZ_" CODEHZ="_CODEHZ_"<br />",!
 I $G(MEDT),DATHZ<MEDT Q
 D D(23)
 ;
 I $G(ADDT),DATHZ>ADDT Q
 D D(24)
 ;
 I '$G(%ARG("FUTUREORDS")),$$FUTURE(N),'$$DELORD(N) Q
 ;
 D D(25)
 I '$G(%ARG("BIDS")),HZMH Q
 ;
 D D(26)
VIBSHOW ; 
 N DATHZ S DATHZ=$$DTHZ(N)
 I $G(MEDT),DATHZ<MEDT Q
 I $G(ADDT),DATHZ>ADDT Q
 N PSL
 D D(27)
 I $$MIKUM S PSL=+$P(FULLIND,"^") I $D(MPSL(PSL)) D D(28) Q
VIBSHOW1 ;
 D SHOWORD(MSDHZ,N,NOPC)
 ;
 N SHAA,MN S SHAA=$$SHAA^W4HZMST(N)
 S MN=10000+$TR($J(SHAA*60+$P(SHAA,":",2),4)," ",0)
 S @$$^W4MAIN("VIB")@(FULLIND)=""
 I $G(PSL) S MPSL(PSL)=""
 ;
 Q
 ;
SENDEDORD(HZ) ;
 I $$PSL^W4HZMST(HZ) Q 1
 I $$PIZUL(HZ) Q 1
 Q 0
 ;
DELORD(HZ) ;
 I $$DEL^W4DEL(HZ) Q 1
 I $$TSHL^W4HZMST(HZ)<0 Q 1
 ;;I $$DTHZ(HZ)<$$^W4DZ,'$$SENDEDORD(HZ),$$NOSHUL(HZ),'$$NIGHT^W4PRM Q 2
 I $D(@$$^W4ORD@(HZ))'=11 Q 3
 Q 0
 ;
FUTURE(N) ;
 N DATHZ S DATHZ=$$DTHZ(N)
 I DATHZ>$H Q 1
 Q 0 
 ;
SHAAGV(STAM)
 I '$$^W4SHAAZ Q 5
 Q $$SHAAZ^W4PRM
 ;
FAXORD(HZ) ;
 I $D(@$$^W3ORD(HZ)@(HZ,"F")) Q 1
 Q 0
 ;
HZMH(HZ) ;
 I $$^W3PRCOFR(HZ) Q 1
 Q 0
 ;
MOUSEOVER ;
 N PRMHZ S PRMHZ=N_"~"_$G(MEDT)_"~"_$G(ADDT)_"~"_$G(LKH)
 W " onMouseOver=""ChangeCursor(this)"" onClick=""ShowOrd('"_N_"','"_PRMHZ_"',1)""",!
 Q
 ;
 ;
SHOWORD(MSD,N,NOPC) ;
 ;;S ^LV("W4DLVORD-SHOWORD0",N)=$G(NOPC)
 N HZMH,PSL,MPSL S HZMH=$$^W4HZMH(N)
 D GL
 I $D(@GL@(N))<11 Q
 D D(29)
 S N=$TR(N," ","")
 ;
 ;;S ^LV("W4DLVORD-SHOWORD",N)=$G(NOPC)
 ;
 N DAT,SHAA,IR ;;,JB S JB=N
 S DAT=$$TRH^W4HZMST(N)
 S SHAA=$$SHAA^W4HZMST(N)
 S IR=$$IR^W4HZMST(N)
 N CMHD S CMHD=$$HRA2^W4HZMST(N)
 ; --------- ORDER NUMBER ---------
 ;
 D COMPTOT(N)
 ;
 I $G(NOPC) D  Q  ; -- PREPAIR BEG STROKA
 .D:$L(CMHD)
 ..I CMHD?1N.N1":10B".P Q
 ..I CMHD["dpnfd lehia" Q
 ..I CMHD[":10B" S CMHD=$P(CMHD,":10B",2,20)
 ..I $$^%L1DC($$TRH^W4HZMST(N),3)'=+$H Q
 ..N SHAA S SHAA=$$SHAA^W4HZMST(N)
 ..I $$DELORD(N) Q
 ..I SHAA*60+$P(SHAA,":",2)<($P($H,",",2)/60) Q
 ..N TXT S TXT=" "_N_" : "_$$H2U^%L1FRM(CMHD)_" ******"
 ..S TXTMRQ=TXTMRQ_TXT
 ;
 ;
 I FIRSTLINE,$L(TXTMRQ),$G(OPT) D  ; -- SHOW BEG STROKA
 .W "<tr><td colspan=""4"">"
 .W "<marquee scrolldelay=""120"" direction="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" style=""background-color:yellow;color:black;font-size:"_$$^W3FSZ(12)_";width:100%;"_$$FONTFM^W3CSS_";font-weight:bold;border:solid 1px brown"" >"
 .W TXTMRQ
 .W "</marquee>",!
 .W "</td>"
 .W "</tr>",!
 .S FIRSTLINE=0
 ;
 ;;W N,!
 ;----------------------------------- SHOW LINE ----------
 W "<tr" ; --- CHOICE LINE COLOR
 N FGCOLOR
 D BGCOLOR(N)
 W " id=""ord"_N_""""
 W " >"
  ;
  ;--- COLUMN 1 ( ORDER NUMBER + SIGN FOR DELIVERING )
  W "<td style=""text-align:center;font-size:"_$$^W3FSZ(14)
    I $G(%ARG("CUR"))=N W ";border:2px brown solid"
   W """ "
   W " id=""tdord"_N_""" "
   ;;W "  onClick=""OrdClick('"_N_"')"" onMouseUp=""ClrCook('"_N_"')"" "
   W ">"
   W "&nbsp;"_W4DLVORD_"&nbsp;"
   ;
   I $$DISPATH,'$$SENDEDORD(N),'$$DELORD(N),'HZMH D CHKSND(N)
   ;
   I $$SNDKTC,'$$SNDKTCORD(N),'$$DELORD(N) D CHKSND(N)
   ;
   I '$$DELORD(N),'$$MIKUM D
   .W "<br>",!
   .W "&nbsp;" D MSGTM(DAT,SHAA,IR,N)
   ;
   I $$MIKUM D
   .N PSL S PSL=$$PSL^W4HZMST(N) Q:'PSL
   .W "<BR><span style=""font-size:"_$$^W3FSZ(10)_";color:darkblue;font-weight:bold"" >"
   .W $$H2U^%L1FRM($G(@$$^W4GL("P1SL")@(PSL)))_"</span>"
   ;
  W "</td>",!
  ;
  ;---------------- COLUMN 2 - ORDER DETAILS
  W "<td "
  I $$NEW(N,MSD) W " style=""border:solid red 2px"""
  D MOUSEOVER
  W ">",! ;
   S %ARG("W4DLVORD")=W4DLVORD
   D ^W4ORDHD(W4DLVORD,$$SHORTSHOW)
  W "</td>",!
  ;
  ; ---------------- COLUMN 3 - TOTAL & PAYMENT KIND
  W "<td "
   I '$$DELORD(N) D
   .W "style=""text-align:center;font-size:"_$$^W3FSZ(14)_";color:red"
   .I $$NOSHUL(N) W ";background-color:pink"
   .I '$$NOSHUL(N) W ";background-color:white"
   .W """ "
  W " >",!
   ;
   W "&nbsp;"_$J($$TSHL^W4HZMST(N),2,2)_"&nbsp;<br />"
   ;
   N SHULS S SHULS=$$SHUL^W4HZMST(N)+$$SHULA^W4HZMST(N)
   N CODTS S CODTS=$$CODTS^W4HZMST(N)
   N ITRA S ITRA=$$ITRA^W4HZMST(N)
   ;
   I SHULS D
   .W "<span id=""paid"_N_""" style=""font-size:"_$$^W3FSZ(10)_";color:black"">"
   . W $$SHOWPAID(N)
   .W "</span>"
   .
   .I CODTS=4,$D(@$$^W4ORD@(N,"TB"))>9 S CODTS=7
   .
   .W "<br>"
   .W "<span style=""color:red;font-size:"_$$^W3FSZ(8)_""">"
   .D
   . N MZM,CA,ASR
   . S MZM=$$MZM^W4HZMST(N)
   . S CA=$$CA^W4HZMST(N)
   . S ASR=$$ASR^W4HZMST(N)
   . I MZM W $$^W3SHOWTS(1)_" "_$J(MZM,2,2)_"<br>"
   . I CA W $$^W3SHOWTS(3)_" "_$J(CA,2,2)_"<br>"
   . I ASR W $$^W3SHOWTS(4)_" "_$J(ASR,2,2)_"<br>"
   .W "</span>"
   .
   .I ITRA D
   ..W "<br>"
   ..N BGC,FGC S BGC="darkred",FGC="white"
   ..W "<span style=""background:"_BGC_";color:"_FGC_";font-size:"_$$^W3FSZ(11)_";font-weight:bold"" >"
   .. W "&nbsp;"_$$^%W1DICT("ITRA")_" "_$J($$ITRA^W4HZMST(N),2,2)_"&nbsp;"
   ..W "</span>"
   ;W "&nbsp;"_$$^W3SHOWTS($$CODTS^W4HZMST(N))
   ;
   I 'SHULS,CODTS<5,ITRA,'HZMH D
   .I '$G(%ARG("SGYOM")) D
   ..N BGC,FGC S BGC="darkred",FGC="white"
   ..I CODTS=4 S BGC="pink",FGC="black"
   ..W "<span style=""background:"_BGC_";color:"_FGC_";font-size:"_$$^W3FSZ(11)_";font-weight:bold"" >"
   ..N PAYMKIND S PAYMKIND=$$PAYMKIND^W4PAYBT(CODTS)
   ..IF PAYMKIND="" S PAYMKIND="PAYMINLOCAL"
   ..W "&nbsp;"_$$^%W1DICT(PAYMKIND)_"&nbsp;"
   ..W "</span>"
   . 
   .I $G(%ARG("SGYOM")),'$$DELORD(N) D
   .. W "<span id=""paid"_N_""" style=""color:black;font-size:"_$$^W3FSZ(10)_""">"
   .. W "&nbsp;<input id=""paycash"_N_""" type=""button"" value="""_$$^%W1DICT("PAYCASH")_""" "
   .. W " style=""font-size:"_$$^W3FSZ(16)_""" "
   .. W " onMouseUp=""PayCash('"_N_"')"" />"
   .. W "</span>",!
  W "</td>",!
  ;
  ; ---------------- COLUMN 4 - READY
  I '$$SGYOM,'$$SNDKTC,'$$REPTRH D
  .W "<td align=""center"" id=""ready"_N_""" "
  . I $$HESH^W4HZMST(N) W " style=""border:red 2px solid"" "
  .W ">"
  . W "<input id=""chkready"_N_""" type=""checkbox"" "
  . W " style=""display:none"" "
  . I $$READY(N) W "  checked=""checked"" "
  . W "  onClick=""ClickReady('"_N_"',this)"" />"
  . W "<label id =""lbready"_N_""" for=""chkready"_N_""">"
  .  N RZ S RZ=35
  .  I '$$READY(N) W "<img src=""w4chkboxn.png"" height="""_RZ_""" width="""_RZ_"px"">"
  .  I $$READY(N) W "<img src=""w4chkboxc.png"" height="""_RZ_""" width="""_RZ_"px"" >"
  . W "</label><br>"
  . W "<span id=""timeready"">"_$$TIMEREADY(N)_"</span>"
  . I 'HZMH,'$$DELORD(N) D
  .. D PRINTDOC
  .I $$I^W4PIZUL(N) D
  .. W "<span style=""color:brown;font-weight:bold"">"_$$^%W1DICT("PIZULOF")_"<BR>"_$$I^W4PIZUL(N)_"</span>"
  .W "</td>",!
  ;
  ; ---------------- COLUMN 5 - SENDED TIME
  W "<td dir=""LTR"" style=""text-align:center;font-weight:bold;font-size:"_$$^W3FSZ
   I $$DELORD(N) W ";background-color:black;color:red"
   I +$$DTHZ(N)=+$H,'$$SENDEDORD(N) D
   . W ";background-color:pink"
  W """>"
  ;
  I '$$SNDKTC D
  .I '$$SENDEDORD(N),'$$DELORD(N) D
  ..S ZMANS=$S($$TAKEAWAY^W4HZMST(N):$$^%W1DICT("TAKEAWAY!"),1:$$^%W1DICT("WAITING"))
  .;
  .I $$SENDEDORD(N) D
  ..I $$PIZUL(N) S ZMANS=$$^%W1DICT("PIZUL") D  Q
  ...N HZ S HZ="" F  S HZ=$O(@$$^W4GL("W4PIZUL")@(N,HZ)) Q:HZ=""  I HZ D
  ....S ZMANS=ZMANS_"<br><span style=""color:brown;font-size:"_$$^W3FSZ(10)_""">"_HZ_"</span>"
  ..N PSL S PSL=$$PSL^W4HZMST(N) Q:'PSL
  ..S ZMANS=$$ZMANS^W4HZMST(N)_"<br>"
  ..S ZMANS=ZMANS_"<span style=""font-size:"_$$^W3FSZ(10)_";color:darkblue"" >"
  ..S ZMANS=ZMANS_$$H2U^%L1FRM($G(@$$^W4GL("P1SL")@(PSL)))_"</span>"
  ;
  I $$SNDKTC D
  .I '$$SNDKTCORD(N),'$$DELORD(N) D
  ..S ZMANS=$$^%W1DICT("WAITING")
  .;
  .I $$SNDKTCORD(N) D
  ..S ZMANS=$G(@$$^W4ORD@(N,"SNDKTC")) Q:'ZMANS
  ..S ZMANS=$ZD(ZMANS,"24:60")
  ;
  I '$$DELORD(N) W ZMANS
  ;
  I $$DELORD(N) D  Q
  .W "&nbsp;"
  .D
  ..I $$DELORD(N)=2 W $$^%W1DICT("DATEOVER") Q
  ..W $$^%W1DICT("ORDERDELETEBY",$P($G(@$$^W4GL("W4LINK")@(N)),"~",5))
  ;
  W "</td>",!
  ;
  W "</tr>",!
 Q
 ;
 ;
CHKSND(N) ;
 W "<input id=""chk"_N_""" type=""checkbox"" "
  W "  onClick=""ChkClick('"_N_"')"" style=""display:none"" "
 W "/>"
 W "<label id=""lbsnd"_N_""" for=""chk"_N_""" >"
  W "<img src=""w4chkboxn.png"" />"
 W "</label>"
 Q
 ;
NEW(HZ,MSD) ;
 I $G(HZ)="" Q 0
 N LKH S LKH=$$NMB^W4HZMST(HZ)
 I $G(LKH)="" Q 0
 I $G(MSD)="" Q 0
 I $O(@$$^W4GL("W4LINKI")@(LKH,MSD,HZ),-1)="" Q 1
 Q 0
 ;
MSGTM(DAT,SHAA,IR,ORD) ;
 N PER S PER=$$PERIOD(DAT,SHAA,IR)
 I PER=0,'$$SENDEDORD(ORD) W "<span style=""color:red"">"_$$^%W1DICT("NOW!")_"</span>"
 I PER=1 W $$^%W1DICT("TODAY")
 I PER=-1 Q
 I PER=2 W $$^%W1DICT("FUTURE")
 Q
 ;
PERIOD(DAT,SHAA,IR)
 N TVAH
 S TVAH=$$THZ^W3TIME(IR)
 I 'TVAH S TVAH=60
 I $$^%L1DC(DAT,3)=+$H,$$MIN(SHAA)-($P($H,",",2)\60)<TVAH Q 0
 I $$^%L1DC(DAT,3)=+$H,$$MIN(SHAA)-($P($H,",",2)\60)>TVAH Q 1
 I $$^%L1DC(DAT,3)<+$H Q -1
 I $$^%L1DC(DAT,3)>+$H Q 2
 Q ""
 ;
MIN(SHAA) ;
 Q $P(SHAA,":")*60+$P(SHAA,":",2)
 ;
 ;
SELNAME(GR) ;
 K ^[$$^W3MAIN]TMP(JB)
 ;
 D SEDER(GR)
 N NXT S NXT=$O(^[$$^W3MAIN]TMP(JB,""))
 I NXT="" Q
 N PR1 S PR1=0
 S NXT=$O(^[$$^W3MAIN]TMP(JB,NXT))
 I NXT="" S PR1=1
 ;
 W "<select id=""nmid"""
 I $D(W3BOR) W " onChange=""ChangeRest()"""
 W ">",!
 I 'PR1 D
 .W "<option value=""ALL"""
 .I '$G(%ARG("MSD")) W " selected=""selected"""
 .W ">"_$$^%W1DICT("ALL")_"</option>",!
 N N S N="" F  S N=$O(^[$$^W3MAIN]TMP(JB,N)) Q:N=""  D
 .D SELNAME1(N,^(N))
 W "</select>",!
 K ^[$$^W3MAIN]TMP(JB)
 Q
 ;
SELNAME1(INVMSD,MSD) ;
 Q:$G(INVMSD)=""
 N VL S VL=$$H2U^%L1FRM($$INV^%L1FRM(INVMSD))
 W "<option value="""_MSD_""""
 I $G(%ARG("MSD")),MSD=%ARG("MSD") W " selected=""selected"""
 W ">"
 W MSD_" "_VL
 W "</option>",!
 Q
 ;
SEDER(GR) ;
 K ^[$$^W3MAIN]TMP(JB)
 N N,NS D
 .S N="" F NS=1:1 S N=$O(^[$$^W3MAIN]W3MSDR(GR,N)) Q:N=""  D
 ..I $G(^(N)) D CRTMP(N)
 Q
 ;
DTHZ(ORD) ;
 N DTHZ S DTHZ=$$^%L1DC($$TRH^W4HZMST(ORD),3)
 N SHAA S SHAA=$$SHAA^W4HZMST(ORD)
 I '$$NIGHT^W4PRM,SHAA<$$SHAAGV S DTHZ=DTHZ-1
 ;
 I $G(%ARG("GLLINK"))="W4LINKDR" D
 .S DTHZ=$$^%L1DC($P($$DATCB^W4HZMST(ORD),"  "),3)
 .I '$$NIGHT^W4PRM,SHAA<$$SHAAGV S DTHZ=DTHZ-1
 .S SHAA=$P($$DATCB^W4HZMST(ORD),"  ",2)
 ;
 I DTHZ Q DTHZ
 Q $$^W4DZ
 ;
 ;
CRTMP(MSD) ;
 N INV,NM
 S NM=$G(^[$$^W3MAIN]W3MSD(MSD))
 S INV=$$INV^%L1FRM(NM) Q:INV=""
 S ^[$$^W3MAIN]TMP(JB,INV)=MSD
 Q
 ;
STAT(KOT,VL,PR)
 I 'VL W "<td width=""2%"">&nbsp;</td>" Q
 ;
 W "<td style="""_$$FONTFM^W3CSS_";width:16%;color:"_$S($G(PR):"black",1:"gray")_";font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
 W $$^%W1DICT(KOT)_" : "
 W "&nbsp;<span style="""_$$FONTFM^W3CSS_";color:red;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
 W VL_"</span></td>"
 Q
 ;
D(C) ;
 S ^D(N)=C
 ;;W "N="_N_"  C="_C_" "_$H_"   ",!
 Q
 ;
INIT ;
 K ^D
 D KILL^%W3DEB("W4DLVORD")
 D KILL^%W1PRM("PSL")
 S MSD=$$GETP^%W1PRM("MSD")
 D ^%W1ARG
 I $G(%ARG("MSDR")) K MSD
 S MKBL=$G(MKBL)
 I $$MY S MKBL=$G(%ARG("MY"))
 I $$DISPATH D PUT^%W1PRM("DISPATH",$$DISPATH)
 I $$SNDKTC D PUT^%W1PRM("SNDKTC",$$SNDKTC) D KILL^%W1PRM("DISPATH")
 D ^W4IN ; --> P1DZ
 ;
 I $G(%ARG("MEDAT")) S MEDT=$$^%L1DC(%ARG("MEDAT"),3)
 I $G(%ARG("ADDAT")) S ADDT=$$^%L1DC(%ARG("ADDAT"),3)
 ;
 I '$G(MEDT) S MEDT=P1DZ I $$DISPATH!$$SNDKTC S MEDT=P1DZ-60
 I '$G(ADDT) S ADDT=P1DZ+180
 ;
 D PUT^%W3DEB("W4DLVORD","OPT=OPT & MEDT=MEDT & ADDT=ADDT & MSD=MSD & CODE=CODE & LKHR=LKHR & ARG=[%ARG")
 ;
 S W4DLVORD("JB")=JB
 ;
 S GL=$$^W4ORD
 ;
 I $G(%REM) D PUT^%W1PRM("REM",%REM)
 S PRMDB=0
 N N S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  I $$PRINTIG^W3PRMDP(N)[">" S PRMDB=1 Q
 ;
 I $G(%ARG("KNDO"))="DEL" S %ARG("DELETEDORDS")=1
 Q
 ;
KOT ;
 W "<table width=""100%"" border=""0"" dir="""_$$^%W1DIR_""">",!
  W "<tr>"
   W "<td width=""6%""><b>"_$$^%W1DICT("TOTAL")_"</b></td>",!
   D STAT("ORDERQN",SHZ,1)
   D STAT("NEWCLIENTS",SNEW,1)
   D STAT("WAITING",SNOSBM,1)
   D STAT("NOSENDED",SNOSHUD,1)
   D STAT("NOPAID",SNOSHUL,1)
   D STAT("NODLV",SNODLV,1)
   D STAT("TOPAY",$J($G(SPAY),2,2),1)
  W "</tr>",!
 W "</table>",!
 Q
 ;
KOTTB ;
 W "<tr>",!
 W "<th width=""8%"">"_$$^%W1DICT("ORDERNUMBER")_"</th>"
 W "<th width=""70%"">"_$$^%W1DICT("CUSTOMERDETAILS")_"</th>"
 W "<th width=""8%"">"_$$^%W1DICT("TOTAL")_"</th>"
 I $G(OPT) D
 .I '$$SGYOM,'$$SNDKTC,'$$REPTRH D
 ..W "<th width=""8%"">"_$$^%W1DICT("READY?")_"</th>"
 .W "<th width=""10%"">"_$$^%W1DICT("SENDEDTIME")_"</th>"
 W "</tr>",!
 Q
 ;
TOT ;
 W "<tr"
 W " style=""font-size:"_$$^W3FSZ(20)_";background-color:yellow"""
 W ">"
  W "<td>&nbsp;"
  W $$^%W1DICT("TOTAL")
  W "</td>",!
  ;
  W "<td>",!
   W "<table width=""100%"">"
    W "<tr style=""font-size:"_$$^W3FSZ(20)_""">",!
     W "<td width=""50%"" style=""color:red"">",!
      W "&nbsp;&nbsp;"_$$^%W1DICT("ORDERQN")_"&nbsp;:&nbsp;"_$G(SHZ)
     W "</td>",!
     W "<td style=""text-align:center"" >"
      W "<span style='color:red;font-size:"_$$^W3FSZ(14)_"'>"_$$^%W1DICT("DISCOUNTS")_"&nbsp;:&nbsp;"_$J(SHNH,2,2)_"</span>"_$$NBSP^%L1FRM(5)
      W "<span style='color:green;font-size:"_$$^W3FSZ(14)_"'>"_$$^%W1DICT("DLVPAY")_"&nbsp;:&nbsp;"_$J(SDMS,2,2)_"</span>"
     W "</td>",!
    W "</tr>"
   W "</table>"
  W "</td>",!
  ;
  W "<td style=""color:red"" colspan=""3"">",!
   W "&nbsp;"_$J($G(SPAY),2,2)_"&nbsp;"
  W "</td>",!
  ;
 W "</tr>",!
 ;
 ;
 I $G(SNEW),'$$REPTRH D
 .W "<tr"
 .W " style=""font-size:"_$$^W3FSZ(16)_";background-color:#fafad2"""
 .W "><td>&nbsp;"
 .W $$^%W1DICT("NEWCLIENTS")
 .W "</td>",!
 .W "<td style=""color:brown"">",!
 .W "<table width=""100%""><tr style=""font-size:"_$$^W3FSZ(16)_""">",!
 .W "<td width=""50%"">",!
 .W "&nbsp;&nbsp;"_$$^%W1DICT("ORDERQN")_"&nbsp;:&nbsp;"_SNEW
 .W "</td><td style='text-align:center;color:red;font-size:"_$$^W3FSZ(14)_"'>"
 .W $$^%W1DICT("DISCOUNTS")_"&nbsp;:&nbsp;"_$J(SNEWHN,2,2)
 .W "</td>",!
 .W "<td style='text-align:center;font-size:"_$$^W3FSZ(14)_"'>"
 .W $$^%W1DICT("DLVPAY")_"&nbsp;:&nbsp;"_$J(SNEWDM,2,2)
 .W "</td>",!
 .W "</tr></table></td>",!
 .W "<td style=""color:brown"" colspan=""2"">",!
 .W "&nbsp;"_$J(SNEWPAY,2,2)_"&nbsp;"
 .W "</td>",!
 .W "</tr>",!
 ;
 I $O(SMSD($O(SMSD(""))))'="" N RST S RST="" F  S RST=$O(SMSD(RST)) Q:RST=""  D
 .W "<tr"
 .W " style=""font-size:"_$$^W3FSZ(16)_";background-color:white;color:green"""
 .W "><td>&nbsp;"
 .W $$NAME^W3MSD(RST)
 .W "</td>",!
 .W "<td>",!
 .W "<table width=""100%""><tr style=""font-size:"_$$^W3FSZ(16)_";color:green"">",!
 .W "<td width=""50%"">",!
 .W "&nbsp;&nbsp;"_$$^%W1DICT("ORDERQN")_"&nbsp;:&nbsp;"_$G(SMSD(RST,"Q"))
 .W "</td><td style='text-align:center'>"
 .W $$^%W1DICT("DLVPAY")_"&nbsp;:&nbsp;"_$J($G(SMSD(RST,"D")),2,2)
 .W "</td>",!
 .W "</tr></table></td>",!
 .W "<td colspan=""2"">",!
 .W "&nbsp;"_$J($G(SMSD(RST,"S")),2,2)_"&nbsp;"
 .W "</td>",!
 .W "</tr>",!
 ;
 I '$$REPTRH N SUGT S SUGT="" F  S SUGT=$O(SCODTS(SUGT)) Q:SUGT=""  D
 .W "<tr"
 .W " style=""font-size:"_$$^W3FSZ(16)_";background-color:lightblue;color:darkblue"""
 .W ">"
 .W " <td>&nbsp;"
 .W $$^W3SHOWTS(SUGT)
 .W " </td>",!
 .W " <td>",!
 .W "  <table width=""100%"">"
 .W "   <tr style=""font-size:"_$$^W3FSZ(16)_";color:darkblue"">",!
 .W "    <td width=""50%"">",!
 .W "       &nbsp;&nbsp;"_$$^%W1DICT("ORDERQN")_"&nbsp;:&nbsp;"_$G(SCODTS(SUGT,"Q"))
 .W "    </td>",!
 .W "    <td style='text-align:center'>"
 .W "    </td>",!
 .W "   </tr>",!
 .W "  </table>",!
 .W " </td>",!
 .W " <td colspan=""2"">",!
 .W "  &nbsp;"_$J($G(SCODTS(SUGT,"S")),2,2)_"&nbsp;"
 .W " </td>",!
 .W "</tr>",!
 ;
 N MKR I '$$REPTRH S MKR="" F  S MKR=$O(SMKR(MKR)) Q:MKR=""  D
 .W "<tr"
 .W " style=""font-size:"_$$^W3FSZ(16)_";background-color:orange;color:darkbrown"""
 .W ">"
 .W " <td>&nbsp;"
 .W $$^W3MKR(MKR)
 .W " </td>",!
 .W " <td>",!
 .W "  <table width=""100%"">"
 .W "   <tr style=""font-size:"_$$^W3FSZ(16)_";color:darkbrown"">",!
 .W "    <td width=""50%"">",!
 .W "       &nbsp;&nbsp;"_$$^%W1DICT("ORDERQN")_"&nbsp;:&nbsp;"_$G(SMKR(MKR,"Q"))
 .W "    </td>",!
 .W "    <td style='text-align:center'>"
 .W "    </td>",!
 .W "   </tr>",!
 .W "  </table>",!
 .W " </td>",!
 .W " <td colspan=""2"">",!
 .W "  &nbsp;"_$J($G(SMKR(MKR,"S")),2,2)_"&nbsp;"
 .W " </td>",!
 .W "</tr>",!
EN ;
 Q
 ;
 ;
BUTTONS ;
 W "<table id=""TblBut""><tr>",!
 I '$$DISPATH,'$$SNDKTC D
 .W " <td>" D BUTTON("rbtprint",$$^%W1DICT("PRINTORDERLIST"),"Print('"_OPT_"','"_$G(MEDT)_"','"_$G(ADDT)_"','"_$G(CODE)_"')","font-size:"_$$^W3FSZ(16)) W "</td>",!
 ;
 D BACK
 W "</tr></table>",!
 Q
 ;
BACK ;
 W " <td "
 I $D(BACKALIGN) W BACKALIGN
 W ">"
  D BUTTON("rbtback",$$^%W1DICT("BACK"),"Back('"_MSD_"')","color:red;font-size:"_$$^W3FSZ(16))
 W "</td>",!
 Q
 ;
GL S GL=$$^W4ORD
 Q
 ;
DISPATH(STAM) ;
 Q $G(%ARG("DISPATH"))
 ;
SNDKTC(STAM) ;
 I $G(%ARG("SNDKTC")) Q 1
 I $$GETP^%W1PRM("SNDKTC") Q 1
 Q 0
 ;
SNDKTCORD(HZM) ;
 N OK S OK=1
 N I S I="" F  S I=$O(@$$^W4ORD@(HZM,I)) Q:I=""  I I D  Q:'OK
 .I $G(^(I))'["\@@" S OK=0
 Q OK
 ;
TAW(STAM) ;
 Q $G(%ARG("TAW"))
 ;
COMPTOT(N) ;
  N TS S TS=$$TSHL^W4HZMST(N)
  N DMS S DMS=$$DMSH^W4HZMST(N)
  N HNH S HNH=$$HNH^W4HZMST(N)
  ;
  S SPAY=$G(SPAY)+TS
  S SDMS=SDMS+DMS
  S SHNH=SHNH+HNH
  I '$$^W4PIZUL(N) S SHZ=SHZ+1
  ;
  I $$DELORD(N) S SDEL=SDEL+1
  I $$SENDEDORD(N) S SSBM=SSBM+1
  ;
  I '$$SENDEDORD(N),'$$DELORD(N) D
  .S SNOSBM=SNOSBM+1
  ;
  I $$NOSHUL(N) S SNOSHUL=SNOSHUL+1
  ;
  I '$$SEND2CUST(N) S SNODLV=SNODLV+1
  ;
  D
  .N CODTS,SUM,ITRA,MZM,CHK,CA,ASR
  .S CODTS=$$CODTS^W4HZMST(N)
  .S SUM=TS
  .I CODTS<2 S CODTS=1
  .S ITRA=$$ITRA^W4HZMST(N)
  .S MZM=$$MZM^W4HZMST(N)
  .S CHK=$$CHK^W4HZMST(N)
  .S CA=$$CA^W4HZMST(N)
  .S ASR=$$ASR^W4HZMST(N)
  .S SCODTS(1,"S")=$G(SCODTS(1,"S"))+ITRA
  .I MZM S SCODTS(1,"S")=$G(SCODTS(1,"S"))+MZM
  .I CHK S SCODTS(2,"S")=$G(SCODTS(2,"S"))+CHK
  .I CA S SCODTS(3,"S")=$G(SCODTS(3,"S"))+CA
  .I ASR S SCODTS(4,"S")=$G(SCODTS(4,"S"))+ASR
  .S SCODTS(CODTS,"Q")=$G(SCODTS(CODTS,"Q"))+1
  ;
  D
  .N RST S RST=$P($G(@$$GLLINK@(N)),"~") Q:'RST
  .S SMSD(RST,"Q")=$G(SMSD(RST,"Q"))+1
  .S SMSD(RST,"S")=$G(SMSD(RST,"S"))+TS
  .S SMSD(RST,"D")=$G(SMSD(RST,"D"))+DMS
  .S SMSD(RST,"HN")=$G(SMSD(RST,"HN"))+$G(HNH)
  ;
  I $G(MSD),$$NEW(N,MSD) D
  .S SNEW=SNEW+1
  .S SNEWPAY=SNEWPAY+TS
  .S SNEWDM=SNEWDM+$$DMSH^W4HZMST(N)
  .S SNEWHN=SNEWHN+$$HNH^W4HZMST(N)
  ;
  N MKR S MKR=$$MKRDLV^W4HZMST(N)
  I MKR="" S MKR=99
  S SMKR(MKR,"Q")=$G(SMKR(MKR,"Q"))+1
  S SMKR(MKR,"S")=$G(SMKR(MKR,"S"))+TS
  Q
  ;
SEND2CUST(ORD) ;
 I $$PSL^W4HZMST(ORD) Q 1
 Q 0
 ;
NOSHUL(ORD) ;
 I $$TSHL^W4HZMST(ORD)>($$SHUL^W4HZMST(ORD)+$$SHULA^W4HZMST(ORD)) Q 1
 Q 0
 ;
SHOW4COPY(STAM) ;
 Q +$G(%ARG("SHOW4COPY"))
 ;
DIVPSL ;
 W "<div dir="""_$$^%W1DIR_""">",!
 W " <table border=""0"">",!
 ;
 W "  <tr>",!
  I $G(%ARG("MKBL")) D PSLRCV
  ;
  I $$DISPATH D
  .D PSLCHOICE
  ;
  I $$SNDKTC D
  .D TDSP
  .D PSLSBM
  .W "<td>"
  . D BUTTON("misc",$$^%W1DICT("MISC"),"Misc()","color:brown;font-size:"_$$^W3FSZ(16))
  .W "</td>",!
 ;
 W "  </tr>",!
 ;
 W "<tr>"
  D PSLRADIO
  I $$DISPATH D PSLSHOW W "</tr></table>",! Q
  ;
 I $$1024^W4WDSCR D
 . D TDSP
 . D PSLSHOW
 . N BACKALIGN S BACKALIGN=$$INV^%W1ALIGN 
 . D BACK
 .W "</tr>",!
 .
 .W "<tr>"
 . D ORDSOURCE
 . D PAYMKIND
 ;
 I '$$1024^W4WDSCR D
 .D TDSP
 ;
 W "<td "
  I $$1024^W4WDSCR W " colspan=""2"" "
 W ">"_$$^%W1DICT("ORDER")_$$REVAH
  W "<input type=""text"" id=""ordernmb"" size=""10"" maxlength=""12"" onClick=""this.select()"" "
   W $$ONCHANGE
  W "/>"
 W "</td>"
 ;
 W "<td "
  I $$1024^W4WDSCR W " colspan=""2"" "
 W ">"_$$^%W1DICT("AUTHNO")_$$REVAH
  W "<input type=""text"" value="""_$$HB($G(%ARG("HZMLAK")))_""" "
   W "id=""hzmlak"" size=""10"" maxlength=""12"" onClick=""this.select()"" "
   W $$ONCHANGE
  W "/>",!
 W "</td>"
 ;
 W "<td "
  I $$1024^W4WDSCR W " colspan=""3"" align=""center"" "
 W ">"_$$^%W1DICT("CUSTOMNUMBERORNAME")_$$REVAH
  D
  .N CUST S CUST=$$INVH^%L1FRM($G(%ARG("CUSTOM")))
  .W "<input type=""text"" id=""custom"" size=""10"" "
  .D 
  .. I $G(%ARG("CUSTOM"))'="" W " value="""_$$HB($G(%ARG("CUSTOM")))_""" " Q
  .. I $G(%ARG("LKH"))'="" W " value="""_$G(%ARG("LKH"))_""" " Q
  .. I $G(%ARG("COMP"))'="" W " value="""_$$HB($G(%ARG("COMP")))_""" " Q
  .. I $G(%ARG("NAME"))'="" W " value="""_$$HB($G(%ARG("NAME")))_""" " Q
  . W " maxlength=""12"" "
  .W $$ONCHANGE
  .W "/>",!
 W "</td>"
 ;
 I '$$DISPATH,'$$1024^W4WDSCR D
 .D PSLSHOW
 .I $$DISPATH W "<td>&nbsp;</td>",!
 .N BACKALIGN S BACKALIGN=$$INV^%W1ALIGN 
 .D BACK
 W "</tr>",!
 ;
 I '$$DISPATH D
 .W "<tr>"
 . D PSLCHK
 .W "</tr>",!
 ;
 ;
 W "</table>",!
 Q
 ;
 ;
HB(PRM) 
 I $G(PRM)="" Q ""
 S PRM=$$INVH^%L1FRM(PRM)
 Q $$H2U^%L1FRM(PRM)
 ;
FNDMISCBUT ;
 W "<td>"
  ;;D ROUNDBUT^%W1JS("findord",$$^%W1DICT("FINDORDER"),"FindOrder()","color:blue;font-size:"_$$^W3FSZ(16),"wh29,29")
  D BUTTON("findord",$$^%W1DICT("FINDORDER"),"FindOrder()","color:blue;font-size:"_$$^W3FSZ(16))
 W "</td>",!
 ;
 W "<td>"
  ;;D ROUNDBUT^%W1JS("misc",$$^%W1DICT("MISC"),"Misc()","color:brown;font-size:"_$$^W3FSZ(16),"wh29,29")
  D BUTTON("misc",$$^%W1DICT("MISC"),"Misc()","color:brown;font-size:"_$$^W3FSZ(16))
 W "</td>",!
 Q
 ;
PSLRCV ;
 W "<td style=""color:darkblue"" "_$$^%W1ALIGN_" >"
 W " <b>"_$$^%W1DICT("RECEIVER")_" : "_$$H2U^%L1FRM($$^W4NAME(%ARG("MKBL")))_"</b>"
 W "</td>",!
 W "<td width=""20%"">&nbsp;</td>"
 Q
 ;
PSLCHOICE ;
 I $$TAW D TDSP G PSLCH1
 ;
 W "<td>",!
 W " <select id=""psl"" onChange=""ChangePsl()"" style=""font-size:"_$$^W3FSZ(14)_""">",!
 W "  <option value=""0"">"_$$^%W1DICT("CHOICECOURIER")_"</option>",!
 N VRMSL S VRMSL=$$^W4MAIN("VRMSL") K @VRMSL
 ;
 N N,K S N="",K=0 F  S N=$O(@$$^W4GL("P1SL")@(N)) Q:N=""  I N<9999 D
 .N NM S NM=$G(^(N))
 .S @VRMSL@($$^W4ABCIND(N,NM))=N
 .S K=K+1
 ;
 N IND S IND="" F  S IND=$O(@VRMSL@(IND)) Q:IND=""  D
 .N N S N=$G(^(IND)) Q:N=""
 .N A S A=$G(@$$^W4GL("P1SL")@(N))
 .I $$NOPRES(N) Q
 .W " <option value="""_N_""" ",!
 .I K=1 W " selected=""selected"" "
 .W ">"
 . W $$H2U^%L1FRM(A)
 .W " </option>",!
 ;
 W " </select>",!
 W "</td>"
 ;
PSLCH1 ;
 D PSLSBM
 ;
 I $$DISPATH D
 .N BACKALIGN S BACKALIGN=$$INV^%W1ALIGN 
 .D TDSP,TDSP
 .D FULLSHOWRADIO
 .W "<td colspan="""_(6-$$1024^W4WDSCR)_""">&nbsp;</td>"
 .D BACK
 Q
 ;
 ;
PSLCHK ;
 D
 .I '$$1024^W4WDSCR D
 ..D ORDSOURCE
 ..;
 ..D PAYMKIND
 .;
 .D SHOWSNDORNOORDERS
 .;
 .D TDSP
 .;
 .I '$$SNDKTC D
 ..D SHOWPAIDORNOORDERS 
 ..
 ..D TDSP
 ..
 ..D SHOWDELORDERS
 ..
 ..D SHOWFUTORDERS
 ..
 ..D SHOWBIDORDERS
 ..
 ..I '$$DISPATH D SHOWTAW
 ;
 W "<td>&nbsp;</td>",!
 Q
 ;
 ;
ORDSOURCE ;
 W "<td>"
  W $$^%W1DICT("ORDERSOURCE")_$$REVAH
  W "<select id=""mkr"" "_$$ONCHANGE
   I $$KNDO="BIDTB" W " disabled=""disabled"" "
  W ">",!
   D
   .W "<option value=""ALL"" "
   .I $G(%ARG("MKR"))="ALL"!($G(%ARG("MKR"))="") W " selected=""selected"" "
   .W ">"_$$^%W1DICT("ALL")_"</option>",!
   .
   .N N S N="" F  S N=$O(^[$$^W3MAIN]W3MKR(N)) Q:N=""  D
   ..N A S A=$G(^(N)) 
   ..W "<option value="""_N_""" "
   ..I $G(%ARG("MKR"))=N W " selected=""selected"" "
   ..W ">"_$$H2U^%L1FRM(A)_"</option>",!
  W "</select>",!
 W "</td>"
 Q
 ;
PAYMKIND ;
 W "<td>"
  W $$^%W1DICT("PAYMENTKIND")_$$REVAH
  W "<select id=""paymkind"" "
   W $$ONCHANGE
  W ">",! 
   D
   .W "<option value=""ALL"" >"_$$^%W1DICT("ALL")_"</option>",!
   .N N S N="" F  S N=$O(@$$^W4GL("W3SUGTS")@(N)) Q:N=""  D
   ..N A S A=$G(^(N)) 
   ..W "<option value="""_N_""" "
   ..I $G(%ARG("SUGTS"))=N W " selected=""selected"" "
   ..W ">"_$$H2U^%L1FRM(A)_"</option>",!
  W "</select>",!
 W "</td>"
 Q
 ;
SHOWSNDORNOORDERS ;
 W "<td>"
  W $$^%W1DICT("SHOWNOSENDEDORDS")_"&nbsp;"
  W "<input type=""checkbox"" id=""nosendedords"" "
  I $G(%ARG("NOSENDEDORDS")) W " checked=""checked"" "
  I $$KNDO="SND" W " disabled=""disabled"" "
  W $$ONCHANGE
  W " />"
  ;
  D SPACE
  W $$^%W1DICT("SHOWSENDEDORDS")_"&nbsp;"
  W "<input type=""checkbox"" id=""sendedords"" "
  I $G(%ARG("SENDEDORDS")) W " checked=""checked"" "
  I $$KNDO="NSND" W " disabled=""disabled"" "
   W $$ONCHANGE
  W " />"
 W "</td>"
 Q
 ;
SHOWPAIDORNOORDERS ;
 W "<td>"
  W $$^%W1DICT("SHOWNOPAIDORDS")_"&nbsp;"
  W "<input type=""checkbox"" id=""nopaidords"" "
  I $G(%ARG("NOPAIDORDS")) W " checked=""checked"" "
  I $$KNDO="PD" W " disabled=""disabled"" "
  W $$ONCHANGE
  W " />"
  ;
  I '$$1024^W4WDSCR D SPACE
  I $$1024^W4WDSCR W "</td><td>"
  ;
  W $$^%W1DICT("SHOWPAIDORDS")_"&nbsp;"
  W "<input type=""checkbox"" id=""paidords"" "
  I $G(%ARG("PAIDORDS")) W " checked=""checked"" "
  I $$KNDO="NPD"!($$KNDO="BID") W " disabled=""disabled"" "
  W $$ONCHANGE
  W " />"
 W "</td>"
 Q
 ;
SHOWDELORDERS ;
 W "<td>" 
  W $$^%W1DICT("SHOWDELETEDORDS")_"&nbsp;"
  W "<input type=""checkbox"" id=""deletedords"" "
  I $G(%ARG("DELETEDORDS")) W " checked=""checked"" "
  W $$ONCHANGE
  W " />"
 W "</td>"
 Q
 ;
SHOWFUTORDERS ;
 W "<td>" 
 W $$^%W1DICT("SHOWFUTUREORDS")_"&nbsp;"
 W "<input type=""checkbox"" id=""futureords"" "
 I $G(%ARG("FUTUREORDS")) W " checked=""checked"" "
  W $$ONCHANGE
 W " />"
 W "</td>"
 Q
 ;
SHOWTAW ;
 W "<td>" 
 W $$^%W1DICT("SHOWTAW")_"&nbsp;"
 W "<input type=""checkbox"" id=""showtaw"" "
 I $G(%ARG("SHOWTAW")) W " checked=""checked"" "
 W $$ONCHANGE
 W " />"
 W "</td>"
 Q
 ;
SHOWBIDORDERS ;
 W "<td>" 
 W $$^%W1DICT("SHOWBIDS")_"&nbsp;"
 W "<input type=""checkbox"" id=""bids"" "
 I $G(%ARG("BIDS")) W " checked=""checked"" "
 W $$ONCHANGE
 W " />"
 W "</td>"
 Q
 .
PSLRADIO ;
  I '$$DISPATH D
  .W "<td>"
  . D KINDORDS
  .W "</td>",!
  ;
  I $$DISPATH D
  .W "<td colspan=""2"" >"
  . W $$^%W1DICT("SHOWALLORDS")
  . W "<input type=""radio"" name=""kindsort"" "
  .  I $G(%ARG("ALLORDS")) W " checked=""checked"" "
  .  W $$ONCHANGE
  . W " />"
  . D SPACE
  . W $$^%W1DICT("SHOWNOTDLVORDS")
  . W "<input type=""radio"" name=""kindsort"" "
  .  I '$G(%ARG("ALLORDS")) W " checked=""checked"" "
  .  W $$ONCHANGE
  . W " />"
  .W "</td>"
  .;
  .W "<td>&nbsp;</td>"
  ;
  D TIMESORT
  ;
  D ASCENDING
  ;
  I $$DISPATH D
  .D TDSP
  .D SHOWTAW
  .I '$$1024^W4WDSCR D TDSP,TDSP,TDSP
 Q
 ;
 ;
TIMESORT ;
 W "<td "
  ;;I $$1024^W4WDSCR W "colspan=""2"" "
   W "colspan=""2"" "
 W ">"
  W $$^%W1DICT("TIMESORT")
  W "<input type=""radio"" name=""timesort"" "
   I $G(%ARG("TIMESORT")) W " checked=""checked"" "
   W $$ONCHANGE
  W " />"
  D SPACE
  W $$^%W1DICT("ORDERSORT")
  W "<input type=""radio"" name=""timesort"" "
   I '$G(%ARG("TIMESORT")) W " checked=""checked"" "
   W $$ONCHANGE
  W " />"
 W "</td>"
 Q
 ;
ASCENDING ;
 W "<td "
  I $$1024^W4WDSCR W "colspan=""3"" "
  W "colspan=""2"" "
 W ">"
  W $$^%W1DICT("FROMOLD2NEW")
  W "<input type=""radio"" name=""sortasc"" "
   I $G(%ARG("ASCENDING")) W " checked=""checked"" "
   W $$ONCHANGE
  W " />"
  I '$$1024^W4WDSCR D SPACE
  I $$1024^W4WDSCR W "</td><td>"
  W $$^%W1DICT("FROMNEW2OLD")
  W "<input type=""radio"" name=""sortasc"" "
   I '$G(%ARG("ASCENDING")) W " checked=""checked"" "
   W $$ONCHANGE
  W " />"
 W "</td>"
 Q
 ;
PSLSHOW ;
 W "<td "_$$INV^%W1ALIGN_" >"
  D BUTTON("show",$$^%W1DICT("SHOW")_"&nbsp;","ShowOrds()","color:brown;font-size:"_$$^W3FSZ(16))
 W "</td>",!
 Q
 ;
 ;
PSLSBM ;
 W "<td>"
  N SUBMIT
  S SUBMIT="SUBMIT"
  I $$SNDKTC S SUBMIT="SEND2KTCH"
  D BUTTON("submpsl",$$^%W1DICT(SUBMIT),"SubmPsl()","color:green;font-size:"_$$^W3FSZ(16))
 W "</td>"
 Q
 ;
FULLSHOWRADIO ;
  W "<td colspan=""2"">"
   W $$^%W1DICT("FULLSHOW")
   W "<input type=""radio"" name=""short"" "
    I '$$SHORTSHOW W " checked=""checked"" "
    W " onChange=""ShowOrds()"" "
   W " />"
   D SPACE
   W $$^%W1DICT("SHORTSHOW")
   W "<input type=""radio"" name=""short"" "
    I $$SHORTSHOW W " checked=""checked"" "
    W " onChange=""ShowOrds()"" "
   W " />"
  W "</td>"
 Q
 ;
 ;
SETDLV(PRM) ;
 D PUT^%W3DEB("W4DLVORD-SETDLV","PRM=PRM")
 N HZ
 S HZ=$P(PRM,";",2) Q:'HZ 0
 N ER S ER=0
 ;
 I $$SNDKTC G SETDLV1
 ;
 N ISHUR S ISHUR=$P(PRM,";",3)
 N ITRA S ITRA=$$ITRA^W4HZMST(HZ)
 N CODTS S CODTS=$$CODTS^W4HZMST(HZ)
 ;;I PRM,ITRA>.5,'ISHUR,CODTS>4!(CODTS=3),'$G(@$$^W4PRM@("NOCHKDLV")) Q "ITRA"
 I PRM,ITRA>.5,'ISHUR,$D(@$$^W4ORD@(HZ,"CB","V"))>9!(CODTS>4)!(CODTS=3),'$G(@$$^W4PRM@("NOCHKDLV")) Q "ITRA"
SETDLV1 ;
 I PRM S @$$^W4MAIN("TMPDLV")@(HZ)="" Q 1
 K @$$^W4MAIN("TMPDLV")@(HZ)
 Q 1
 ;
KILLDLV ;
 K @$$^W4MAIN("TMPDLV")
 Q
 ;
SETREADY(PRM) ;
 D PUT^%W3DEB("W4DLVORD-SETREADY","PRM=PRM")
 N HZ
 S HZ=$P(PRM,";",2) Q:HZ'>0 0
 I '$$^W4HZFULL(HZ) Q 0
 N ER S ER=0
 I PRM S @$$^W4ORD@(HZ,"READY")=$H Q $S($$TAKEAWAY^W4HZMST(HZ):3,1:2)
 K @$$^W4ORD@(HZ,"READY")
 Q 1
 ;
SNDORD(PRM) ;
 N (JB,%ARG,%REM,PRM)
 K @$$^W4MAIN("TMPER")
 D ^W4IN
 D PUT^%W3DEB("W4DLVORD-SNDORD","PRM=PRM")
 I '$$SNDKTC S PSL=$P(PRM,";") Q:'PSL
 S ZMANS=$$T^%L1TIME($P($H,",",2))
 ;
 I '$$SNDKTC D
 .S HZ="" F  S HZ=$O(@$$^W4MAIN("TMPDLV")@(HZ)) Q:HZ=""  D SGPSL(HZ,PSL)
 ;
 I $$SNDKTC D
 .S HZ="" F  S HZ=$O(@$$^W4MAIN("TMPDLV")@(HZ)) Q:HZ=""  D
 ..I $$HZM^W4MSL(HZ),$$FUTUREDT^W4HZMIT(HZ) Q
 ..D ^W4HZM(HZ,JB)
 ..S @$$^W4ORD@(HZ,"SNDKTC")=$H
 ;
 I $$PRINT^W4MDPPC'="L" D KILLDLV
 Q
 ;
 ;
PUTTM(HZM,PSL) ;
 N (JB,%ARG,%REM,HZM,PSL)
 I $$TM^W4HZMST(HZM) Q
 N TM S P1DZ=$$^W4DZ
 L +@$$^W4GL("P1TM"):1
 S TM=$O(@$$^W4GL("P1TM")@(9999999),-1)+1
 S @$$^W4GL("P1TM")@(TM)=HZM_"\"_P1DZ_"\"_$H
 D ^%S2GLSV($$^W4GL("P1TM")_"("_TM_")",$$^W4FGIB)
 L -@$$^W4GL("P1TM")
 ;
 L +@$$^W4GL("P1TMI"):1
 S @$$^W4GL("P1TMI")@(P1DZ,TM)=$H
 D ^%S2GLSV($$^W4GL("P1TMI")_"("_P1DZ_","_TM_")",$$^W4FGIB)
 L -@$$^W4GL("P1TMI")
 ;
 D PUT^W4HZMST(HZM,"TM",TM)
 D ^%S2GLSV($$^W4ORD_"("_HZM_")",$$^W4FGIB)
 ;
 L +@$$^W4GL("P1MSL"):1
 S @$$^W4GL("P1MSL")@(P1DZ,PSL,HZM)=$H
 D ^%S2GLSV($$^W4GL("P1MSL")_"("_P1DZ_","""_PSL_""","""_HZM_""")",$$^W4FGIB)
 L -@$$^W4GL("P1MSL")
 ;
 D ^W4HZGT(HZM)
 ;
 I $$HZM^W4MSL(HZM) D
 .I PSL<1 Q
 .D PRNDLVDOC(HZM)
 .I $G(@$$^W4PRM@("2TM")) D
 ..D PRNDLVDOC(HZM)
 ;
PUTTME K @$$^W4TMPORD
 Q
 ;
 ;
KHM(HZM) N N
 S N="" F  S N=$O(@$$^W4GL("P1HM")@(N)) Q:N=""  D
 .K @$$^W4GL("P1HM")@(N,HZM)
 .D ^%S2GLSV($$^W4GL("P1HM")_"("""_N_""","""_HZM_""")",$$^W4FGIB,"K")
 Q
 ;
VIEWRCV(STAM) ;
 I $G(%ARG("VW"))=1 Q 1
 Q 0
 ;
BGCOLOR(ORD) ;
 I $$DELORD(ORD) W " style=""background-color:black;color:red""" Q
 I $$^W4HZMH(ORD) W " style=""background-color:96CE98;color:black""" Q
 I $$FAXORD(ORD) W " style=""background-color:yellow""" Q
 I $$SENDEDORD(ORD) W " style=""background-color:white""" Q
 ;
 I $$PERIOD(DAT,SHAA,IR)=0 D  Q  ; -- SVETOFOR
 .N BGCOLOR
 .I $$^%L1DC(DAT,3)=+$H D
 ..N RZN S RZN=$$MIN(SHAA)-($P($H,",",2)\60)
 ..N TIMETM S TIMETM=$G(@$$^W4PRM@("TIMETM"))
 ..I RZN'>TIMETM S BGCOLOR="pink" Q
 ..I RZN>TIMETM,RZN<(TIMETM+15) S BGCOLOR="#FFFAAA" Q  ;"lightyellow"
 ..S BGCOLOR="#DFFFC6" ; lightgreen
 .
 .W " style=""background-color:"_BGCOLOR_""" " Q
 ;
 I $$SF^W4PRM,$$SHABAT(ORD) D
 .S FGCOLOR="orange"
 .W " style=""background-color:darkblue;color:"_FGCOLOR_"""" 
 ;
 I $$SF^W4PRM D
 .I $$NIGHT(ORD) D  Q
 ..S FGCOLOR="orange"
 ..W " style=""background-color:darkblue;color:"_FGCOLOR_"""" 
 .
 .W " style=""background-color:eaeaea""" 
 ;
 I $$DTHZ(ORD)>$H W " style=""background-color:c0d2ec""" Q  ; -- FUTURE
 I $$TAKEAWAY^W4HZMST(ORD) W " style=""background-color:orange""" Q
 Q
 ;
KINDORD(STAM) ;
 I $G(%ARG("ORDKIND"))="" Q "NOSENDED"
 Q $G(%ARG("ORDKIND"))
 ;
KNDO(STAM)
 Q $G(%ARG("KNDO"))
 ;
SETPSL(PSL) ;
 D PUT^%W1PRM("PSL",PSL)
 Q
 ;
MY(STAM) Q $G(%ARG("MY"))
 ;
CMPR(HZ,NCA) ;
 N OK S OK=0
 I $D(@$$^W4ORD@(HZ,"CB","V"))<10 Q 0
 N CRCARDS S CRCARDS=$$CRCARDS^W4HZMST(HZ)
 I NCA,(","_CRCARDS_",")'[+NCA Q 0
 Q 1
 ;
 ;
SGPSL(HZ,PSL) ;
 I '$$^W4HZFULL(HZ) Q
 ;
 I $$CODTS^W4HZMST(HZ)=4,'$D(@$$^W4ORD@(HZ,"CB","ASR")) D
 .N P1TNOPR S P1TNOPR="" ;;I $G(PSL)>0&$G(@$$^W4PRM@("2TM")) S P1TNOPR=""
 .D SGASR(HZ)
 ;
 I '($$CLOSE^W4HZMST(HZ)#2) S @$$^W4ORD@(HZ,"S")=$G(@$$^W4ORD@(HZ,"S"))+1
 ;
 ;;I '$$^W4CLOSE(HZ),'$$ITRA^W4HZMST(HZ),PSL<0 D  ; -- HADP HESH TAW
 I '$$ITRA^W4HZMST(HZ),PSL<0 D  ; -- HADP HESH TAW
 .N P1TNOPR,BLIPR
 .I $$SHUL^W4HZMST(HZ) D ^W4PCHB(HZ,1)
 .I $$SHULA^W4HZMST(HZ),'$$SHUL^W4HZMST(HZ) D ^W4PCHB2(HZ)
 .D SETCLOSE^W4HZMST(HZ)
 ;
 I '$$PSL^W4HZMST(HZ) D PUT^W4HZMST(HZ,"PSL",PSL)
 ;
 I $$ZMANS^W4HZMST(HZ)="" D PUT^W4HZMST(HZ,"ZMANS",$$T^%L1TIME($P($H,",",2)))
 ;
 I PSL>0 D
 .D PUTTM(HZ,PSL)
 .;;I '$$^W4CLOSE(HZ),'$$ITRA^W4HZMST(HZ) D  D SETCLOSE^W4HZMST(HZ)
 .I '$$ITRA^W4HZMST(HZ) D  D SETCLOSE^W4HZMST(HZ)
 ..Q:$$NOTM^W4PRM
 ..N LKHN S LKHN=$$NMB^W4HZMST(HZ) Q:'LKHN  Q:$$IFHBMAIL^W4L(LKHN)
 ..N EMAIL S EMAIL=$$EMAIL^W4HZMST(HZ)
 ..I EMAIL["@",(EMAIL["."),$$SND2EMAIL^W4PRM!$$IFHBMAIL^W4L(LKHN) Q
 ..N P1TNOPR,BLIPR
 ..I $$SHUL^W4HZMST(HZ) D ^W4PCHB(HZ,1)
 ..;;I $$SHULA^W4HZMST(HZ),'$$SHUL^W4HZMST(HZ) D ^W4PCHB2(HZ) ; -- 08/05/19
 .I $$SND2EMAIL^W4PRM J SNDMAIL(JB,HZ)
 Q
 ;
SGASR(HZM) ;
 N (JB,%ARG,HZM,P1TNOPR,BLIPR)
 S ASRL=$$ITRA^W4HZMST(HZM)
 S (LKHN,CUSN)=$$NMB^W4HZMST(HZM)
 S LKAH="" ;$$AH^W4L(LKHN)
 S LKHNH=""
 S (HRA,LKHR)=""
 S HZMLK=$$HZMLAK^W4HZMST(HZM)
 S ASR=ASRL
 ;
 S TIPAS=""
 D ^W4ASR
 ;;D ^W4T(HZM,1) ; 06/06/18
 ;
 I $$HBNOW^W4L(LKHN),'$$HBNOWMONTH^W4PRM,$$NOW2EMAIL^W4PRM D
 .J SNDMAIL(JB,HZM,1)
 ;
 Q
 ;
 ;
SNDMAIL(JB,ORD,NOW)
 N (JB,%ARG,ORD,NOW)
 Q:'$G(ORD)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N RES,EMAIL,LKHN,NOM
 S EMAIL=$$EMAIL^W4HZMST(ORD) Q:EMAIL'["@"!(EMAIL'[".")
 S LKHN=$$NMB^W4HZMST(ORD) Q:'LKHN
 ;
 D  Q:'NOM
 .I $G(NOW) S NOM=+$G(@$$^W4ORD@(ORD,"HBNOW")),VD="HB",ND=NOM Q
 .S NOM=$$NCAB^W4HZMST(ORD)
 .S VD="HZ",ND=ORD
 ;
 D SNDMAIL1(ND,NOM,EMAIL,VD,ORD)
 ;
 S EMAIL1=$$EMAIL1^W4HZMST(ORD)
 I EMAIL1["@",EMAIL1["." D
 .D SNDMAIL1(ND,NOM,EMAIL1,VD,ORD)
 Q
 ;
SNDMAIL1(ND,NOM,EMAIL,VD,ORD)
 N PRM
 S PRM=ND_";Invoice "_NOM_";"_EMAIL_";"_VD_";0;1;"_$G(@$$^W4PRM@("HOWSEND"),3)
 ;
 I VD="HZ" S RES=$$EMAILCONT^W4EMAIL(PRM)
 I VD="HB" D
 .S RES=$$EMAILHB^W4EMAIL(PRM) Q:RES
 .S @$$^W4ORD@(ORD,"SENT2MAIL",EMAIL)=$H_";"_$P(PRM,";",2,1000)
 Q
 ;
 ;
PRNDLVDOC(HZM) ;
 N NMB S NMB=$$NMB^W4HZMST(HZM) Q:'NMB
 ;
 I $$^W4MSL(NMB),$$BIGTM^W4L(NMB) D  Q
 .S @$$^W4MAIN("TMPBIGTM")@(HZM)=$H
 ;
 D PRINTDLVDOC(HZM)
 Q
 ;
 ;
PRINTDLVDOC(HZM) ;
 N NMB S NMB=$$NMB^W4HZMST(HZM) Q:'NMB
 N IET,ITS,SHM,P1HZTM,P1TNOPR,BLIPR,P1HZHB,P1HZHB1,P1HZHB2,P1HZHB3
 S IET="ETTM",ITS=1,SHM="TM",P1HZTM=""
 I $G(@$$^W4PRM@("NOTM")) S P1TNOPR=""
 I $G(@$$^W4PRM@("MM")),'$G(@$$^W4PRM@("MMTM")) S P1TNOPR=""
 D P1^W4HZTM
 Q
 ;
NOPRES(SL) ;
 I '$G(@$$^W4PRM@("BDNOCHSL")) Q 0
 N NM,NM1 S NM=$G(@$$^W4GL("P1SL")@(SL)) I NM="" Q 0
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4GL("NAME")@(N)) Q:N=""  D  Q:OK
 .S NM1=$G(^(N,1))
 .I $$SPA^%L1FRM(NM)=$$SPA^%L1FRM(NM1) S OK=N
 ;
 I OK,$G(@$$^W4GL("FILE")@(OK,"CIO"))'="I" Q 1
 Q 0
 ;
HD(STAM) ;
 I $$CUSTLASTORDS Q "CUSTLASTORDS<>"_$$CUSTLASTORDS_"<>"_$$LKH^W4L($$CUSTLASTORDS)
 I $$MY,'$$DISPATH Q "MYORDERS"
 I '$$MY,'$$DISPATH,$$TOMORROW Q "TOMORROWORDERS"
 I '$$MY,'$$DISPATH,$G(%ARG("MEDAT"))="" Q "DAYORDERS"
 I $$DISPATH,$$TAW Q "TAKEAWAYORDERS"
 I $$DISPATH,'$$TAW Q "SENDORDERS"
 Q "ORDLIST"
 ;
PAYCASH(HZM) ;
 N IND,VL
 I '$$^W4HZFULL(HZM) Q "0;ORDERERROR"
 I $$^W4CLOSE(HZM) Q "0;ORDERCLOSED"
 S VL=$$ITRA^W4HZMST(HZM) I 'VL G EPAYCASH
 S IND=$O(@$$^W4ORD@(HZM,"CB","MZ",999),-1)+1
 S @$$^W4ORD@(HZM,"CB","MZ",IND)=$J(VL,2,2)_"*"_$H_"*"_$$LASTMLZ^W4HZMST(HZM)_"*"_$$^W4MYDVN
 D PAYCASH^W4PAYKB(HZM)
 D ^W4T(HZM,0)
EPAYCASH Q "1;"_$$SHOWPAID(HZM)
 ;
SHOWPAID(N) ;
 Q $$^%W1DICT("PAID")_" "_$J($$SHUL^W4HZMST(N)+$$SHULA^W4HZMST(N),2,2)
 ;
READY(N) ;
 I $D(@$$^W4ORD@(N,"READY")) Q 1
 Q 0
 ;
TIMEREADY(N) ;
 N TIME S TIME=$G(@$$^W4ORD@(N,"READY")) I 'TIME Q ""
 Q $$T^%L1TIME(TIME)
 ;
SGYOM(STAM) ;
 Q $G(%ARG("SGYOM"))
 ;
SPACE ;
 W "&nbsp;&nbsp;&nbsp;"
 Q 
 ;
TDSP ; 
 W "<td>&nbsp;</td>"
 Q 
 ;
PRINTDOC ; 
 W "<table>",!
  W "<tr>"
   W "<td>"
    W "<input type=""button"" value="""_$$^%W1DICT("PRINT")_""" "
    W " style=""font-size:"_$$^W3FSZ(16)_""" "
    W " onMouseUp=""PrintDocs('"_N_"','"_PRMDB_"')"" />"
   W "</td>"
   ;
  W "</tr>"
 W "</table>",!
 Q
 ;
 ;
KINDORDS ; 
 W "<select id=""kindords"" onChange=""SelKindOrds()"" >",!
  W "<option value=""ALL"" "_$$SELECTED("ALL")_">"_$$^%W1DICT("SHOWALLKINDORDS")_"</option>",!
  W "<option value=""NSND"" "_$$SELECTED("NSND")_">"_$$^%W1DICT("SHOWNOSENDEDORDS")_"</option>",!
  W "<option value=""SND"" "_$$SELECTED("SND")_">"_$$^%W1DICT("SHOWSENDEDORDS")_"</option>",!
  W "<option value=""NPD"" "_$$SELECTED("NPD")_">"_$$^%W1DICT("SHOWNOPAIDORDS")_"</option>",!
  W "<option value=""PD"" "_$$SELECTED("PD")_">"_$$^%W1DICT("SHOWPAIDORDS")_"</option>",!
  W "<option value=""DEL"" "_$$SELECTED("DEL")_">"_$$^%W1DICT("SHOWDELETEDORDS")_"</option>",!
  W "<option value=""FTR"" "_$$SELECTED("FTR")_">"_$$^%W1DICT("SHOWFUTUREORDS")_"</option>",!
  W "<option value=""BID"" "_$$SELECTED("BID")_">"_$$^%W1DICT("SHOWBIDS")_"</option>",!
  ;
  I $$SF^W4PRM D
  .W "<option value=""BIDTB"""_$$SELECTED("BIDTB")_">"_$$^%W1DICT("SHOWBIDTB")_"</option>",!
  ;
  W "<option value=""TAW"""_$$SELECTED("TAW")_">"_$$^%W1DICT("SHOWTAW")_"</option>",!
 W "</select>",!
 Q 
 ;
SELECTED(IND) ;
 I $G(%ARG("KNDO"))=""&(IND="ALL") Q " selected=""selected"" "
 I $G(%ARG("KNDO"))=IND Q " selected=""selected"" "
 Q ""
 ;
SETARG ;
 I $G(%ARG("ASCENDING"))="" S %ARG("ASCENDING")=$S($$MY:0,1:1)
 I $G(%ARG("TIMESORT"))="" S %ARG("TIMESORT")=$S($$MY:0,1:1)
 ;
 I $G(%ARG("NOSENDEDORDS"))="" S %ARG("NOSENDEDORDS")=1
 I $G(%ARG("SENDEDORDS"))="" S %ARG("SENDEDORDS")=1
 I $G(%ARG("NOPAIDORDS"))="" S %ARG("NOPAIDORDS")=1
 I $G(%ARG("PAIDORDS"))="" S %ARG("PAIDORDS")=1
 I $G(%ARG("BIDS"))="" S %ARG("BIDS")=1
 I $G(%ARG("FUTUREORDS"))="" D
 .S %ARG("FUTUREORDS")=$S($$HD="DAYORDERS"&'$$SF^W4PRM:0,1:1)
 I $G(%ARG("SHOWTAW"))="" S %ARG("SHOWTAW")=1
 I $$TOMORROW D
 .I $G(%ARG("DELETEDORDS"))="" D
 ..S %ARG("DELETEDORDS")=+$$SHOWDEL^W4PRM
 .I $G(%ARG("BIDS"))="" S %ARG("BIDS")=0
 
 I $G(%ARG("DELETEDORDS"))="" D
 .S %ARG("DELETEDORDS")=$S($$SHOWDEL^W4PRM:1,$G(%ARG("MY")):1,1:0)
 ;
 Q
 ;
 ;
ONCHANGE(STAM) ;
 Q " onChange=""OnChangePrm()"" "
 ;
BUTTON(ID,VL,PROC,STYLE)
 D ^W4BUTTON($G(ID),VL,$G(PROC),$G(STYLE))
 Q
 ;
REVAH(STAM) ;
 I $$1024^W4WDSCR Q "<BR>"
 Q "&nbsp;&nbsp;"
 ;
SHORTSHOW(STAM) ;
 Q $G(%ARG("SHORTSHOW"))
 ;
TOMORROW(STAM) ; 
 Q $G(%ARG("TOMORROW"))
 ;
CUSTLASTORDS(STAM) ; 
 Q $G(%ARG("CUSTLASTORDS"))
 ;
PRINTALLORDS(MDB) ; 
 N N,HZ S N="",I=0 F  S N=$O(@$$^W4MAIN("VIB")@(N)) Q:N=""  D
 .S I=I+1 I '(I#10) H 1
 .S HZ=$$HZ(N)
 .S A=$$PRINTBON^W4MENUBT(HZ_";;;"_MDB)
 Q 
 ;
PRINTALLKOTMDB ; 
 N PRN S PRN=$G(@$$^W4PRM@("MDBKOT")) Q:'PRN
 N N,HZ S N="",I=0 F  S N=$O(@$$^W4MAIN("VIB")@(N)) Q:N=""  D
 .S I=I+1 I '(I#10) H 1
 .S HZ=$$HZ(N)
 .D MDBKOT^W4MDBPC(HZ,PRN)
 Q 
 ;
CUSTALL(STAM) ;
 Q $G(%ARG("CSALL"))
 ;
NIGHT(ORD) ; 
 N DATCB S DATCB=$$DATCB^W4HZMST(ORD)
 N TIMECB S TIMECB=$P(DATCB,"  ",2),DATCB=$P(DATCB,"  ")
 N DTCB S DTCB=$$^%L1DC(DATCB,3)
 ;;I $$SF^W4PRM,DTCB=($H-1)&(TIMECB>17)!(DTCB=+$H&(TIMECB<8)),$ZD($H,"24")<12 Q 1
 ;;I $$SF^W4PRM,DTCB=+$H&(TIMECB>17) Q 1
 I $$SF^W4PRM,TIMECB>16!(TIMECB<8) Q 1
 Q 0 
 ;
SHABAT(ORD) ; 
 N DATCB S DATCB=$P($$DATCB^W4HZMST(ORD)," ")
 N DTCB S DTCB=$$^%L1DC(DATCB,8)
 I $$SF^W4PRM,DTCB=6!(DTCB=7) Q 1
 Q 0 
 ;
REPTRH(STAM) ; 
 Q $G(%ARG("REPTRH")) 
 ;
 ;
KOTREPTRH ; 
 N HD
 W "<span style=""font-size:"_$$^W3FSZ(14)_""" >"
   S HD="REPDEPTRHMEAD"
   I $G(%ARG("ITEMS")) S HD="REPITEMSTRHMEAD"
   W $$^%W1DICT(HD,$G(%ARG("MEDAT"))_"<>"_$G(%ARG("ADDAT")))
 W "</span><br><br>",!
 ;
 N REPTRH S REPTRH=$$REPTRH
 W "<table dir="""_$$^%W1DIR_""" style=""layout:fixed"" >",!
  W "<tr>"
   W "<td>"
    W "<select id=""reptrhords"" onChange=""ChangeRepTrhOrds()"" >",!
      W "<option value=""3"""_$$SELORD(REPTRH,3)_" >"_$$^%W1DICT("ALLORDERS")_"</option>",!
      W "<option value=""1"""_$$SELORD(REPTRH,1)_" >"_$$^%W1DICT("ALLDLVORDS")_"</option>",!
      W "<option value=""2"" "_$$SELORD(REPTRH,2)_" >"_$$^%W1DICT("SENDEDORDSONLY")_"</option>",!
    W "</select>",!
   W "</td>"
   ;
   W "<td>&nbsp;</td>"
   ;
   W "<td>"
    W $$^%W1DICT("PRICEOFFERS")_" "
    W "<input id=""hzmh"" type=""checkbox"" "
     W $S($G(%ARG("HZMH")):" checked=""checked"" ",1:"")
     W " onChange=""ChangeRepTrhOrds()"" "
    W " />"
    W "</td>"
    ;
    W "<td>&nbsp;</td>"
    ;
    W "<td>"
     W $$^%W1DICT("SHOWORDERS")_" "
     W "<input id=""reptrhshow"" type=""checkbox"" "
      W $S($G(%ARG("SIK")):"",1:" checked=""checked"" ")
      W " onChange=""ChangeRepTrhShow()"" "
     W " />"
    W "</td>"
  W "</tr>",!
 W "</table>",! 
 Q
 ;
SELORD(REPTRH,OPT) ; 
 I REPTRH=OPT W " selected=""selected"" " 
 Q ""
 ;
PIZUL(N) ;
 Q $$^W4PIZUL(N)
 ;
CRLINKDR ; 
 N A,N,DCB,DTR,SHAAR
 S N="" F  S N=$O(@$$^W4ORD@(N)) Q:N=""  I N'<1 D
 .S A=$G(^(N)),DCB=$P(A,"\",4) Q:'DCB
 .I $L($P(A,"\"))<4 Q
 .S DTR=$$^%L1DC($P(DCB,"  "),3) Q:DTR<50000
 .S SHAAR=$P(DCB,"  ",2)
 .I SHAAR<6 S DTR=DTR-1
 .S @$$^W4GL("W4LINKDR")@(DTR,N)=$$GETP^%W1PRM("MSD")
 Q
 ;
SENDBIDS() ;
 N VIB S VIB=$$^W4MAIN("VIB")
 N N S N="" F  S N=$O(@VIB@(N)) Q:N=""  D
 .S HZ=$$HZ(N)
 .
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
