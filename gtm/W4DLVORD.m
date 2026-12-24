W4DLVORD(OPT) ; [ 03.08.26 09:28 ] [ 29.07.26 09:18 ] [ 17.06.26 10:54 ] 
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
 .N DT0 S DT0=$$^W4DZ+1 ; $H+1 ; 14/09/20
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
 . W $$NBSP^%L1FRM(10) D ^W4BCK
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
 I $$DISPATH!$$SNDKTC D
 .S %ARG("NOSENDEDORDS")=1
 .I $G(%ARG("TIMESORT"))="" S %ARG("TIMESORT")=1
 .I $G(%ARG("ASCENDING"))'=0 D
 ..S %ARG("ASCENDING")=$G(@$$^W4PRM@("ASCDLV"),1)
 .
 .I $G(@$$^W4PRM@("SHORTSHOW"))?1N,$G(%ARG("SHORTSHOW"))="" D
 ..S %ARG("SHORTSHOW")=^("SHORTSHOW")
 .I $G(%ARG("SHORTSHOW"))="" S %ARG("SHORTSHOW")=1
 .
 .I $G(%ARG("DELETEDORDS"))="" S %ARG("DELETEDORDS")=$S($$DELONLY!($$KNDO="DEL"):1,1:0)
 .I $G(%ARG("NOSENDEDORDS"))="" S %ARG("NOSENDEDORDS")=1
 .I $G(%ARG("NOPAIDORDS"))="" S %ARG("NOPAIDORDS")=1
 .I $G(%ARG("PAIDORDS"))="" S %ARG("PAIDORDS")=1
 .S %ARG("BIDS")=1
 .I $G(@$$^W4PRM@("NOVWTAW"))?1N,$G(%ARG("SHOWTAW"))="" D
 ..S %ARG("SHOWTAW")='^("NOVWTAW")
 .I $G(%ARG("TAW")) S %ARG("SHOWTAW")=1
 .I $G(%ARG("SHOWTAW"))="" S %ARG("SHOWTAW")=1
 ;
 I '$$DISPATH,'$$SNDKTC D SETARG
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
 .N MEDAT,ADDAT,KOT,GLLINK
 .S MEDAT=$G(%ARG("MEDAT")),ADDAT=$G(%ARG("ADDAT"))
 .S KOT=""
 .S GLLINK=$G(%ARG("GLLINK"))
 .I GLLINK="",'$G(%ARG("TODAY")),'$$CALLTO,'$$TOMORROW D
 ..I MEDAT=ADDAT S KOT=$$^%W1DICT("ORDERSLIST2DAY",MEDAT)
 ..I MEDAT'=ADDAT S KOT=$$^%W1DICT("ORDERSLIST2PERIOD",MEDAT_"<>"_ADDAT)
 .I GLLINK="W4LINKDR" D
 ..I MEDAT=ADDAT S KOT=$$^%W1DICT("ORDERSRCV2DAY",MEDAT)
 ..I MEDAT'=ADDAT S KOT=$$^%W1DICT("ORDERSRCV2PERIOD",MEDAT_"<>"_ADDAT)
 .W "<h2 style=""color:brown"">"_KOT_"</h2>",!
 .I $$TOMORROW D 
 ..I $$ALL2MSL^W4PRM D  Q
 ...D BUTTON("printords1",$$^%W1DICT("PRINTALLORDS"),"PrintAllOrds('0')","color:blue;font-size:"_$$^W3FSZ(16))
 ..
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
 N TMPARG S TMPARG=$$^W4MAIN("TMPARG")
 K @TMPARG M @TMPARG=%ARG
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
 I $$CALLTO D
 .W "<table dir="""_$$^%W1DIR_""" width=""90%"" >"
 . W "<tr>"
 .  W "<td>"
 .   W $$^%W1DICT("ORDERNUMBER")
 .  W "</td>"
 .  W "<td>"
 .   W "<input type=""text"" id=""ordernmb"" size=""10"" >"
 .  W "</td>"
 .  W "<td>"
 .   W $$^%W1DICT("MEDATE")
 .  W "</td>"
 .  W "<td>"
 .    D ^%W1DAT("MEDAT",$G(%ARG("MEDAT")))
 .  W "</td>" 
 .  W "<td>"
 .   W $$^%W1DICT("ADDATE")
 .  W "</td>"
 .  W "<td>"
 .    D ^%W1DAT("ADDAT",$G(%ARG("ADDAT")))
 .  W "</td>" 
 .  W "<td>&nbsp;</td>" 
 .  W "<td>"
 .  D BUTTON("rbtshow",$$^%W1DICT("SHOW"),"ShowCallTo()","color:green;font-size:"_$$^W3FSZ(16))
 .  W "</td>"
 . W "</tr>",!
 .W "</table>",!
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
 I $E($G(%ARG("ORDER")))="T" D
 .N ORD S ORD=+$E(%ARG("ORDER"),2,20)
 .I $G(@$$^W4GL("HZLINKTB")@(ORD)) S %ARG("ORDER")=$P(^(ORD),"\") Q 
 .S HZMLAK=$E($G(%ARG("ORDER")),2,12)
 .K %ARG("ORDER")
 ;
 I $E($G(%ARG("ORDER")))="M" D
 .N ORD S ORD=+$E(%ARG("ORDER"),2,20)
 .I $G(@$$^W4GL("HZLINKMSH")@(ORD)) S %ARG("ORDER")=$P(^(ORD),"\") Q 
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
QN(HZ) ;
 I '$$DEL^W4DEL(HZ),$$TSHL^W4HZMST(HZ)<-.9 Q 0
 Q 1
 ;
CLEAR ; 
 K %ARG D CLRTMP^W4KORD
 D KILL^%W1PRM("HZM"),KILL^%W1PRM("DISPATH"),KILL^%W1PRM("SNDKTC")
 D KILL^%W1PRM("MSGFROMSAVED"),KILL^%W1PRM("WINDLV")
 K @$$^W4MAIN("VIB"),@$$^W4MAIN("VIB1"),@$$^W4MAIN("TMPARG")
 Q
 ;
GLLINK(STAM) ;
 N GLLINK
 S GLLINK=$$^W4GL("W4LINKD")
 I $L($G(%ARG("GLLINK"))) S GLLINK=$$^W4GL(%ARG("GLLINK"))
 Q GLLINK
 ;
 ;
TBORD ;
 W "<table id=""TblOrd"" dir="""_$$^%W1DIR_""" class=""vw"" border=1 cellspacing=""0"" width=""100%"" style="""_$$RAD^W3CSM(6)_""">",!
 D KOTTB
 Q
 ;
INITVIB ;
 K SPAY,SHZ,SDMS,SNEW,SMKR,SHNH,SSOAD
 S (SPAY,SHZ,SDMS,SHNH,SNEW,SNEWDM,SNEWHN,SNEWPAY,SDEL,SSBM,SNOSHUD,SNOSBM,SNOSHUL,SNODLV)=0
 S (SPAYM,SHZM,SDMSM,SSOAD)=0 K SMSD,SCODTS
 Q
 ;
CRVIB(NOPC) ;
 N HZMH
 D INITVIB
 ;;S ^LV("W4DLVORD-CRVIB","NOPC")=$G(NOPC)
 I '$G(NOPC) G CRVIB1
 N SHAAGV S SHAAGV=$$SHAAGV
 ;
 I $$CALLTO D  G CRVIBE
 .N DTHM,TMHM,HZ
 .S DTHM=$H-31
 .I $G(%ARG("MEDAT")) S DTHM=$$^%L1DC(%ARG("MEDAT"),3)-1
 .I $G(%ARG("CALLTOORD")) S DTHM=DTHM-500
 .F  S DTHM=$O(@$$^W4GL("W4WHENI")@(DTHM)) Q:DTHM=""  Q:(DTHM>($H+3))&($$CALLTO=1)&'$G(%ARG("ADDAT"))&'$G(%ARG("CALLTOORD"))  D
 ..I $G(%ARG("ADDAT")),'$G(%ARG("CALLTOORD")),DTHM>$$^%L1DC(%ARG("ADDAT"),3) Q
 ..S TMHM="" F  S TMHM=$O(@$$^W4GL("W4WHENI")@(DTHM,TMHM)) Q:TMHM=""  D
 ...S HZ="" F  S HZ=$O(@$$^W4GL("W4WHENI")@(DTHM,TMHM,HZ)) Q:HZ=""  D
 ....I $G(%ARG("CALLTOORD")) D  Q
 .....I HZ=%ARG("CALLTOORD") S @$$^W4MAIN("TMP")@(DTHM_$J(TMHM,3)_$J(HZ,10))=""
 ....I '$$^W4HZMH(HZ),'$G(%ARG("MEDAT")),'$G(%ARG("ADDAT")) Q
 ....I $G(%ARG("MKBL")),+$$MKBL^W4HZMST(HZ)'=+%ARG("MKBL") Q
 ....I $G(%ARG("BUSPRV"))?1N,+$$KINDORD^W4HZMST(HZ)'=+%ARG("BUSPRV") Q
 ....S @$$^W4MAIN("TMP")@(DTHM_$J(TMHM,3)_$J(HZ,10))=""
 ;
 N DT
 I $G(MEDT),$G(ADDT) F DT=MEDT:1:ADDT+1 D
 .N DTTO,SHAA,SL,N
 .S N="" F  S N=$O(@$$GLLINK@(DT,N)) Q:N=""  D
 ..I '$$MSL^W4MSL(N) Q
 ..;
 ..S DTTO=$$^%L1DC($$TRH^W4HZMST(N),3)
 ..S SHAA=$$SHAA^W4HZMST(N)
 ..
 ..I $G(%ARG("GLLINK"))="W4LINKDR" D
 ...S DTTO=$$^%L1DC($P($$DATCB^W4HZMST(N),"  "),3)
 ...S SHAA=$P($$DATCB^W4HZMST(N),"  ",2)
 ..
 ..I DTTO>(ADDT+1) Q
 ..I DTTO=(ADDT+1),SHAA'<SHAAGV Q
 ..I 'DTTO S DTTO=$$^%L1DC($P($$DATCB^W4HZMST(N)," "),3)
 ..I $$DISPATH!$$SNDKTC,DTTO<P1DZ!(DTTO>($H+1)) Q
 ..I $$DISPATH!$$SNDKTC,DTTO<P1DZ!(DTTO=($H+1)&(SHAA'<SHAAGV)) Q
 ..I $$DISPATH!$$SNDKTC,DTTO=P1DZ,SHAA<SHAAGV Q
 ..I DTTO=MEDT,SHAA<SHAAGV,SHAA'="00:00" Q
CRVIBM .. ;
 ..N MN S MN=$TR($J(SHAA*60+$P(SHAA,":",2),4)," ",0)
 ..
 ..I $$MIKUM D  Q
 ...S SL=$$PSL^W4HZMST(N) Q:'SL
 ...S @$$^W4MAIN("TMP")@(SL_"^"_DTTO_MN_"^"_$J(N,9))="" Q
 ..; 
 ..I $G(%ARG("TIMESORT"))=1 D
 ...N IND S IND=DTTO_MN_$J(N,9) D SFIND
 ...S @$$^W4MAIN("TMP")@(IND)=""
 ..
 ..I $G(%ARG("TIMESORT"))=2 D
 ...N IND S IND=999999999_$J(N,9) D SFIND
 ...S @$$^W4MAIN("TMP")@(IND)=""
 ..
 ..I $G(%ARG("TIMESORT"))=3 D
 ...S @$$^W4MAIN("TMP")@($$IR^W4HZMST(N)_"^"_$$KTV^W4HZMST(N)_"^"_$$BAIT^W4HZMST(N)_"^"_$J(N,9))=""
 ;
 I $$REPTRH=3,$G(MEDT),$G(ADDT) F DT=MEDT:1:ADDT D
 .N HZ S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 ..Q:$$HZM^W4MSL(HZ)
 ..S @$$^W4MAIN("TMP")@(999999999_$J(HZ,9))=""
 ;
CRVIBE ;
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
 I $$MIKUM Q $$SPA^%L1FRM($P(N,"^",3))
 N HZ
 I $G(%ARG("TIMESORT"))=3 S HZ=$$SPA^%L1FRM($P(N,"^",4)) Q HZ
 S HZ=$TR($E(N,11,20)," ","")
 Q HZ
 ;
SFIND ;
 I $$SF^W4PRM,$G(%ARG("TAW"))!($G(%ARG("KNDO"))="TAW") D  Q
 .I $$ITRA^W4HZMST(N)>.9,'$$^W4HZMH(N) S IND=$E(IND,1,5)_1_$E(IND,6,20) Q
 .S IND=$E(IND,1,5)_2_$E(IND,6,20) Q
 Q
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
 I $G(N)="" Q
 S HZMH=$$^W4HZMH(N)
 ;
 S A=$G(@$$^W4GL("W4LINK")@(N))
 ;
 S MSDHZ=$P(A,"~")
 I $$^W4MM S MSDHZ=$P(A,"~",5)
 ;
 ;;I $G(%ARG("STAGE")),$$STAGE^W4HZMST(N)'=1 Q  ; -- 10/06/26
 ;;I '$G(%ARG("STAGE")),$$STAGE^W4HZMST(N)=1 Q  ; -- 10/06/26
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
 I $G(LKH),$$^W4ISCDLK(LKH),'$$^W4KIOSKO(N),CODEHZ'=$P($$SPA^%L1FRM(LKH)," ") Q
 N NMB S NMB=$$NMB^W4HZMST(N)
 I $G(NMB),$$PAPJ^W4PRM,NMB=$$MPLK^W4MPCHZ!(NMB=$$COUPLK^W4MPCHZ) Q
 D D(5)
 ;
 I $G(LKHR),$$^W4ISCDLK(LKHR),$G(CODEHZ),'$$^W4KIOSKO(N),LKHR'=$G(@$$^W4GL("P1EZL")@(CODEHZ)) Q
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
 N ADR S ADR=$$SPA^%L1FRM($G(%ARG("ADDR")))
 S ADR=$TR(ADR,"/"," ")
 N KTVM S KTVM=$$KTVM^W4HZMST(N)
 S KTVM=$TR(KTVM,"/"," ")
 I $L(ADR),'$$SRCH^W1SRCH(KTVM,ADR) Q
 D D(10.5)
 ;
 I $G(TELB)="",$G(PELE)="",$G(LKH),LKH'=$$NMBKSK^W4KIOSKO S TELB=LKH
 N TELB1 S TELB1=$TR($G(TELB)," -","")
 ;;S ^AA("W4DLVORD",N,"TELB1")=TELB1
 I $L($G(TELB1)),TELB1'=$$NMBKSK^W4KIOSKO,TELB1'=$TR($$TELB^W4HZMST(N)," -",""),(TELB1'=$TR(CODEHZ," -","")),(TELB1'=$TR($$PELE^W4HZMST(N)," -","")) Q
 D D(11)
 ;
 N PELE1 S PELE1=$TR($G(PELE)," -","")
 I $L(PELE1),PELE1'=$TR($$PELE^W4HZMST(N)," -",""),PELE1'=$TR(CODEHZ," -",""),PELE1'=$TR($$TELB^W4HZMST(N)," .","") Q
 D D(12)
 ;
VIBMKR ;
 I $G(MKR)?1N.N,MKR'=99,MKR'=$$MKR(N) Q
 I $G(MKR)=99,$$MKRDLV^W4HZMST(N)'="",$$MKRDLV^W4HZMST(N)'=99 Q
 D D(12.5)
 N TSHL S TSHL=$$TSHL^W4HZMST(N)
 I $G(MESUM),TSHL<MESUM Q
 D D(13)
 I $$DISPATH,TSHL<0,$G(@$$^W4PRM@("NOVWZIC")) Q
 I $$DISPATH,$$DEL^W4DEL(N) Q
 D D(13.5)
 ;
 I $G(ADSUM),TSHL>ADSUM Q
 D D(14)
 ;
 N HZMLAKHZ S HZMLAKHZ=$$HZMLAK^W4HZMST(N) S:$E(HZMLAKHZ)="W" HZMLAKHZ=$E(HZMLAKHZ,2,10)
 N HZMLAKHZ1 S HZMLAKHZ1=$$HZLAKNOM^W4HZMST(N)
 N HZMLAKHZ2 S HZMLAKHZ2=$$HZLAKNOM2^W4HZMST(N)
 I $G(HZMLAK)'="",HZMLAK'=HZMLAKHZ,HZMLAK'=HZMLAKHZ1,HZMLAK'=HZMLAKHZ2,HZMLAK'=+$$HRAED^W4HZMST(N),HZMLAK'=$$INVH^%L1FRM(HZMLAKHZ) Q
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
 N OKSTS S OKSTS=0
 I $G(%ARG("SUGTS")) D  Q:'OKSTS
 .I %ARG("SUGTS")=8 D
 ..N NN S NN="" F  S NN=$O(@$$^W4ORD@(N,"CB","ASR",NN)) Q:NN=""  I NN D  Q:OKSTS
 ...N A S A=$G(^(NN))
 ...I $G(@$$^W4PRM@("CIBUS")),$P(A,"*")=@$$^W4PRM@("CIBUS") S OKSTS=1 Q 
 .I %ARG("SUGTS")=10 D
 ..N NN S NN="" F  S NN=$O(@$$^W4ORD@(N,"CB","ASR",NN)) Q:NN=""  I NN D  Q:OKSTS
 ...N A S A=$G(^(NN))
 ...I $G(@$$^W4PRM@("10BIS")),$P(A,"*")=@$$^W4PRM@("10BIS") S OKSTS=1 Q 
 .Q:OKSTS
 .I %ARG("SUGTS")'=$$CODTS^W4HZMST(N) Q
 .S OKSTS=1
 D D(16.5)
 ;
 I $$DISPATH,$$TAW,'$$TAKEAWAY^W4HZMST(N) Q
 I $$DISPATH,$$PIZUL(N) Q
 I $$DISPATH,$$SNDDLVKTC^W4PRM,'$$SNDKTCORD(N) Q
 ;
 I '$$TAW,'$G(%ARG("SHOWTAW")),$$TAKEAWAY^W4HZMST(N) Q
 ;
 I $$KNDO="NSND",$$SENDEDORD(N) Q
 I $$KNDO="SND",'$$SENDEDORD(N) Q
 I $$KNDO="FTR",'$$FUTURE(N) Q
 I $$KNDO="DEL"!$$DELONLY,'$$DELORD(N) Q
 I $$KNDO="TAW",'$$TAKEAWAY^W4HZMST(N) Q
 I $$KNDO="BID",'HZMH Q
 I $$KNDO="PD",$$NOSHUL(N) Q
 I $$KNDO="NPD",'$$NOSHUL(N) Q
 I $$KNDO="TBIDS",'HZMH Q
 ;
 I $G(@$$^W4PRM@("NOVWDEL-")),$G(%ARG("DELETEDORDS")),$$I^W4DEL(N),$$TSHL^W4HZMST(N)<0 Q
 I $G(%ARG("DELETEDORDS")),$$DELORD(N) G VIBSHOW
 I '$G(%ARG("DELETEDORDS")),$$DELORD(N),$$DELONLY!($$KNDO="DEL"),$$^W4DEL(N) G VIBSHOW
 ;
 I '$G(%ARG("DELETEDORDS")),$G(%ARG("HZMLAK"))="",$$DELORD(N),'$G(%ARG("NCA")) D D(19.5) Q
 I $G(%ARG("NIGHT")),$$NIGHT(N) G VIBSHOW 
 I $G(%ARG("NIGHT")),'$$NIGHT(N) Q
 ;
 I $G(%ARG("FUTUREORDS")),$$FUTURE(N),'$$DELORD(N),'HZMH G VIBSHOW
 ;
 ;;I $G(%ARG("SHOWTAW")),$$TAKEAWAY^W4HZMST(N),'$$DELORD(N),'HZMH,'$$DISPATH G VIBSHOW
 ;
 N DATHZ S DATHZ=$$DTHZ(N)
 I $G(%ARG("TODAY")),DATHZ<$$^W4DZ,'$$ITRA^W4HZMST(N)!$$DELORD(N) Q
 ;
 ;;I $G(%ARG("DELETEDORDS")),$$DELORD(N) G VIBSHOW
 ;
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
 D D(21)
 I $$CALLTO G VIBSHOW1
 ;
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
 D
 .N EN S EN=0
 .I $$SF^W4PRM,$$DISPATH,$$TAKEAWAY^W4HZMST(N),'$$^W4HZMH(N) D  Q:EN
 ..N TRH S TRH=$$TRH^W4HZMST(N)
 ..I $$^%L1DC(TRH,3)>$$^W4DZ Q
 ..I $$PAIDIT^W4HZPCHD(N) D  S EN=1 Q
 ...D SGPSL(N,19)
 ..I $$WOLT^W4HZPCHD(N) D  S EN=1 Q
 ...D SGPSL(N,1)
 ..D
 ...N DATCB S DATCB=$$DATCB^W4HZMST(N)
 ...I $$DIF^%L1TIME($H,DATCB)<15 Q
 ...N PSL S PSL=2
 ...D SGPSL(N,PSL) S EN=1
 .
 .I $G(@$$^W4PRM@("ZAZA")),$$DISPATH,$$WOLT^W4HZPCHD(N) D SGPSL(N,-1) Q
 .
 .D SHOWORD(MSDHZ,N,NOPC)
 ;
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
 ;;I $$TSHL^W4HZMST(HZ)<0 Q 1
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
    W ";"_$$FGCOLOR(N)
    W """ "
    W " id=""tdord"_N_""" "
    W " dir="""_$$^%W1DIR_""" "
   W ">"
   I $$MSPYOM^W4PRM D
   .W "<span style=""font-size:"_$$^W3FSZ(12)_";color:"_$S($$NIGHT(N):"orange",$$DELORD(N):"red",1:"black")_""" >"
   . W "&nbsp;"_W4DLVORD_"&nbsp;"
   .W "</span>",!
   .W "<span style=""font-size:"_$$^W3FSZ(18)_";color:green"" >"
   . W "&nbsp;"_$$^W4MSPYOM(N)_"&nbsp;"
   .W "</span>"
   ; 
   I '$$MSPYOM^W4PRM D
   .W "&nbsp;"_W4DLVORD_"&nbsp;"
   ;
   ;;I $G(%ARG("STAGE")) G SO1
   ;
   I $$DISPATH,'$$SENDEDORD(N),'$$DELORD(N),'HZMH D CHKSND(N)
   I $$SNDKTC,'$$SNDKTCORD(N),'$$DELORD(N) D CHKSND(N)
SO1 ;
   I '$$DELORD(N),'$$MIKUM D
   .W "<br>",!
   .I $$DISPATH,$$FIRE^W4HZMST(N) W "<img src=""w4fire.jpg"" style=""width:15px;height:18px""/>"
   .W "&nbsp;" D MSGTM(DAT,SHAA,IR,N)
   ;
   I '$$MIKUM,$D(@$$^W4ORD@(N,"DETNOTES"))>9 D
   .W "<br>"
   .D ^W4BTN("NOTES","ShowDetNotes('"_N_"')","BROWN",,"14")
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
  D
  .N WD S WD=2 I $$SF^W4PRM S WD=4
  .I $$NEW(N,MSD) W " style=""border:solid red "_WD_"px"""
  ;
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
   .I $$NOSHUL(N) D
   ..I $$SF^W4PRM,$$CODTS^W4HZMST(N)=4,$D(@$$^W4ORD@(N,"TB"))<10 D  Q
   ...W ";background-color:white"
   ..W ";background-color:pink"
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
   .. N MZM,CA,ASR,GIFT
   .. S MZM=$$MZM^W4HZMST(N)
   .. S GIFT=$$GIFT^W4HZMST(N)
   .. S CA=$$CA^W4HZMST(N)-GIFT
   .. S ASR=$$ASR^W4HZMST(N)
   .. I MZM W $$^W3SHOWTS(1)_" "_$J(MZM,2,2)_"<br>"
   .. I CA W $$^W3SHOWTS(3)_" "_$J(CA,2,2)_"<br>"
   .. I GIFT W "GIFT "_$J(GIFT,2,2)_"<br>"
   .. I ASR W $$^W3SHOWTS(4)_" "_$J(ASR,2,2)_"<br>"
   .W "</span>"
   .
   .I ITRA D
   ..W "<br>"
   ..N BGC,FGC S BGC="darkred",FGC="white"
   ..W "<span style=""background:"_BGC_";color:"_FGC_";font-size:"_$$^W3FSZ(11)_";font-weight:bold"" >"
   .. W "&nbsp;"_$$^%W1DICT("ITRA")_" "_$J($$ITRA^W4HZMST(N),2,2)_"&nbsp;"
   ..W "</span>"
   ;
   I 'SHULS,CODTS<5,ITRA,'HZMH D
   .I '$G(%ARG("SGYOM")) D
   ..N BGC,FGC S BGC="darkred",FGC="white"
   ..I CODTS=4,'$$SF^W4PRM S BGC="pink",FGC="black"
   ..I CODTS=4,$$SF^W4PRM S BGC="white",FGC="black"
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
   .. W " "_$$^W4TOUCH_"=""PayCash('"_N_"')"" />"
   .. W "</span>",!
  W "</td>",!
  ;
  ; ---------------- COLUMN 4 - READY
  I $$IFSNDY=2 D TDPREP
  I $$IFREADY D TDREADY
  I $$IFCALL2CL D TDCALL
  I $$IFSNDY D TDSUPPL
  ;
  ; ---------------- COLUMN 5 - SENDED TIME
  W "<td style=""text-align:center;font-weight:bold;font-size:"_$$^W3FSZ
   I $$DELORD(N) W ";background-color:black;color:red"
   I +$$DTHZ(N)=+$H,'$$SENDEDORD(N) D
   . W ";background-color:pink"
  W """>"
  ;
  ;
  I '$$SENDEDORD(N),$$DISPATH,$$TIMERMSL^W4PRM D
  .N TM0 S TM0=$P($G(@$$^W4ORD@(N,"SVTIME1")),",",2) Q:TM0=""
  .W "<span style=""color:red;font-size:"_$$^W3FSZ(16)_""">"
  . N TM S TM=$P($H,",",2)-TM0
  . I TM<0 S TM=TM+(24*3600) 
  . Q:TM<60  Q:TM>(2*3600)
  . W $$T^%L1TIME(TM)_"<br>"
  .W "</span>"
  ;
  I '$$SNDKTC D
  .I '$$SENDEDORD(N),'$$DELORD(N) D
  ..S ZMANS=$S($$TAKEAWAY^W4HZMST(N):$$^%W1DICT("TAKEAWAY!"),1:$$^%W1DICT("WAITING"))
  ..D
  ...N DT,DZ S DZ=$$^W4DZ,DT=""
  ...N D F D=DZ:1:DZ+100 I $D(@$$^W4GL("W4SLPLAN")@(D,N)) S DT=D Q
  ...Q:'DT
  ...Q:'$D(@$$^W4GL("W4SLPLAN")@(DT,N))
  ...N PSL,PSL1 S PSL=+$G(^(N)) Q:'PSL
  ...S PSL1=" [ "_$$H2U^%L1FRM($G(@$$^W4GL("P1SL")@(PSL)))_" ? ]"
  ...S ZMANS=ZMANS_"<br><span style=""color:grey;font-size:"_$$^W3FSZ(9)_""">"
  ...S ZMANS=ZMANS_PSL1_"</span>"
  .
  .I $$SENDEDORD(N) D
  ..I $$PIZUL(N) S ZMANS=$$^%W1DICT("PIZUL") D  Q
  ...N HZ S HZ="" F  S HZ=$O(@$$^W4GL("W4PIZUL")@(N,HZ)) Q:HZ=""  I HZ D
  ....S ZMANS=ZMANS_"<br><span style=""color:brown;font-size:"_$$^W3FSZ(10)_""">"_HZ_"</span>"
  ..N PSL S PSL=$$PSL^W4HZMST(N) Q:'PSL
  ..S ZMANS=$$ZMANS^W4HZMST(N)_"<br>"
  ..S ZMANS=ZMANS_"<span style=""font-size:"_$$^W3FSZ(10-$$1024^W4WDSCR)_";color:darkblue"" >"
  ..S ZMANS=ZMANS_$$H2U^%L1FRM($G(@$$^W4GL("P1SL")@(PSL)))_"</span>"
  ..I $$REHEV^W4PRM D
  ...S ZMANS=ZMANS_"<br><span style=""font-size:"_$$^W3FSZ(10-$$1024^W4WDSCR)_";color:grey"">"
  ...S ZMANS=ZMANS_$$^W4HZGRHV(N)_"</span>"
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
  ..N OV,OV1 S OV=$P($G(@$$^W4GL("W4LINK")@(N)),"~",5),OV1=""
  ..I OV["^" S OV=$P(OV,"^")
  ..S OV1=$$^W4NAME(OV)
  ..W $$^%W1DICT("ORDERDELETEBY",OV1)
  ;
  I $$DELIS^W4PRM D
  .W "<br>"
  .I '$$SENDEDORD(N) D  Q
  ..W "<select id=""whosure"_N_""" style=""font-size:"_$$^W3FSZ(14)
  ..I '$G(@$$^W4GL("W4SURE")@(N)) W ";border:solid 4px red"
  .. W """" 
  .. W "onChange=""ChangeSure('"_N_"')"" "
  ..W ">",!  
  ..W "<option value=""0"" >-- "_$$^%W1DICT("WHOSURE")_" --</opton>",!
  ..N NN S NN="" F  S NN=$O(@$$^W4GNAME@(NN)) Q:NN=""  D
  ...I '$$GET1^W4LEVPR(NN,"MAKESURE") Q
  ...N NM S NM=$$H2U^%L1FRM($$^W4NAME(NN))
  ...W "<option value="""_NN_""" "
  ...I $G(@$$^W4GL("W4SURE")@(N)) D
  ....N VL S VL=$P($G(^(N)),"\")
  ....I VL'="",VL=NN W " selected=""selected"" "
  ...W ">"_NM_"</opton>",!
  ..W "</select>",!
  .
  .I $$SENDEDORD(N),$G(@$$^W4GL("W4SURE")@(N)) D
  ..N VL,WHO S VL=$G(^(N))
  ..S WHO=$P(VL,"\") Q:WHO=""
  ..W "<span style=""color:green"">"_$$^%W1DICT("MADESURE")_" : "_$$H2U^%L1FRM($$^W4NAME(WHO))
  W "</td>",!
  ;
  W "</tr>",!
 Q
 ;
 ;
TDREADY ;
 W "<td align=""center"" id=""ready"_N_""" "
  W "style="""
   I $$HESH^W4HZMST(N) W ";border:red 2px solid"
   I $$DELIS^W4PRM,$$READY(N) W ";background-color:lightgreen"
  W " """
 W ">"
  I '$$DISPATH,$$^W4HZMH(N),$$CORR^W4PRM D  W "</td>" Q
  .I $$CORR^W4PRM D
  ..N CLRBUT S CLRBUT="green" 
  ..I $D(@$$^W4GL("W4CORHM")@(N))>9 S CLRBUT="red"
  ..D ^W4BUTTON("","CORRESPONDENCE","Corr('"_N_"')","color:"_CLRBUT_";font-weight:bold")
  .I $G(@$$^W4ORD@(N,"WHENCOMM")) D
  ..N TIME S TIME=^("WHENCOMM")
  ..N DAT S DAT=$P(TIME," ")
  ..N CLR S CLR="red"
  ..I $$^%L1DC(DAT,3)<$H S CLR="yellow"
  ..W "<br><span style=""color:"_CLR_";font-size:"_$$^W3FSZ(14)_""" >"
  .. W $$^%W1DICT("CALLTO")_"<br>"_DAT
  .. I '$$1024^W4WDSCR W " "_$$H2U^%L1FRM($$^%L1DC(DAT,9))_"`"
  .. W "<br>"_$P(TIME," ",2)
  ..W "</span>" 
  ;
  W "<input id=""chkready"_N_""" type=""checkbox"" "
  W " style=""display:none"" "
  I $$READY(N) W "  checked=""checked"" "
  W "  onClick=""ClickReady('"_N_"',this)"" />"
  W "<label id =""lbready"_N_""" for=""chkready"_N_""">"
   N RZ S RZ=35
   I '$$READY(N) W "<img src=""w4chkboxn.png"" height="""_RZ_""" width="""_RZ_"px"">"
   I $$READY(N) W "<img src=""w4chkboxc.png"" height="""_RZ_""" width="""_RZ_"px"" >"
  W "</label><br>"
  W "<span id=""timeready"">"_$$TIMEREADY(N)_"</span>"
  ; 
  I '$$DELORD(N) D
  . D PRINTDOC
  I $$I^W4PIZUL(N) D
  . W "<span style=""color:brown;font-weight:bold"">"_$$^%W1DICT("PIZULOF")_"<BR>"_$$I^W4PIZUL(N)_"</span>"
  W "</td>",!
 Q
 ;
TDCALL ;
 W "<td align=""center"" id=""call"_N_""" "
 W ">"
  W "<input id=""chkcall"_N_""" type=""checkbox"" "
  W " style=""display:none"" "
  I $$CALL2CL(N) W "  checked=""checked"" "
  W "  onClick=""ClickCall('"_N_"',this)"" />"
  W "<label id =""lbcall"_N_""" for=""chkcall"_N_""">"
   N RZ S RZ=35
   I '$$CALL2CL(N) W "<img src=""w4chkboxn.png"" height="""_RZ_""" width="""_RZ_"px"">"
   I $$CALL2CL(N) W "<img src=""w4chkboxc.png"" height="""_RZ_""" width="""_RZ_"px"" >"
  W "</label><br>"
  W "<span id=""timecall"">"_$$TIMECALL(N)_"</span>"
 W "</td>"
 Q
 ;
TDPREP ;
 W "<td align=""center"" id=""prep"_N_""" "
 W ">"
  W "<input id=""chkprep"_N_""" type=""checkbox"" "
  W " style=""display:none"" "
  I $$PREP(N) W "  checked=""checked"" "
  W "  onClick=""ClickPrep('"_N_"',this)"" />"
  W "<label id =""lbprep"_N_""" for=""chkprep"_N_""">"
   N RZ S RZ=35
   I '$$PREP(N) W "<img src=""w4chkboxn.png"" height="""_RZ_""" width="""_RZ_"px"">"
   I $$PREP(N) W "<img src=""w4chkboxc.png"" height="""_RZ_""" width="""_RZ_"px"" >"
  W "</label><br>"
  W "<span id=""timeprep"">"_$$TIMEPREP(N)_"</span>"
 W "</td>"
 Q
 ;
TDSUPPL ;
 W "<td align=""center"" id=""call"_N_""" "
 W ">"
  W "<input id=""chksuppl"_N_""" type=""checkbox"" "
  W " style=""display:none"" "
  I $$SUPPLIED(N) W "  checked=""checked"" "
  W "  onClick=""ClickSuppl('"_N_"',this)"" />"
  W "<label id =""lbsuppl"_N_""" for=""chksuppl"_N_""">"
   N RZ S RZ=35
   I '$$SUPPLIED(N) W "<img src=""w4chkboxn.png"" height="""_RZ_""" width="""_RZ_"px"">"
   I $$SUPPLIED(N) W "<img src=""w4chkboxc.png"" height="""_RZ_""" width="""_RZ_"px"" >"
  W "</label><br>"
  W "<span id=""timecall"">"_$$TIMESUPPL(N)_"</span>"
 W "</td>"
 Q
 ;
CHKSND(N) ;
 I $$1024^W4WDSCR W "<br>",!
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
 I $$DELIS^W4PRM,$G(ORD) D  Q
 .N DATTODAY S DATTODAY=$$^%L1DC($$^W4DZ,1)
 .N DATCB S DATCB=$$DATCB^W4HZMST(ORD)
 .S DATCB=$P(DATCB," ")
 .N TRH,SHAA,SHAAZ,DTCB,DTHZ
 .S TRH=$$TRH^W4HZMST(ORD)
 .S DTHZ=$$^%L1DC(TRH,3)
 .S DTCB=$$^%L1DC(DATCB,3)
 .S SHAA=$$SHAA^W4HZMST(ORD)
 .S SHAAZ=$$SHAAZ^W4PRM
 .I DATCB=DATTODAY,DTCB=DTHZ&(SHAA'<SHAAZ)!((DTHZ=$$^W4DZ+1)&(SHAA<SHAAZ)) D
 ..W "<br>"
 ..W "<span style=""color:darkblue;font-size:"_$$^W3FSZ(14)_";text-decoration:underline"">"
 .. W $$^%W1DICT("TODAY2TODAY")
 ..W "</span>",!
 ;
 N PER S PER=$$PERIOD(DAT,SHAA,IR,$G(ORD))
 I PER=0,'$$SENDEDORD(ORD) D
 .W "<span style=""color:red;font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("NOW!")_"</span>"
 I PER=1 W $$^%W1DICT("TODAY")
 I PER=-1 Q
 I PER>1 D
 .W "<span style=""color:darkblue;font-size:"_$$^W3FSZ(14)_";text-decoration:underline"">"
 .W $$^%W1DICT("FUTURE")
 .W "</span>"
 Q
 ;
PERIOD(DAT,SHAA,IR,ORD)
 N TVAH
 S TVAH=$$THZ^W3TIME(IR)
 I 'TVAH S TVAH=60
 I $$^%L1DC(DAT,3)<+$H Q -1
 I $$^%L1DC(DAT,3)>+$H Q 2
 I $G(ORD),$$DAHUY^W4HZPCHD(ORD) Q 1.5
 I $G(@$$^W4PRM@("TVHKZR")) S TVAH=$G(@$$^W4PRM@("TIMETM"))
 I $$^%L1DC(DAT,3)=+$H,$$MIN(SHAA)-($P($H,",",2)\60)<TVAH Q 0
 I $$^%L1DC(DAT,3)=+$H,$$MIN(SHAA)-($P($H,",",2)\60)>TVAH Q 1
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
 ;
DTHZ(ORD) ;
 N DTHZ S DTHZ=$$^%L1DC($$TRH^W4HZMST(ORD),3)
 N SHAA S SHAA=$$SHAA^W4HZMST(ORD)
 I '$$NIGHT^W4PRM,SHAA<$$SHAAGV S DTHZ=DTHZ-1
 ;
 I $G(%ARG("GLLINK"))="W4LINKDR" D
 .S DTHZ=$$^%L1DC($P($$DATCB^W4HZMST(ORD),"  "),3)
 .S SHAA=$P($$DATCB^W4HZMST(ORD),"  ",2)
 .I '$$NIGHT^W4PRM,SHAA<$$SHAAGV S DTHZ=DTHZ-1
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
 ;
 S MSD=$$GETP^%W1PRM("MSD")
 D ^%W1ARG
 I $G(%ARG("MSDR")) K MSD
 S MKBL=$G(MKBL)
 I $$MY S MKBL=$G(%ARG("MY"))
 ;
 I $$DISPATH D PUT^%W1PRM("DISPATH",$$DISPATH)
 I $$SNDKTC D PUT^%W1PRM("SNDKTC",$$SNDKTC) D KILL^%W1PRM("DISPATH")
 ;
 D ^W4IN ; --> P1DZ
 ;
 I $G(%ARG("MEDAT")) S MEDT=$$^%L1DC(%ARG("MEDAT"),3)
 I $G(%ARG("ADDAT")) S ADDT=$$^%L1DC(%ARG("ADDAT"),3)
 ;
 ;;I '$G(MEDT) S MEDT=P1DZ I $$DISPATH!$$SNDKTC!$G(%ARG("TODAY")) S MEDT=P1DZ-60
 I '$G(MEDT) S MEDT=P1DZ I $$DISPATH S MEDT=P1DZ-60
 I '$G(ADDT) S ADDT=P1DZ+280
 ;
 I $G(%ARG("FUTUREORDS"))="" D
 .S %ARG("FUTUREORDS")=$S($$HD="DAYORDERS"&'$$SF^W4PRM:0,1:1)
 I $G(%ARG("TODAY")),'$G(%ARG("FUTUREORDS")),'$G(%ARG("MY")) S ADDT=P1DZ ; -- 15/03/20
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
 ;;I $G(%ARG("KNDO"))="DEL"!$$DELONLY S %ARG("DELETEDORDS")=1
 I $G(%ARG("KNDO"))="DEL" S %ARG("DELONLY")=1 ; --- 03/11/24
 Q
 ;
KOT ;
 W "<table width=""100%"" border=""0"" dir="""_$$^%W1DIR_""">",!
  W "<tr>"
   W "<td width=""6%""><b>"_$$^%W1DICT("TOTAL")_"</b></td>",!
   D STAT("ORDERQN",SHZ,1)
   I $$SDSAK^W4PRM D STAT("SSOAD",SSOAD,1)
   D STAT("NEWCLIENTS",SNEW,1)
   D STAT("WAITING",SNOSBM,1)
   D STAT("NOSENDED",SNOSHUD,1)
   D STAT("NOPAID",SNOSHUL,1)
   D STAT("NODLV",SNODLV,1)
   ;
   I '$$MGR^W4KOTMLZ,$G(@$$^W4PRM@("TOTDLVMG")),'$$REPTRH D
   .I $$DELIS^W4PRM,$$^W4MYDVN=20!($$^W4MYDVN=22) Q
   .S SPAY=0
   ;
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
 .I $$IFSNDY=2 W "<th width=""5%"">"_$$^%W1DICT("TOPREPAIR")_"</th>"
 .I $$IFREADY D
 ..W "<th width=""6%"">"_$$^%W1DICT("READY?")_"</th>"
 .I $$IFCALL2CL W "<th width=""5%"">"_$$^%W1DICT("CALLTO")_"</th>"
 .I $$IFSNDY W "<th width=""5%"">"_$$^%W1DICT("SUPPLIED")_"</th>"
 .W "<th width=""10%"">"_$$^%W1DICT("SENDEDTIME")_"</th>"
 W "</tr>",!
 Q
 ;
TOT ;
 N DV S DV=$$^W4MYDVN
 ;;I $$DELIS^W4PRM,",21,25,26,27,28,30,"[(","_DV_",") Q
 I '$$MGR^W4KOTMLZ,$G(@$$^W4PRM@("TOTDLVMG")),'$$REPTRH D
 .I $$DELIS^W4PRM,$$^W4MYDVN=20!($$^W4MYDVN=22) Q
 .S (SHNH,SDMS,SNEWHN,SNEWDM,SNEWPAY,SPAY,SSOAD)=0
 .
 .N RST S RST="" F  S RST=$O(SMSD(RST)) Q:RST=""  D
 ..S SMSD(RST,"D")=0
 ..S SMSD(RST,"S")=0
 .
 .N SUGT S SUGT="" F  S SUGT=$O(SCODTS(SUGT)) Q:SUGT=""  D
 ..S SCODTS(SUGT,"S")=0
 .
 .N MKR S MKR="" F  S MKR=$O(SMKR(MKR)) Q:MKR=""  D
 ..S SMKR(MKR,"S")=0
 ;
 W "<tr class=""trtd"" "
 W " style=""font-size:"_$$^W3FSZ(20,1)_";background-color:yellow"""
 W ">"
  W "<td>&nbsp;"
  W $$^%W1DICT("TOTAL")
  W "</td>",!
  ;
  W "<td>",!
   W "<table width=""100%"">"
    W "<tr class=""trtd"" style=""font-size:"_$$^W3FSZ(20,1)_""">",!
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
 N COLSP S COLSP=2+$$IFREADY+$$IFCALL2CL+$$IFSNDY
  W "<td style=""color:red"" colspan="""_COLSP_""">",!
   W "&nbsp;"_$J($G(SPAY),2,2)_"&nbsp;"
  W "</td>",!
  ;
 W "</tr>",!
 ;
 ;
 I $G(SNEW),'$$REPTRH D
 .W "<tr class=""trtd"" "
 .W " style=""font-size:"_$$^W3FSZ(16)_";background-color:#fafad2"""
 .W "><td>&nbsp;"
 .W $$^%W1DICT("NEWCLIENTS")
 .W "</td>",!
 .W "<td style=""color:brown"">",!
 .W "<table width=""100%""><tr class=""trtd"" style=""font-size:"_$$^W3FSZ(16)_""">",!
 .W "<td width=""50%"">",!
 .W "&nbsp;&nbsp;"_$$^%W1DICT("ORDERQN")_"&nbsp;:&nbsp;"_SNEW
 .W "</td><td style='text-align:center;color:red;font-size:"_$$^W3FSZ(14)_"'>"
 .W $$^%W1DICT("DISCOUNTS")_"&nbsp;:&nbsp;"_$J(SNEWHN,2,2)
 .W "</td>",!
 .W "<td style='text-align:center;font-size:"_$$^W3FSZ(14)_"'>"
 .W $$^%W1DICT("DLVPAY")_"&nbsp;:&nbsp;"_$J(SNEWDM,2,2)
 .W "</td>",!
 .W "</tr></table></td>",!
 .W "<td style=""color:brown"" colspan="""_COLSP_""">",!
 .W "&nbsp;"_$J(SNEWPAY,2,2)_"&nbsp;"
 .W "</td>",!
 .W "</tr>",!
 ;
 I $O(SMSD($O(SMSD(""))))'="" N RST S RST="" F  S RST=$O(SMSD(RST)) Q:RST=""  D
 .W "<tr class=""trtd"" "
 .W " style=""font-size:"_$$^W3FSZ(16)_";background-color:white;color:green"""
 .W "><td>&nbsp;"
 .W $$NAME^W3MSD(RST)
 .W "</td>",!
 .W "<td>",!
 .W "<table width=""100%""><tr class=""trtd"" style=""font-size:"_$$^W3FSZ(16)_";color:green"">",!
 .W "<td width=""50%"">",!
 .W "&nbsp;&nbsp;"_$$^%W1DICT("ORDERQN")_"&nbsp;:&nbsp;"_$G(SMSD(RST,"Q"))
 .W "</td><td style='text-align:center'>"
 .W $$^%W1DICT("DLVPAY")_"&nbsp;:&nbsp;"_$J($G(SMSD(RST,"D")),2,2)
 .W "</td>",!
 .W "</tr></table></td>",!
 .W "<td colspan="""_COLSP_""">",!
 .W "&nbsp;"_$J($G(SMSD(RST,"S")),2,2)_"&nbsp;"
 .W "</td>",!
 .W "</tr>",!
 ;
 I '$$REPTRH N SUGT S SUGT="" F  S SUGT=$O(SCODTS(SUGT)) Q:SUGT=""  D
 .W "<tr class=""trtd"" "
 .W " style=""font-size:"_$$^W3FSZ(16)_";background-color:lightblue;color:darkblue"""
 .W ">"
 .W " <td>&nbsp;"
 .W $$^W3SHOWTS(SUGT)
 .W " </td>",!
 .W " <td>",!
 .W "  <table width=""100%"">"
 .W "   <tr class=""trtd"" style=""font-size:"_$$^W3FSZ(16)_";color:darkblue"">",!
 .W "    <td width=""50%"">",!
 .W "       &nbsp;&nbsp;"_$$^%W1DICT("ORDERQN")_"&nbsp;:&nbsp;"_$G(SCODTS(SUGT,"Q"))
 .W "    </td>",!
 .W "    <td style='text-align:center'>"
 .W "    </td>",!
 .W "   </tr>",!
 .W "  </table>",!
 .W " </td>",!
 .W " <td colspan="""_COLSP_""">",!
 .W "  &nbsp;"_$J($G(SCODTS(SUGT,"S")),2,2)_"&nbsp;"
 .W " </td>",!
 .W "</tr>",!
 ;
 N MKR I '$$REPTRH S MKR="" F  S MKR=$O(SMKR(MKR)) Q:MKR=""  D
 .W "<tr class=""trtd"" "
 .W " style=""font-size:"_$$^W3FSZ(16)_";background-color:orange;color:darkbrown"""
 .W ">"
 .W " <td>&nbsp;"
 .W $$^W3MKR(MKR)
 .W " </td>",!
 .W " <td>",!
 .W "  <table width=""100%"">"
 .W "   <tr class=""trtd"" style=""font-size:"_$$^W3FSZ(16)_";color:darkbrown"">",!
 .W "    <td width=""50%"">",!
 .W "       &nbsp;&nbsp;"_$$^%W1DICT("ORDERQN")_"&nbsp;:&nbsp;"_$G(SMKR(MKR,"Q"))
 .W "    </td>",!
 .W "    <td style='text-align:center'>"
 .W "    </td>",!
 .W "   </tr>",!
 .W "  </table>",!
 .W " </td>",!
 .W " <td colspan="""_COLSP_""">",!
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
 D
 .I '$G(@$$^W4PRM@("MAPSHOW")) Q
 .I '$$MAPLAT^W4MAPPRM(1)!'$$MAPLNG^W4MAPPRM(1)!'$$ZOOM^W4MAPPRM(1) Q
 .D MAPDLV
 ;
 D BACK
 ;
 W "</tr></table>",!
 Q
 ;
MAPDLV ;
 W " <td "
 W ">"
  D BUTTON("rbtmap",$$^%W1DICT("MAPDLV"),"MapDlv()","color:green;font-size:"_$$^W3FSZ(16))
 W "</td>",!
 Q
 ;
BACK ;
 W " <td "
 I $D(BACKALIGN) W BACKALIGN
 W ">"
  D BACKBTN
 W "</td>",!
 Q
 ;
BACKBTN ;
 D BUTTON("rbtback",$$^%W1DICT("BACK"),"Back('"_MSD_"')","color:red;font-size:"_$$^W3FSZ(16))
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
 N OK S OK=0
 N L S L=$O(@$$^W4ORD@(HZM,9999),-1)
 I L,$G(^(L))["\@@" S OK=1
 Q OK
 ;
 N I S I="" F  S I=$O(@$$^W4ORD@(HZM,I)) Q:I=""  I I D  Q:'OK
 .I $G(^(I))'["\@@" S OK=0
 Q OK
 ;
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
  I '$$^W4PIZUL(N) S SHZ=SHZ+$$QN(N),SSOAD=SSOAD+$$SOAD^W4HZMST(N)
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
  .I 'MZM,'CHK,'CA,'ASR Q
  .S SCODTS(CODTS,"Q")=$G(SCODTS(CODTS,"Q"))+1
  ;
  D
  .N RST S RST=$P($G(@$$GLLINK@(N)),"~") Q:'RST
  .S SMSD(RST,"Q")=$G(SMSD(RST,"Q"))+$$QN(N)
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
  N MKR S MKR=$$MKR(N)
  I MKR="" S MKR=99
  S SMKR(MKR,"Q")=$G(SMKR(MKR,"Q"))+$$QN(N)
  S SMKR(MKR,"S")=$G(SMKR(MKR,"S"))+TS
  Q
  ;
SEND2CUST(ORD) ;
 I $$PSL^W4HZMST(ORD) Q 1
 Q 0
 ;
NOSHUL(ORD) ;
 I $J($$TSHL^W4HZMST(ORD),2,2)>$J($$SHUL^W4HZMST(ORD)+$$SHULA^W4HZMST(ORD),2,2) Q 1
 Q 0
 ;
SHOW4COPY(STAM) ;
 Q +$G(%ARG("SHOW4COPY"))
 ;
DIVPSL ;
 W "<div dir="""_$$^%W1DIR_""" width=""100%"">",!
 W " <table border=""0"" width=""100%"">",!
 ;
 I $$DISPATH!$$SNDKTC D SHOWDISPATH W "</table>" Q
 ;
 I $$CALLTO D CALLTOBUT W "</table>" Q
 ;
 W "<tr>" ; ----------------------------- 1 STROKA
  S WD=90 I $$1024^W4WDSCR S WD=84
  W "<td width="""_WD_"%"">"
   W "<table>"
    W "<tr>"
     W "<td>" D FIND W "</td><td>&nbsp;</td>"
     W "<td>"
      D KINDORDS
     W "</td>",!
     ;
     I '$$1024^W4WDSCR W "<td width=""12%"">&nbsp;</td>"
     ;
     D TIMESORT
     ;
     W "<td width=""15%"">&nbsp;</td>"
     ;
     D ASCENDING
     ;
    W "</tr>"
   W "</table>"
  W "</td>"
  W "<td "_$$INV^%W1ALIGN_">"
   D SHOWBTN 
   D SPACE
   D BACKBTN
  W "</td>"
 W "</tr>"
  ;
 W "<tr>" ; --------------------------- 2 STROKA
  W "<td colspan=""2"">"
   W "<table>"
    W "<tr>"
     S TDSPWD=10 I '$$1024^W4WDSCR S TDSPWD=8
     D ORDSOURCE
     D TDSP
     D PAYMKIND
     D TDSP
     W "<td>"_$$^%W1DICT("ORDER")_$$REVAH
       W "<input type=""text"" id=""ordernmb"" size=""10"" maxlength=""12"" onClick=""this.select()"" "
         W $$ONCHANGE
       W "/>"
      W "</td>"
      ;
      D TDSP
      ;
      W "<td "
      W ">"_$$^%W1DICT("AUTHNO")_$$REVAH
       W "<input type=""text"" value="""_$$HB($G(%ARG("HZMLAK")))_""" "
        W "id=""hzmlak"" size=""10"" maxlength=""12"" onClick=""this.select()"" "
        W $$ONCHANGE
       W "/>",!
      W "</td>"
      ;
      D TDSP
      ;
      W "<td "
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
      . W $$ONCHANGE
      .W "/>",!
      W "</td>"
     W "</tr>",!
    W "</table>",!
   W "</td>"
  W "</tr>",!
  ;
  ;;D SRCADR ; -------------------- 3 STROKA -------------------
  ;
  W "<tr>" ; --------------------- 4 STROKA  ------------------
   W "<td colspan=""2"">",!
    W "<table width=""100%"" border=""0"">"
     W "<tr>"
      D PSLCHK
     W "</tr>",!
    W "</table>",!
   W "</td>"
  W "</tr>",!
    ;
 W "</table>",!
 Q
 ;
 ;
SHOWDISPATH ;
 W "<tr>"
  W "<td width=""90%"">"
   W "<table border=""0"">"  
    W "<tr>"
      W "<td>" D FIND W "</td><td>&nbsp;</td>"
      D PSLCHOICE
     ;
      N WD S WD=25 I $$1024^W4WDSCR S WD=10
      W "<td width="""_WD_"%"">&nbsp;</td>"
      ;
      D FULLSHOWRADIO
      ;
      S WD=32 I $$1024^W4WDSCR S WD=27
      I $$REHEV^W4PRM S WD=WD-10
      I $$TAW S WD=$S($$1024^W4WDSCR:42,1:44)
      W "<td width="""_WD_"%"">&nbsp;</td>"
      ;
      D SHOWTAW
    W "</tr>"
   W "</table>"
  W "</td>"
  ;
  N BACKALIGN S BACKALIGN=$$INV^%W1ALIGN
  D BACK
 W "</tr>",!
 
 W "<tr>"
  W "<td width=""90%"">"
   W "<table>"  
    W "<tr>"
      W "<td>"
        W $$^%W1DICT("SHOWALLORDS")
       W "<input type=""radio"" name=""kindsort"" "
        I $G(%ARG("ALLORDS")) W " checked=""checked"" "
        W $$ONCHANGE
       W " />"
       D SPACE
       W $$^%W1DICT("SHOWNOTDLVORDS")
       W "<input type=""radio"" name=""kindsort"" "
         I '$G(%ARG("ALLORDS")) W " checked=""checked"" "
         W $$ONCHANGE
       W " />"
     W "</td>"
 
     W "<td width="""_$S($$1024^W4WDSCR:"4%",1:"17%")_""">&nbsp;</td>"
 
     D TIMESORT
 
     W "<td width="""_$S($$1024^W4WDSCR:"4%",1:"17%")_""">&nbsp;</td>"
 
     D ASCENDING
 
    W "</tr>"
    W "</table>"
  W "</td>"
 
  D PSLSHOW 
 W "</tr>",!
 Q
 ;
 ;
SRCADR ;
  N WD S WD=22
  W "<tr>" ; --------------------- 3 STROKA  ------------------
     W "<td colspan=""2"">"
       W "<table>"
        W "<tr>"
         ;;  W "<td >"_$$^%W1DICT("ADDRESS")_$$NBSP^%L1FRM(2)
         ;;    W "<input type=""text"" id=""addr"" size=""35"" value="""_$$H2U^%L1FRM($$INVH^%L1FRM($G(%ARG("ADDR"))))_""" "
         ;;      W $$ONCHANGE
         ;;    W " />"
         ;;  W "</td>",!
          W "<td >"_$$^%W1DICT("SEARCH")_$$NBSP^%L1FRM(2)
             W "<input type=""text"" id=""search"" size=""35"" "
             W " onClick='this.select()' " 
             W " />&nbsp;"
              D ^W4BUTTON("SrchDn",">","FindText('search',false)","width:25px;height:25px;background-color:lightgrey")
              W "&nbsp;" 
              D ^W4BUTTON("SrchUp","<","FindText('search',true)","width:25px;height:25px;background-color:lightgrey")
           W "</td>",!
         W "</tr>",!
        W "</table>",!
     W "</td>"
  W "</tr>",!    
 Q  ; 
  ;
CALLTOBUT ;
 W "<tr>"
  W "<td width=""5%"">&nbsp;</td>"
  W "<td>"
   W $$^%W1DICT("SHOW3DAYS")_" "
   W "<input type=""radio"" name=""callto"" onClick=""CallTo()"" "_$S($$CALLTO=1:" checked=""checked"" ",1:"")_""">"
  W "</td>"
  W "<td>"
   W $$^%W1DICT("SHOWALLCALLBIDS")_" "
   W "<input type=""radio"" name=""callto"" onClick=""CallTo()"" "_$S($$CALLTO=2:" checked=""checked"" ",1:"")_""">"
  W "</td>"
  W "<td width=""5%"">&nbsp;</td>"
  W "<td>"
   W "<select id=""mkbl"" onChange=""CallTo()"" >",!
    W "<option value=""0"">",! 
     W $$^%W1DICT("CHOICERECEIVER")
    W "</option>",! 
    N OV
    S OV="" F  S OV=$O(@$$^W4GNAME@(OV)) Q:OV=""  D
    .N W4DLVORD S W4DLVORD=""
    .I '$$SHOW^W4HZGMLZ(OV) Q 
    .W "<option value="""_OV_""" ",!
    .I +$G(%ARG("MKBL"))=+OV W " selected=""selected"" "
    .W ">"
    . W $$H2U^%L1FRM($$^W4NAME(OV))
    .W "</option>",!
  W "</td>"
  W "<td width=""5%"">&nbsp;</td>"
  I $$MKRDLV^W4PRM D
  .W "<td>"
  .   W "<select id=""busprv"" onChange=""CallTo()"">",!
  .    W "<option value=""-1"" >"_$$^%W1DICT("CHOICEORDERKIND")_"</option>",!
  .    W "<option value=""0"" "_$$SELKO(0)_" >"_$$^%W1DICT("BUSINESS")_"</option>",!
  .    W "<option value=""1"" "_$$SELKO(1)_" >"_$$^%W1DICT("PRIVATE")_"</option>",!
  .   W "</select>",!
  .W "</td>"
  .W "<td width=""4%"">&nbsp;</td>"
  W "<td>" D BACKBTN W "</td>"
  W "<td width=""6%"">&nbsp;</td>"
  W "</tr>",!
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
 W " <b>"_$$^%W1DICT("RECEIVER")_" : "_$$H2U^%L1FRM($$^W4NAME($G(%ARG("MKBL"))))_"</b>"
 W "</td>",!
 W "<td width=""20%"">&nbsp;</td>"
 Q
 ;
 ;
PSLCHOICE ;
 ;;I $G(%ARG("STAGE")) Q
 I $$TAW!$$SNDKTC D TDSP G PSLCH1
 ;
 W "<td "
  I $$REHEV^W4PRM W " colspan=""2"" "
 W ">" 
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
 .I N>0,$$NOPRES(N) Q
 .W " <option value="""_N_""" ",!
 .I K=1 W " selected=""selected"" "
 .W ">"
 . W $$H2U^%L1FRM(A)
 .W " </option>",!
 ;
 W " </select>",!
 D SPACE
 ;
 I $$REHEV^W4PRM D
 .W "<select id=""rehev"" style=""font-size:"_$$^W3FSZ(14)_""">",!
 .W "<option value=""0"">"_$$^%W1DICT("CHOICECAR")_"</option>",!
 .N N S N="" F  S N=$O(@$$^W4GL("W4CAR")@(N)) Q:N=""  D
 ..W "<option value="""_N_""" >"_$S(N>0:N,1:"")_" "_$$H2U^%L1FRM($$SUGRHV1^W4HZGRHV(N))_"</option>",!
 .W "</select>",!
PSLCH1 ;
 D PSLSBM
 ;
 Q
 ;
 ;
PSLCHK ;
 N TDSPWD
 ;;D PAYMKIND
 ;
 D SHOWSNDORNOORDERS
 ;
 D TDSP
 ;
 D SHOWPAIDORNOORDERS 
 ;
 D TDSP
 ;
 ;
 D DELORDERSONLY
 ;
 D SHOWDELORDERS
 ;
 D SHOWFUTORDERS
 ;
 D SHOWBIDORDERS
 ;
 D SHOWTAW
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
  W $$^%W1DICT("PAYMENTKIND")_$$NBSP^%L1FRM(4)
  D PAYMKIND1^W4DLVORD
 W "</td>"
 Q
 ;
PAYMKIND1 ;
  W "<select id=""paymkind"" "
   W $$ONCHANGE
  W ">",! 
  W "<option value=""ALL"" >"_$$^%W1DICT("ALL")_"</option>",!
  N N S N="" F  S N=$O(@$$^W4GL("W3SUGTS")@(N)) Q:N=""  D
  .N A S A=$G(^(N)) 
  .W "<option value="""_N_""" "
  .I $G(%ARG("SUGTS"))=N W " selected=""selected"" "
  .W ">"_$$H2U^%L1FRM(A)_"</option>",!
  W "</select>",!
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
 ;
 ;
DELORDERSONLY ;
 W "<td>" 
 W $$^%W1DICT("DELETEDONLY")_"&nbsp;"
 W "<input type=""radio"" id=""delonly"" "
 I $G(%ARG("DELONLY")) W " checked=""checked"" "
 W "onClick=""DelOnly()"" "
 W " />"
 W "</td>"
 Q
 ;
TIMESORT ;
 W "<td "
  ;;I $$1024^W4WDSCR W "colspan=""2"" "
   W "colspan=""2"" "
 W ">"
  W $$^%W1DICT("TIMESORT")
  W "<input type=""radio"" name=""timesort"" "
   I $G(%ARG("TIMESORT"))=1 W " checked=""checked"" "
   W $$ONCHANGE
  W " />"
  D SPACE
  W $$^%W1DICT("ORDERSORT")
  W "<input type=""radio"" name=""timesort"" "
   I $G(%ARG("TIMESORT"))=2 W " checked=""checked"" "
   W $$ONCHANGE
  W " />"
  D SPACE
  D
  .W $$^%W1DICT("ADRSORT")
  .W "<input type=""radio"" name=""timesort"" "
  . I $G(%ARG("TIMESORT"))=3 W " checked=""checked"" "
  . W $$ONCHANGE
  .W " />"
 W "</td>"
 Q
 ;
ASCENDING ;
 W "<td "
  W "colspan=""4"" "
 W ">"
  W $$^%W1DICT("FROMOLD2NEW")
  W "<input type=""radio"" name=""sortasc"" "
   I $G(%ARG("ASCENDING")) W " checked=""checked"" "
   W $$ONCHANGE
  W " />"
  I '$$1024^W4WDSCR D SPACE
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
  D SHOWBTN
 W "</td>",!
 Q
 ;
FIND ;
 I $$^W4TABLET=2 Q
 W "<img src=""w4find.png"" onClick=""SearchText()"" style=""cursor:pointer;width:"_$$^W4KF(25)_"px;height:"_$$^W4KF(25)_"px"" />"
 Q
SHOWBTN ;
 D BUTTON("show",$$^%W1DICT("SHOW")_"&nbsp;","ShowOrds()","color:brown;font-size:"_$$^W3FSZ(16))
 Q
 ;
PSLSBM ;
 I $$TEAV^W4PRM,$$PAPJ^W4PRM Q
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
 I PRM D  Q $S($$TAKEAWAY^W4HZMST(HZ):3,1:2)
 .S @$$^W4ORD@(HZ,"READY")=$H
 .
 .I $$IFSNDY,'$$PAPJ^W4PRM D
 ..N PREPTIME S PREPTIME=$G(@$$^W4PRM@("PREPTIME"),5)
 ..D WR2SNDY(JB,HZ,PREPTIME) 
 .
 .I $$MAIL2SMS^W4PRM D
 ..J MAIL2SMS^W4SNDSMS(JB,HZ)
 ;
 I $$TRICKER^W4PRM(HZ) D
 .J ^W4TRICKR(JB,HZ,"COMPLETE")
 ;
 K @$$^W4ORD@(HZ,"READY")
 Q 1
 ;
 ;
SETCALL(PRM) ;
 D PUT^%W3DEB("W4DLVORD-SETCALL","PRM=PRM")
 N HZ
 S HZ=$P(PRM,";",2) Q:HZ'>0 0
 I '$$^W4HZFULL(HZ) Q 0
 N ER S ER=0
 I PRM S @$$^W4ORD@(HZ,"CALL2CL")=$H Q 1
 K @$$^W4ORD@(HZ,"CALL2CL")
 Q 1
 ;
SETPREP(PRM) ;
 D PUT^%W3DEB("W4DLVORD-SETPREP","PRM=PRM")
 N HZ
 S HZ=$P(PRM,";",2) Q:HZ'>0 0
 I '$$^W4HZFULL(HZ) Q 0
 N ER S ER=0
 ;
 I PRM D  Q 1
 .S @$$^W4ORD@(HZ,"PREP")=$H
 .I $$IFSNDY=2,'$$TAKEAWAY^W4HZMST(HZ) D CR^WQDLV(HZ)
 ;
 I $$IFSNDY'=2 K @$$^W4ORD@(HZ,"PREP")
 Q 1
 ;
SETSUPPL(PRM) ;
 D PUT^%W3DEB("W4DLVORD-SETSUPPL","PRM=PRM")
 N HZ
 S HZ=$P(PRM,";",2) Q:HZ'>0 0
 I '$$^W4HZFULL(HZ) Q 0
 N ER S ER=0
 I PRM S @$$^W4ORD@(HZ,"SUPPLIED")=$H Q 1
 K @$$^W4ORD@(HZ,"SUPPLIED")
 Q 1
 ;
SNDORD(PRM) ;
 N (JB,%ARG,%REM,PRM)
 K @$$^W4MAIN("TMPER")
 D ^W4IN
 D PUT^%W3DEB("W4DLVORD-SNDORD","PRM=PRM")
 N REHEV S REHEV=$P(PRM,";",2)
 I '$$SNDKTC S PSL=$P(PRM,";") Q:'PSL
 S ZMANS=$$T^%L1TIME($P($H,",",2))
 ;
 I '$$SNDKTC D
 .S HZ="" F  S HZ=$O(@$$^W4MAIN("TMPDLV")@(HZ)) Q:HZ=""  D SGPSL(HZ,PSL,REHEV)
 ;
 I $$SNDKTC D
 .S HZ="" F  S HZ=$O(@$$^W4MAIN("TMPDLV")@(HZ)) Q:HZ=""  D
 ..I $$HZM^W4MSL(HZ),$$FUTUREDT^W4HZMIT(HZ) Q
 ..D TV^W4HZM(HZ,JB)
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
 .I $$TMMSL^W4PRM,$$NOTM^W4PRM,'$$TAKEAWAY^W4HZMST(HZM) Q  ; -- 04/05/23,19/04/23
 .I $$SF^W4PRM,PSL=1!(PSL=19) Q
 .;;S ^AA("W4DLVORD","PSL",PSL)=PSL
 .I $G(@$$^W4PRM@("NOPCTM")) Q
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
FGCOLOR(ORD) ;
 I $$DELORD(ORD) Q "red"
 I $$NIGHT(ORD) Q "orange"
 Q "black"
 ;
 ;
BGCOLOR(ORD) ;
 I $$DELORD(ORD) W " style=""background-color:black;color:red""" Q
 I $$^W4HZMH(ORD) W " style=""background-color:96CE98;color:black""" Q
 I $$FAXORD(ORD) W " style=""background-color:yellow""" Q
 I $$DELIS^W4PRM,$P($$DATCB^W4HZMST(ORD)," ")=$$TRH^W4HZMST(ORD) D
 .W " style=""background-color:#DDFFDD""" Q  ; -- LIGHTGREEN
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
 I $$NIGHT(ORD) D  Q
 .S FGCOLOR="orange"
 .W " style=""background-color:darkblue;color:"_FGCOLOR_"""" 
 ;
 I $$DTHZ(ORD)>$H W " style=""background-color:c0d2ec""" Q  ; -- FUTURE
 I $$TAKEAWAY^W4HZMST(ORD) W " style=""background-color:orange""" Q
 Q
 ;
 ;
KINDORD(STAM) ;
 I $G(%ARG("ORDKIND"))="" Q "NOSENDED"
 Q $G(%ARG("ORDKIND"))
 ;
KNDO(STAM)
 Q $G(%ARG("KNDO"))
 ;
DELONLY()
 Q $G(%ARG("DELONLY"))
 ;
SETPSL(PSL) ;
 D PUT^%W1PRM("PSL",PSL)
 Q
 ;
MY(STAM) Q $G(%ARG("MY"))
 ;
CMPR(HZ,NCA) ;
 Q $$^W4SRCCA(HZ,NCA)
 ;
 ;
SGPSL(HZ,PSL,REHEV) ;
 I $G(HZ)'>0 Q
 I '$$^W4HZFULL(HZ) Q
 I $G(@$$^W4GL("P1SL")@(PSL))="zgwl",'$$TAKEAWAY^W4HZMST(HZ) Q
 I $$FUTUREDT^W4HZMIT(HZ),PSL<0,$$TAKEAWAY^W4HZMST(HZ) Q; -- 11.03.26
 ;
 I $$CODTS^W4HZMST(HZ)=4,'$D(@$$^W4ORD@(HZ,"CB","ASR")),$$ITRA^W4HZMST(HZ) D
 .N P1TNOPR S P1TNOPR="" ;;I $G(PSL)>0&$G(@$$^W4PRM@("2TM")) S P1TNOPR=""
 .D SGASR(HZ)
 ;
 I '($$CLOSE^W4HZMST(HZ)#2) S @$$^W4ORD@(HZ,"S")=$G(@$$^W4ORD@(HZ,"S"))+$$QN(HZ)
 ;
 I '$$ITRA^W4HZMST(HZ),PSL<0 D  ; -- HADP HESH TAW
 .N P1TNOPR,BLIPR
 .;; '$D(@$$^W4ORD@(HZ,"ETHB","PC")) ; -- 25.12.23
 .;;I $$SHUL^W4HZMST(HZ),'$$MSHHBNOW^W4PRM,'$D(@$$^W4ORD@(HZ,"ETHB","PC")) D ^W4PCHB(HZ,1)
 .I '$$MSHHBNOW^W4PRM D
 ..N MKR,SHUL,SHULA S MKR=1
 ..S SHUL=$$SHUL^W4HZMST(HZ)
 ..S SHULA=$$SHULA^W4HZMST(HZ)
 ..I '$$NCAB^W4HZMST(HZ) S MKR=1
 ..I SHULA,$D(@$$^W4ORD@(HZ,"ETHB2")) S MKR=0
 ..I SHUL,$D(@$$^W4ORD@(HZ,"ETHB","PC")) S MKR=0
 ..I SHUL,'$D(@$$^W4ORD@(HZ,"ETHB","PC")) S MKR=1
 ..D ^W4PCHB(HZ,MKR)
 .
 .N STTM S STTM=$G(@$$^W4ORD@(HZ,"TM"))
 .I STTM="" D
 ..S @$$^W4ORD@("TM")="-1\"_$H
 ..I '($$CLOSE^W4HZMST(HZ)#2) S @$$^W4ORD@(HZ,"S")=$G(@$$^W4ORD@(HZ,"S"))+1
 .
 .D SETCLOSE^W4HZMST(HZ)
 ;
 I '$$PSL^W4HZMST(HZ) D
 .D PUT^W4HZMST(HZ,"PSL",PSL)
 .I $$REHEV^W4PRM D PUT^W4HZMST(HZ,"REHEV",$G(REHEV))
 .
 .I $$NEWMLY^W4PRM D
 ..N HZM,W4MLREST S HZM=HZ,W4MLREST="" D PLU1^W4HZMPC
 ;
 I $$ZMANS^W4HZMST(HZ)="" D PUT^W4HZMST(HZ,"ZMANS",$$T^%L1TIME($P($H,",",2)))
 ;
 I PSL>0 D
 .I $$TRICKER^W4PRM(HZ) D
 ..I $D(WQDLV) D ^W4TRICKR(JB,HZ_"<>"_PSL,"WAY") Q
 ..J ^W4TRICKR(JB,HZ_"<>"_PSL,"WAY")
 .D
 ..I $$TM^W4HZMST(HZ),$$PSL^W4HZMST(HZ)=9999 D  Q
 ...S $P(@$$^W4ORD@(HZ,"TM"),"\")=PSL Q
 ...L +@$$^W4GL("P1MSL"):1
 ...K @$$^W4GL("P1MSL")@(P1DZ,9999,HZM)
 ...S @$$^W4GL("P1MSL")@(P1DZ,PSL,HZM)=$H
 ...L -@$$^W4GL("P1MSL")
 ..
 ..D PUTTM(HZ,PSL)
 ..;
 ..I $$TIPCB^W4PRM D
 ...N STIP S STIP=0 
 ...N N S N="" F  S N=$O(@$$^W4ORD@(HZ,"CB","V",N)) Q:N=""  D
 ....S RESTIP=$$^W4TIPCB(HZ,N)
 ;
 D  ;
 .I $$TAKEAWAY^W4HZMST(HZ),$$SF^W4PRM D
 ..J SNDTAW(JB,HZ)
 .
 .I '$$ITRA^W4HZMST(HZ) D  D SETCLOSE^W4HZMST(HZ)
 ..I $$NOTM^W4PRM Q  ; -- 19/12/22
 ..;;I $$NOTM^W4PRM,$$SHUL^W4HZMST(HZ),'$$TAKEAWAY^W4HZMST(HZ) K P1TNOPR D ^W4PCHB(HZ,1) Q
 ..N LKHN S LKHN=$$NMB^W4HZMST(HZ) Q:'LKHN  Q:$$IFHBMAIL^W4L(LKHN) ; ***
 ..;;I '$$TAKEAWAY^W4HZMST(HZ),$$MAIL2SMS^W4PRM Q  ; --> 28/06/21
 ..N EMAIL S EMAIL=$$EMAIL^W4HZMST(HZ)
 ..I EMAIL["@",(EMAIL["."),$$SND2EMAIL^W4PRM!$$IFHBMAIL^W4L(LKHN) Q
 ..N P1TNOPR,BLIPR
 ..I $$SF^W4PRM,$$SHUL^W4HZMST(HZ),'$$TAKEAWAY^W4HZMST(HZ) D ^W4PCHB(HZ,1)
 .;
 .I $$MAIL2SMS^W4PRM,'$$TAKEAWAY^W4HZMST(HZ) D  Q
 ..J MAIL2SMS^W4SNDSMS(JB,HZ)
 .
 .I $$SND2EMAIL^W4PRM D  Q
 ..J SNDMAIL(JB,HZ)
 Q
 ;
 ;
SGASR(HZM) ;
 N (JB,%ARG,HZM,P1TNOPR,BLIPR)
 S ASRL=$$ITRA^W4HZMST(HZM)
 S (LKHN,CUSN)=$$NMB^W4HZMST(HZM)
 S LKAH=$$AH^W4L(LKHN)
 S LKHNH=0
 I LKAH,'$$HNH^W4HZMST(HZM) D
 .S LKHNH=$J(ASRL*LKAH*.01,2,2)
 .S ASRL=ASRL-LKHNH
 S LKHR=$$LKHR^W4L(LKHN)
 S HRA=""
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
WR2SNDY(JB,HZ,TIM) ;
 N CMD,FLOU
 S FLOU="sndyou"_JB_"_"_HZ
 S CMD="curl -m 30 --request POST "
 S CMD=CMD_" --url https://sendimanapi.com/delivery/updateDeliveryPreparationTime "
 S CMD=CMD_" --header 'Authorization: Basic "_$G(@$$^W4PRM@("SNDY","PW"))_"'"
 S CMD=CMD_" --header 'Content-Type: application/json'"
 S CMD=CMD_" --data '{ "
 S CMD=CMD_"""order_id"": """_HZ_""","
 S CMD=CMD_"""cook_time"": """_TIM_""","
 S CMD=CMD_"""rest_username"": """_$$REST^WQDLV(HZ)_""""
 S CMD=CMD_" }'"
 S CMD=CMD_" > "_FLOU
 ;
 ZSY CMD
 ;
 I $$IFSNDY D
 .N A,DZ S DZ=$$^W4DZ
 .S @$$^W4GL("SNDY")@(DZ,HZ)=CMD
 .S @$$^W4GL("SNDY")@(DZ,HZ,"ZSY")=$ZSY
 .I '$$EXIST^%L1ZOS(FLOU) Q
 .C FLOU O FLOU:(REWIND:READONLY)
 .U FLOU R A C FLOU
 .S @$$^W4GL("SNDY")@(DZ,HZ,"RES")=A
 .S @$$^W4ORD(HZ)@(HZ,"SNDYPREP")=A
 Q
 ;
 ;
SNDMAIL(JB,ORD,NOW)
 N (JB,%ARG,ORD,NOW)
 Q:'$G(ORD)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N RES,EMAIL,LKHN,NOM
 S EMAIL=$$EMAIL^W4HZMST(ORD)
 Q:EMAIL'["@"!(EMAIL'[".")
 S LKHN=$$NMB^W4HZMST(ORD) Q:'LKHN
 ;
 D  Q:'NOM
 .I $G(NOW) S NOM=+$G(@$$^W4ORD@(ORD,"HBNOW")),VD="HB",ND=NOM Q
 .S NOM=$$NCAB^W4HZMST(ORD)
 .S VD="HZ",ND=ORD
 ;
 H 1
 D SNDMAIL1(ND,NOM,EMAIL,VD,ORD)
 ;
 S EMAIL1=$$EMAIL1^W4L(LKHN)
 I EMAIL1["@",EMAIL1["." D
 .D SNDMAIL1(ND,NOM,EMAIL1,VD,ORD)
 Q
 ;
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
 ;
 I $G(@$$^W4PRM@("NOTM")) S P1TNOPR=""
 I $G(@$$^W4PRM@("MM")),'$G(@$$^W4PRM@("MMTM")) S P1TNOPR=""
 D P1^W4HZTM
 Q
 ;
NOPRES(SL) ;
 I '$G(@$$^W4PRM@("BDNOCHSL")) Q 0
 N OV S OV=$$OV^W4SL(SL)
 I OV,'$$PRES^W4SL(SL) Q 1
 I OV,$$PRES^W4SL(SL) Q 0
 ;
 N NM,NM1 S NM=$G(@$$^W4GL("P1SL")@(SL)) I NM="" Q 1
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4GNAME@(N)) Q:N=""  D  Q:OK
 .S NM1=$G(^(N,1))
 .I $$SPA^%L1FRM(NM)=$$SPA^%L1FRM(NM1) S OK=N
 ;
 I OK,$G(@$$^W4GL("FILE")@(OK,"CIO"))'="I" Q 1
 I 'OK,$$SLAU^W4PRM Q 1
 Q 0
 ;
 ;
HD(STAM) ;
 I $$CUSTLASTORDS Q "CUSTLASTORDS<>"_$$CUSTLASTORDS_"<>"_$$LKH^W4L($$CUSTLASTORDS)
 I $$MY,'$$DISPATH,'$$SNDKTC Q "MYORDERS"
 I '$$MY,'$$DISPATH,'$$SNDKTC,$$TOMORROW Q "TOMORROWORDERS"
 I '$$MY,'$$DISPATH,'$$SNDKTC,$G(%ARG("MEDAT"))="" Q "DAYORDERS"
 I $$DISPATH,$$TAW Q "TAKEAWAYORDERS"
 I $$DISPATH,'$$TAW Q "SENDORDERS"
 I $$SNDKTC Q "ORDERS4KTCPRINT"
 Q "ORDLIST"
 ;
PAYCASH(HZM) ;
 N IND,VL
 I $G(HZM)="" Q "0;ORDERERROR"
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
CALL2CL(N) ;
 I $D(@$$^W4ORD@(N,"CALL2CL")) Q 1
 Q 0
 ;
PREP(N) ;
 I $D(@$$^W4ORD@(N,"PREP")) Q 1
 Q 0
 ;
SUPPLIED(N) ;
 I $D(@$$^W4ORD@(N,"SUPPLIED")) Q 1
 Q 0
 ;
IFREADY(STAM) ;
 I '$$SGYOM,'$$SNDKTC,'$$REPTRH Q 1
 Q 0
 ;
IFCALL2CL(STAM) ;
 I '$$SGYOM,'$$SNDKTC,'$$REPTRH,'$$DISPATH,$G(@$$^W4PRM@("CALL2CL")) Q 1
 Q 0
 ;
IFSNDY(STAM) ;
 Q $$SNDY^W4PRM
 ;
TIMEREADY(N) ;
 N TIME S TIME=$G(@$$^W4ORD@(N,"READY")) I 'TIME Q ""
 Q $$T^%L1TIME(TIME)
 ;
TIMECALL(N) ;
 N TIME S TIME=$G(@$$^W4ORD@(N,"CALL2CL")) I 'TIME Q ""
 Q $$T^%L1TIME(TIME)
 ;
TIMEPREP(N) ;
 N TIME S TIME=$$PREP^W4HZMST(N) I 'TIME Q ""
 Q $$T^%L1TIME(TIME)
 ;
TIMESUPPL(N) ;
 N TIME S TIME=$$SUPPLIED^W4HZMST(N) I 'TIME Q ""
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
 W "<td "
 I $G(TDSPWD) W "width="""_TDSPWD_"%"_""" "
 W ">&nbsp;</td>"
 Q 
 ;
PRINTDOC ; 
 W "<table>",!
  W "<tr>"
   W "<td>"
    W "<input id=""btnpcdoc"_N_""" type=""button"" value="""_$$^%W1DICT("PRINT")_""" "
    W " style=""font-size:"_$$^W3FSZ(16)
    I $$DELIS^W4PRM,$G(@$$^W4GL("W4PCDOC")@(N)) W ";background-color:orange"
    W " """
    W " "_$$^W4TOUCH_"=""PrintDocs('"_N_"','"_PRMDB_"')"" />"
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
 I $G(%ARG("ASCENDING"))="" D
 .S %ARG("ASCENDING")=$S($$MY:0,1:'$G(@$$^W4PRM@("DLVN2O")))
 ;
 I $G(%ARG("TIMESORT"))="" S %ARG("TIMESORT")=$S($$MY:2,1:$G(@$$^W4PRM@("TIMESORT"))+1)
 ;
 I $G(%ARG("NOSENDEDORDS"))="" S %ARG("NOSENDEDORDS")=1
 I $G(%ARG("SENDEDORDS"))="" S %ARG("SENDEDORDS")=1
 I $G(%ARG("NOPAIDORDS"))="" S %ARG("NOPAIDORDS")=1
 I $G(%ARG("PAIDORDS"))="" S %ARG("PAIDORDS")=1
 I $G(%ARG("BIDS"))="" S %ARG("BIDS")=1
 I $G(%ARG("FUTUREORDS"))="" D
 .S %ARG("FUTUREORDS")=$S($$HD="DAYORDERS"&'$$SF^W4PRM:0,1:1)
 I $$KNDO="TAW" S %ARG("SHOWTAW")=1
 I $G(%ARG("SHOWTAW"))="" S %ARG("SHOWTAW")='$G(@$$^W4PRM@("NOVWTAW"))
 I $$TOMORROW D
 .I $G(%ARG("DELETEDORDS"))="" D
 ..S %ARG("DELETEDORDS")=+$$SHOWDEL^W4PRM
 .I $G(%ARG("BIDS"))="" S %ARG("BIDS")=0
 
 I $G(%ARG("DELETEDORDS"))="" D
 .S %ARG("DELETEDORDS")=$S($$SHOWDEL^W4PRM!$$DELONLY!($$KNDO="DEL"):1,$G(%ARG("MY"))&'$$DELIS^W4PRM:1,1:0)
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
 N (JB,%ARG,%REM,MDB)
 S N="",I=0 F  S N=$O(@$$^W4MAIN("VIB")@(N)) Q:N=""  D
 .S I=I+1 I '(I#5) H 1
 .S HZM=$$HZ(N)
 .I $$DEL^W4DEL(HZM) Q
 .I '$$ALL2MSL^W4PRM S A=$$PRINTBON^W4MENUBT(HZM_";;;"_MDB) Q
 .D HZMMSL^W4HZMIT
 Q 
 ;
PRINTALLKOTMDB ; 
 N PRN S PRN=$G(@$$^W4PRM@("MDBKOT")) Q:'PRN
 N N,HZ S N="",I=0 F  S N=$O(@$$^W4MAIN("VIB")@(N)) Q:N=""  D
 .S I=I+1 I '(I#5) H 1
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
 ;;I $$SF^W4PRM,TIMECB>16!(TIMECB<8) Q 1
 ;
 N OK S OK=0
 I $$MAAD^W4PRM D  I OK Q OK
 .N DT S DT=$$^%L1DC($$TRH^W4HZMST(ORD),3)
 .I DT-DTCB>1 Q
 .I TIMECB*60+$P(TIMECB,":",2)>(18*60)&($$^%L1DC(DTCB,8)=5) S OK=1 Q
 .I $$^%L1DC(DTCB,8)>5 S OK=1 Q
 ;
 I $G(@$$^W4PRM@("ASH","MASOF"))=1702132,(TIMECB*60+$P(TIMECB,":",2))>1290&($$^%L1DC(DTCB,8)=5)!($$^%L1DC(DTCB,8)>5) Q 1  ; -- BAR LEHEM
 ; 
 N DTT,DTT1 S DTT=$$^%L1DC($$TRH^W4HZMST(ORD),3)
 S DTT1=$$^%L1DC($$TRH^W4HZMST(ORD),8)
 I $$DELIS^W4PRM,$G(%ARG("MEDAT")),$G(%ARG("MEDAT"))=$G(%ARG("ADDAT")) D
 .N DT S DT=$$^%L1DC(%ARG("MEDAT"),3)
 .I DTT=DT,DTCB=(DT-1)&(DTT1'=1)!(DTCB=(DT-2)&(DTT1=1)),TIMECB>13 S OK=1 Q
 ;
 Q OK 
 ;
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
CALLTO(STAM) ; 
 Q $G(%ARG("CALLTO"))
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
SNDTAW(JB,HZ) ;
 N PRM
 S PRM=HZ_";Your Order is ready;"_EMAIL_";2;"
 ;
 S RES=$$EMAILCONT^W4EMAIL(PRM)
 Q
 ;
SELKO(VL) ;
 I +$G(%ARG("BUSPRV"))=VL Q " selected=""selected"" "
 Q ""
 ;
MKR(N) 
 N MKR S MKR=$$MKRDLV^W4HZMST(N)
 I $$WOLT^W4HZPCHD(N) S MKR=18
 Q MKR 
 ; 
VIS(ORD) ; 
 N TMP S TMP=$$^W4MAIN("TMP")
 N OK S OK=0
 N N S N="" F  S N=$O(@TMP@(N)) Q:N=""  D  Q:OK
 .I $$SPA^%L1FRM($E(N,10,18))=ORD S OK=1
 Q OK
 ;
CHNSURE(PRM) ; 
 N ORD,VL 
 S ORD=$P(PRM,";"),VL=$P(PRM,";",2)
 I 'ORD Q "NOORD" 
 N VLOLD S VLOLD=$P($G(@$$^W4GL("W4SURE")@(ORD)),"\")
 S @$$^W4GL("W4SURE")@(ORD)=VL_"\"_$H_"\"_VLOLD
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
