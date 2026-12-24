W3ORDLS(OPT) ; [ 07.04.26 17:12 ] [ 27.03.26 14:03 ] [ 02.02.25 12:21 ] 
 ; ===      OPT=PC     ===
 ; --- OPT=0 -- ; w3ordls : from w3member -> ListOrd() - COPY
 ;
 ; --- OPT=1 -- NO SUBMIT ORDER LIST FOR RESTAURANT ; w3rcvhd -> SbmRadio -> w3rcvord PC=1
 ; --- OPT=2 -- SUBMIT ORDER LIST FOR RESTAURANT ;w3rcvhd -> SbmRadio -> w3rcvord PC=2
 ; --- OPT=3 -- DELETE ORDER LIST FOR RESTAURANT ;w3rcvhd -> SbmRadio -> w3rcvord PC=3
 ; --- OPT=4 -- ALL ORDERS
 ;        WITH PHONE  - UNREGISTER CUSTOMER REPORT ; w3guest -> ShowStat -> w3rcvord (PC=4, PHONE,HOME)
 ;        WITH CODE - REGISTER CUSTOMER REPORT ; - w3member
 ;        WITHOUT CODE,PHONE  - RESTAURANT REPORT ; -- w3rcvhd -> SbmRadio -> w3rcvord PC=4
 ;-------------------------------------------------------
 N (JB,CODE,OPT,MEDAT,ADDAT,HOME,PHONE,%ARG,LKH,LKHR,SUGT,%REM)
 D KILL^%W1PRM("W3ORDLSCURDATE")
 Q:$$SHOW=0
 I $$GETP^%W1PRM("TOTALSONLY")="",$G(%ARG("MEDAT")),$H-%ARG("MEDAT")>20,$G(%ARG("ADDAT"))-%ARG("MEDAT")>20 D
 .D PUT^%W1PRM("TOTALSONLY",1)
 .W "<script>",!
 . W "TotalsOnly()",!
 .W "</script>",! 
 ;
 S MSD=$$GET^%W1PRM("MSD")
 I $G(%ARG("MSDR")) K MSD
 ;;S ^WO=$G(^WO)+1
 ;;W "OPT="_OPT_"  ^WO="_^WO,!
 D PUT^%W3DEB("W3ORDLS","OPT=OPT & MEDAT=MEDAT & ADDAT=ADDAT & MSD=MSD & CODE=CODE & LKHR=LKHR & ARG=[%ARG")
 I '$G(JB) Q
 ;ZWR %ARG
 I '$G(OPT),'$G(PHONE),$$NOCODE Q
 ;;W 2,!
 ;
 K ^[$$^W3MAIN]TMPORDB(JB)
 I $D(^[$$^W3MAIN]TMPORD(JB)) M ^[$$^W3MAIN]TMPORDB(JB)=^[$$^W3MAIN]TMPORD(JB)
 K ^[$$^W3MAIN]TMPORD(JB)
 S W3ORDLS("JB")=JB
 S GL=$$^W3ORD
 ;
 ;W "%REM="_$G(%REM)
 I $G(%REM) D PUT^%W1PRM("REM",%REM)
 W "<div align=""center"">",!
 I '$G(OPT) W "<h2 style=""color:red;font-size:"_$$^W3FSZ(16)_""">"_$$^%W1DICT("CLICK4COPY")_"</h2>",!
 I $G(OPT),'$$DLVWEB^W4DLVCSR,$$SHOW'=2 W "<h2 style=""color:red"">"_$$T^%L1TIME($P($H,",",2))_"</h2>",!
 ;;W "<br>",!
 ;;W 3,!
 S DRC=-1 ;;I '$G(OPT) S DRC=-1
 I $$SHOW=2 S DRC=1
 ;
 S TXTMRQ=""
 I $G(%ARG("MSDR")) D CRARRMSD(%ARG("MSDR"))
 I $G(%ARG("ORDER")) D CRVIBIN G TB
 ;
 I '$$REPORT D CRVIB(1)
 I $$REPORT D CRVIBIN
 ;
 ;;I $G(%ARG("ORDER")) G TB
 ;
 I $G(%ARG("DLVFND"))=2 D
 .N LKH,LKH1 S LKH=$G(%ARG("LKH")),LKH1="" Q:LKH=""
 .S LKH1=$$H2U^%L1FRM($$LKH^W4L(LKH))
 .W "<span style=""color:brown; font-weight:bold;font-size:"_$$^W3FSZ(14)_""">"
 . W $$^%W1DICT("CUSTOMER")_" "_LKH_" "_LKH1_"<br><br>",!
 . W $$^%W1DICT("MEDATE")_" "_$ZD($G(%ARG("MEDAT")),"DD.MM.YY")
 . W $$NBSP^%L1FRM(5)
 . W $$^%W1DICT("ADDATE")_" "_$ZD($G(%ARG("ADDAT")),"DD.MM.YY")
 .W "</span><br>",!
 ;
 I $$SHOW'=2 D
 .W "<table width=""100%"" border=""0"" dir="""_$$^%W1DIR_""">"
 . W "<tr>"
 .  W "<td width=""6%""><b>"_$$^%W1DICT("TOTAL")_"</b></td>",!
 .  D STAT("ORDERQN",SHZ,1)
 .  D STAT("NEWCLIENTS",SNEW,1)
 .  D STAT("FAXQN",SFAX,1)
 .  D STAT("WAITING",SNOSBM,1)
 .  D STAT("NOSENDED",SNOSHUD,1)
 .  D STAT("NOPAID",SNOSHUL,1)
 .  D STAT("NODLV",SNODLV,1)
 .  I '$$SF D
 .  .D STAT("TOPAY",$J($G(SPAY),2,2),1)
 . W "</tr>"
 .;
 .I '$G(%ARG("MKR")),$$SHOW'=2 D
 ..N M S M="" F  S M=$O(SHZ(M)) Q:M=""  I $G(SHZ(M)) D
 ...W "<tr>"
 ... W "<td><b>"_$$^W3MKR(M)_"</b></td>",!
 ... D STAT("ORDERQN",SHZ(M))
 ... D STAT("NEWCLIENTS",$G(SNEW(M)))
 ... W "<td>&nbsp;</td>",!
 ... W "<td>&nbsp;</td>",!
 ...I '$$SF D
 .... D STAT("DLVPAY",$J($G(SDMS(M)),2,2))
 .... D STAT("TOPAY",$J($G(SPAY(M)),2,2))
 ...W "</tr>",!
 ;
 I $G(SHZMH),$$SHOW'=2 D
 .W "<tr>"
 .W "<td width=""6%""><b>"_$$^%W1DICT("TOTAL")_"</b></td>",!
 .D STAT("PRICEOFFERS",SHZMH,1)
 .W "</tr>",!
  ;
 D FINDTEXT
 ;
 W "</table>",!
 ;
 I $$SHOW=2 D
 .D ^W4BTN("TOFULLSCREEN","ToFullScreen('"_$G(%ARG("MSDR"))_"')","BLUE")
 .W "<br>",!
TB ; 
 S FIRSTLINE=1
 W "<table id=""TblOrd"" dir="""_$$^%W1DIR_""" class=""vw"" style=""background-color:white;color:black"" border=1 cellpadding=""0"" cellspacing=""0"" width=""100%"" >",!
 W "<tr>",!
 W "<th>"_$$^%W1DICT("ORDERNUMBER")_"</th>"
 W "<th>"_$$^%W1DICT("CUSTOMERDETAILS")_"</th>"
 W "<th>"_$$^%W1DICT("TOTAL")_"</th>"
 I $G(OPT) D
 .W "<th width=""10%"">"_$$^%W1DICT("SUBMITTIME")_"</th>"
 W "</tr>",!
 ;
 ;;I $G(HOME) S MEDAT=+$H,ADDAT=MEDAT+10
 ;
 I $G(%ARG("ORDER")) D  G EN ;; G TOT
 .I '$D(^[$$^W3MAIN]W3LINK(%ARG("ORDER"))) Q
 .N MSDHZ S MSDHZ=$P(^[$$^W3MAIN]W3LINK(%ARG("ORDER")),"~") Q:'MSDHZ
 .I $G(MSD),MSDHZ'=MSD Q
 .I $G(%ARG("MSDR")),'$$BLNG2MSDR(%ARG("MSDR"),MSDHZ) Q
 .N JB S W3ORDLS=%ARG("ORDER"),JB=W3ORDLS D SHOWORD(MSDHZ,%ARG("ORDER"),0)
 ;
 I $$GET^%W1PRM("TOTALSONLY") G TOT
 ;
 D CRVIB(0)
 ;
TOT I $$SHOW=2 G EN
 ;
 W "<tr"
 W " style=""font-size:"_$$^W3FSZ(20)_";background-color:yellow"""
 W "><td>&nbsp;"
 W $$^%W1DICT("TOTAL")
 W "</td>",!
 W "<td>",!
 W "<table width=""100%""><tr style=""font-size:"_$$^W3FSZ(20)_""">",!
 W "<td width=""50%"" style=""color:red"">",!
 W "&nbsp;&nbsp;"_$$^%W1DICT("ORDERQN")_"&nbsp;:&nbsp;"_$G(SHZ)
 ;;N JJ F JJ=1:1:20 W "&nbsp;"
 W "</td><td style=""text-align:center"" >"
 W "<span style='color:green'>"_$$^%W1DICT("DLVPAY")_"&nbsp;:&nbsp;"_$J(SDMS,2,2)_"</span>"
 W "</td>",!
 W "</tr></table></td>",!
 W "<td style=""color:red"" colspan=""2"">",!
 W "&nbsp;"_$J($G(SPAY),2,2)_"&nbsp;"
 W "</td>",!
 W "</tr>",!
 ;
 I '$G(%ARG("MKR")) D
 .N M S M="" F  S M=$O(SHZ(M)) Q:M=""  I $G(SHZ(M)) D
 ..W "<tr"
 ..W " style=""font-size:"_$$^W3FSZ(16)_";background-color:#fafad2"""
 ..W "><td>&nbsp;"
 ..W " <b>"_$$^W3MKR(M)_"</b>",!
 ..W " </td>",!
 ..W " <td style=""color:brown"">",!
 ..W "  <table width=""100%""><tr style=""font-size:"_$$^W3FSZ(16)_""">",!
 ..W "   <td width=""50%"">",!
 ..W "&nbsp;&nbsp;"_$$^%W1DICT("ORDERQN")_"&nbsp;:&nbsp;"_SHZ(M)
 ..W "   </td><td style='text-align:center'>"
 ..W $$^%W1DICT("DLVPAY")_"&nbsp;:&nbsp;"_$J($G(SDMS(M)),2,2)
 ..W "   </td>",!
 ..W "   </tr></table></td>",!
 ..W " <td style=""color:brown"" colspan=""2"">",!
 ..W "  &nbsp;"_$J($G(SPAY(M)),2,2)_"&nbsp;"
 ..W " </td>",!
 ..W "</tr>",!
 ;
 I $G(SNEW) D
 .W "<tr"
 .W " style=""font-size:"_$$^W3FSZ(16)_";background-color:#fafad2"""
 .W "><td>&nbsp;"
 .W $$^%W1DICT("NEWCLIENTS")
 .W "</td>",!
 .W "<td style=""color:brown"">",!
 .W " <table width=""100%""><tr style=""font-size:"_$$^W3FSZ(16)_""">",!
 .W "  <td width=""50%"">",!
 .W "   &nbsp;&nbsp;"_$$^%W1DICT("ORDERQN")_"&nbsp;:&nbsp;"_SNEW
 .W "  </td><td style='text-align:center'>"
 .W $$^%W1DICT("DLVPAY")_"&nbsp;:&nbsp;"_$J(SNEWDM,2,2)
 .W "  </td>",!
 .W " </tr></table></td>",!
 .W " <td style=""color:brown"" colspan=""2"">",!
 .W "  &nbsp;"_$J(SNEWPAY,2,2)_"&nbsp;"
 .W " </td>",!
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
 N SUGT S SUGT="" F  S SUGT=$O(SCODTS(SUGT)) Q:SUGT=""  D
 .W "<tr"
 .W " style=""font-size:"_$$^W3FSZ(16)_";background-color:lightblue;color:darkblue"""
 .W "><td>&nbsp;"
 .W $$^W3SHOWTS(SUGT)
 .W "</td>",!
 .W "<td>",!
 .W "<table width=""100%""><tr style=""font-size:"_$$^W3FSZ(16)_";color:darkblue"">",!
 .W "<td width=""50%"">",!
 .W "&nbsp;&nbsp;"_$$^%W1DICT("ORDERQN")_"&nbsp;:&nbsp;"_$G(SCODTS(SUGT,"Q"))
 .W "</td><td style='text-align:center'>"
 .W "</td>",!
 .W "</tr></table></td>",!
 .W "<td colspan=""2"">",!
 .W "&nbsp;"_$J($G(SCODTS(SUGT,"S")),2,2)_"&nbsp;"
 .W "</td>",!
 ;
EN W "</table>",!
 W "<br>",!
 ;
 W "<table><tr>",!
 I '$G(OPT),'$G(PHONE),$G(MSD) D
 .N PRM S PRM=$$GET^%W1PRM("PRM")
 .W "<td>" D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK"),"Back('"_MSD_"')","font-size:"_$$^W3FSZ(16),"wh29,29") W "</td>",!
 ;
 I $G(OPT)=4,$G(PHONE) D
 .W "<td>" D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK"),"Back()","font-size:"_$$^W3FSZ(16),"wh29,29") W "</td>",!
 ;
 I $G(OPT)=4,$G(%ARG("DLVFND")) D
 .W "<td>" D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK"),"Back2Dlv()","color:red;font-size:"_$$^W3FSZ(16),"wh29,29") W "</td>",!
 ;
 I '$G(PHONE),$$SHOW'=2 D
 .W "<td>" D ROUNDBUT^%W1JS("rbtprint",$$^%W1DICT("PRINTORDERLIST"),"Print('"_OPT_"','"_$G(MEDAT)_"','"_$G(ADDAT)_"','"_$G(CODE)_"')","font-size:"_$$^W3FSZ(16),"wh29,29") W "</td>",!
 W "</tr></table>",!
 W "</div>",!
 W "<br /><br /><br />",!
 K ^[$$^W3MAIN]TMPORD(JB)
 I $D(^[$$^W3MAIN]TMPORDB(JB)) M ^[$$^W3MAIN]TMPORD(JB)=^[$$^W3MAIN]TMPORDB(JB)
 Q
 ;
 ;
CRVIBIN ;
 K SPAY,SHZ,SDMS,SNEW,SHZMH,SFAX
 S (SPAY,SHZ,SHZMH,SFAX,SDMS,SNEW,SNEWDM,SNEWPAY,SDEL,SSBM,SNOSHUD,SNOSBM,SNOSHUL,SNODLV)=0
 S (SPAYM,SHZM,SDMSM)=0 K SMSD,SCODTS
 ;
 I $G(NOPC),'$$REPORT K ^[$$^W3MAIN]TMP($$^%W1JB)
 Q
 ;
 ;
CRVIB(NOPC) ;
 D CRVIBIN
 ;
 N MSDRM
 ;
 I $G(MEDAT),$G(ADDAT),$G(NOPC) F DT=MEDAT:1:ADDAT D
 .D PUT^%W1PRM("W3ORDLSCURDATE",$ZD(DT,"DD.MM.YY"))
 .N HZ,DAT,SHAA,IR,MSDPRM,MSDRPRM
 .;;M ^AA("W3ORDLS-CRVIB","ARRMSD")=ARRMSD
 .S N="" F IJ=1:1 S N=$O(^[$$^W3MAIN]W3LINKD(DT,N),DRC) Q:N=""  H:'(IJ#10000) .5 D
 ..N MSDORD S MSDORD=+$G(@$$^W3ORD@(N,"MSD")) Q:MSDORD=""
 ..;;S ^AA("W3ORDLS-CRVIB","MSDORD",MSDORD)=""
 ..I $G(%ARG("REST")),$G(@$$^W3ORD@(N,"MSD"))'=%ARG("REST") D D(.1) Q  ; -- 27.03.26
 ..I $G(%ARG("MSDR")),'$$BLNG2MSDR(%ARG("MSDR"),MSDORD) D D(.2) Q
 ..N KDM S KDM=2
 ..I $$SHOW=2,'$$DELORD(N),'$$SUBMORD(N) D  I $$PERIOD(DT,SHAA,IR)=0 S KDM=1 G CRVIBHZ
 ...S DAT=$$DAT^W3HZMST(N,GL)
 ...S SHAA=$$SHAA^W3HZMST(N,GL)
 ...S IR=$$CITY^W3HZMST(N,GL)
 ..
 ..I $$AUTOSEND^W3PRM(N),$P($G(^[$$^W3MAIN]W3ORD(N)),"~",36)'<$$AUTOSEND^W3PRM(N),$G(%ARG("SORT"))'=1 D
 ...I '$D(^[$$^W3MAIN]HZLINKWI(N)) D
 ....I $$DELORD(N) D D(.3) Q
 ....I $$HZMH(N) S KDM=3 D D(.4) Q
 ....I $$CODTS^W3HZMST(N,GL)=1!($$CODTS^W3HZMST(N,GL)=2) S KDM=4
 ....I $$CODTS^W3HZMST(N,GL)>3&($$CODTS^W3HZMST(N,GL)<8) S KDM=5
 ....I $$CODTS^W3HZMST(N,GL)=3 S KDM=$S($L($$CREDCARD^W3HZMST(N,GL)):6,1:8)
 ....I $$CODTS^W3HZMST(N,GL)=9 S KDM=6
 ..;
CRVIBHZ ..S HZ=KDM_$TR($J(N,9)," ",0)
 ..S ^[$$^W3MAIN]TMP($$^%W1JB,HZ)=""
 ;
 N HZ ;
 S N="" F  S N=$O(^[$$^W3MAIN]TMP($$^%W1JB,N),DRC) Q:N=""  D
 .S HZ=+$E(N,2,20)
 .D VIB(HZ,$G(NOPC))
 Q
 ;
VIB(N,NOPC) ;
 N A,MSDHZ S A=$G(^[$$^W3MAIN]W3LINK(N))
 S MSDHZ=$P(A,"~")
 I $$^W4MM S MSDHZ=$P(A,"~",5)
 ;
 I $G(MSD),MSDHZ'=MSD D D(1) Q
 I $G(%ARG("REST")),$G(%ARG("MSDR"))=%ARG("REST"),MSDHZ'=%ARG("REST") D D(2) Q  ; --- 27.03.26
 ;
 I $G(%ARG("MSDR")),MSDHZ,'$$BLNG2MSDR(%ARG("MSDR"),MSDHZ) D D(3) Q
 ;
 N JB S W3ORDLS=N,JB=N
 N HZMH S HZMH=$$HZMH(N)
 N CODEHZ S CODEHZ=$TR($$CODE^W3HZMST(N,GL),"!","")
 ;
 I '$$NOCODE,'$G(PHONE),CODEHZ'=CODE D D(4) Q
 ;
 I $$NOCODE,$G(LKH),CODEHZ'=$P($$SPA^%L1FRM(LKH)," ") D D(5) Q
 I $$NOCODE,$G(LKHR),$G(CODEHZ),LKHR'=$G(@$$^W4GL("P1EZL")@(CODEHZ)) D D(6) Q
 I $$NOCODE,$G(%ARG("MKR")),%ARG("MKR")>1,$$MKR^W3HZMST(N,GL)'=%ARG("MKR") D D(7) Q
 I $$NOCODE,$G(%ARG("MKR")),%ARG("MKR")=1,$$MKR^W3HZMST(N,GL)>1 D D(8) Q
 I $$NOCODE,$G(SUGT),$$CODTS^W3HZMST(N,GL)'=SUGT D D(9) Q
 I $$NOCODE,$G(SUGT)="-",'HZMH D D(10) Q
 I $$NOCODE,$L($G(%ARG("IR"))),$G(%ARG("IR"))'="ALL",$$SPA^%L1FRM($$CITY^W3HZMST(N,GL))'=$$INVH^%L1FRM($$SPA^%L1FRM(%ARG("IR"))) D D(11) Q
 I '$$NOCODE,'$G(PHONE),$$CODE^W3HZMST(N,GL)["!",$$SPA^%L1FRM($$LKH^W3L(CODE))'=$$SPA^%L1FRM($$NAME^W3HZMST(JB,GL)) D D(12) Q
 ;
 N TSHL S TSHL=$$TSHL^W3HZMST(N)
 I $G(%ARG("MESUM")),TSHL<%ARG("MESUM") D D(12.3) Q
 I $G(%ARG("ADSUM")),TSHL>%ARG("ADSUM") D D(12.5) Q
 ;
 I $G(OPT)=1,$$SUBMORD(N)!$$DELORD(N) D D(13) Q:$$SHOW=2&$L($$SEND2CUST(N))  D D(14) Q:$$SHOW'=2  ;-- WAITING
 I $G(OPT)=2,'$$SUBMORD(N)!$$DELORD(N) D D(15) Q  ; -- SUBMIT
 I $G(OPT)=3,'$$DELORD(N) D D(16) Q  ; -- DELETE
 I $G(OPT)=1,$$DELORD(N),$$SHOW=2 D D(17) Q
 ;
 N DATHZ S DATHZ=$$DTHZ(N,GL)
 ;;W " MEDAT="_MEDAT_" ADDAT="_ADDAT_" DATHZ="_DATHZ_" CODEHZ="_CODEHZ_"<br />",!
 I $G(MEDAT)="" D D(18) Q
 I $G(ADDAT)="" D D(19) Q
 ;;I DATHZ<MEDAT Q
 ;;I DATHZ>ADDAT Q
 ;
 I $G(HOME),$G(PHONE),$$HOME^W3HZMST(N,GL)'=HOME!($TR($$NMB^W3HZMST(N,GL),"-","")'=PHONE) D D(20) Q
 D SHOWORD(MSDHZ,N,NOPC)
 Q
 ;
SUBMORD(HZ) ;
 Q $$CLOSE^W3HZMST(HZ)
 ;
REPORT()
 Q $G(%ARG("REPORT"))
 ;
DELORD(HZ) ;
 I $D(@$$^W3ORD(HZ)@(HZ,"D")) Q 1
 N PSLN S PSLN=$G(@$$^W3ORD@(HZ,"PSLN"))
 I PSLN="milehia" Q 1
 I $$^%L1DC($$DAT^W3HZMST(HZ,$$^W3ORD),3)<$H,'$$SUBMORD(HZ) Q 2
 Q 0
 ;
FAXORD(HZ) ;
 I $D(@$$^W3ORD(HZ)@(HZ,"F")) Q 1
 Q 0
 ;
HZMH(HZ) ;
 I $$^W3PRCOFR(HZ) Q 1
 Q 0
 ;
SUBMTIME(HZ) ;
 N TM
 I $D(@$$^W3ORD(HZ)@(HZ,"S")) D  Q TM
 .S TM=$P(^("S"),";")
 .S TM=$TR($J($P(TM,":"),2)," ",0)_":"_$TR($J($P(TM,":",2),2)," ",0)
 Q $$^%W1DICT("WAITING")
 ;
NOCODE(STAM) ;
 I $G(CODE)["http:/" Q 1
 I $L($G(CODE)) Q 0
 Q 1
 ;
MOUSEOVER ;
 N PRMHZ S PRMHZ=W3ORDLS_"~"_$G(MEDAT)_"~"_$G(ADDAT)_"~"_$G(CODE)_"~"_$G(ORD)
 W " onMouseOver=""ChangeCursor(this)"" onClick=""ShowOrd('"_W3ORDLS("JB")_"','"_PRMHZ_"',1)""",!
 Q
 ;
SHOWORD(MSD,N,NOPC) ;
 I $D(@GL@(N))<11 Q
 N DAT,SHAA,IR,JB S JB=N
 S DAT=$$DAT^W3HZMST(N,GL)
 S SHAA=$$SHAA^W3HZMST(N,GL)
 S IR=$$CITY^W3HZMST(N,GL)
 N CMHD S CMHD=$$CMHD^W3HZMST(N,GL)
 ; --------- ORDER NUMBER ---------
 I $G(NOPC),$L(CMHD) D
 .I CMHD?1N.N1":10B".P Q
 .I CMHD[":10B" S CMHD=$P(CMHD,":10B",2,20)
 .I $$^%L1DC($$DAT^W3HZMST(N,GL),3)'=+$H Q
 .N SHAA S SHAA=$$SHAA^W3HZMST(N,GL)
 .I $$DELORD(N) Q
 .I SHAA*60+$P(SHAA,":",2)<($P($H,",",2)/60) Q
 .N TXT S TXT=" "_N_" : "_$$H2U^%L1FRM(CMHD)_" ******"
 .S TXTMRQ=TXTMRQ_TXT
 ;
 N HZMH S HZMH=$$HZMH(N)
 ;
 I $G(NOPC) G COMPTOT
 ;
 I FIRSTLINE,$L(TXTMRQ),$G(OPT) D
 .W "<tr><td colspan=""4"">"
 .W "<marquee scrolldelay=""120"" direction="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" style=""background-color:yellow;color:black;font-size:"_$$^W3FSZ(12)_";width:100%;"_$$FONTFM^W3CSS_";font-weight:bold;border:solid 1px brown"" >"
 .W TXTMRQ
 .W "</marquee>",!
 .W "</td>"
 .W "</tr>",!
 .S FIRSTLINE=0
 ;
 W "<tr"
 D
 .I $$DELORD(N) W " style=""background-color:black;color:red""" Q
 .;;I $$HZMH(N),'$D(^[$$^W3MAIN]HZLINKWI(N)) W " style=""background-color:96CE98;color:black""" Q
 .I $$WASFAX(N) W " style=""background-color:orange;color:black""" Q
 .I $$FAXORD(N) W " style=""background-color:yellow;color:black""" Q
 .I $$SUBMORD(N) W " style=""background-color:white;color:black""" ;fafad2""" Q
 .I '$$SUBMORD(N),$$^%L1DC(DAT,3)>$H W " style=""background-color:c0d2ec;color:black""" Q
 .I '$$SUBMORD(N),$$PERIOD(DAT,SHAA,IR)=0 W " style=""background-color:pink;color:black""" Q
 .I '$$SUBMORD(N) W " style=""background-color:eaeaea;color:black""" Q
 ;
ETR W " id=""ord"_N_""""
 W " >"
 ;
 W "<td style=""font-size:"_$$^W3FSZ(13)_""" width=""10%"""
 W " id=""tdord"_N_""" "
 ;
 I '$G(OPT)!$$SUBMORD(N)!$$DELORD(N)!'$$NOCODE D  ;--- ORDER NUMBER
 .D MOUSEOVER
 .W ">&nbsp;"_N
 ;
 I $G(OPT),'$$SUBMORD(N),'$$DELORD(N),$$NOCODE D
 .W ">"
 .I '$G(PHONE) D
 ..W "<input type=""checkbox"" name=""chord"" value="""_N_""""
 ..W "  onClick=""CheckBox('"_N_"')"" />"
 .W "&nbsp;"_W3ORDLS
 .W "<br>",!
 .I '$G(PHONE) D
 ..W "    <img src=""w3cancel1.gif"" alt="""_$$^%W1DICT("DELETE")_""" onClick=""DeleteOrd('"_N_"')"" />"
 ..W "&nbsp;" D MSGTM(DAT,SHAA,IR)
 ;
 D DESCRSTAT(N)
 ;
 W "</td>",!
 ;
 ;
 W "<td "  ; ----------------- CUSTOMER DETAILS -----------------
 I $$NEW(N),'HZMH W " style=""border:solid red 2px"""
 I HZMH D
 .N TOTORD S TOTORD=$$TOTORD^W3HZMST(N,"",GL)
 .I TOTORD>0 W " style=""background-color:96CE98;color:black"
 .E  W " style=""background-color:black;color:red"
 .I $$NEW(N) W ";border:solid red 2px"
 .W """"
 W ">",!
 D
 .K W3ORDHD("SPANSTYLE")
 .I $$FAXORD(N),'$G(HZMH) S W3ORDHD("SPANSTYLE")="color:black",W3ORDHD("TDSTYLE")="color:black" Q
 .I $$SUBMORD(N) S W3ORDHD("SPANSTYLE")="color:brown",W3ORDHD("TDSTYLE")="color:black" Q
 .I $$DELORD(N) S W3ORDHD("SPANSTYLE")="color:red",W3ORDHD("TDSTYLE")="color:brown" Q
 .I '$$SUBMORD(N),$$^%L1DC(DAT,3)>$H  S W3ORDHD("SPANSTYLE")="color:brown",W3ORDHD("TDSTYLE")="color:black" Q
 .I '$$SUBMORD(N),$$PERIOD(DAT,SHAA,IR)=0 S W3ORDHD("SPANSTYLE")="color:red",W3ORDHD("TDSTYLE")="color:black" Q
 .I '$$SUBMORD(N) S W3ORDHD("SPANSTYLE")="color:brown",W3ORDHD("TDSTYLE")="color:black" Q
 ;
 D VW^W3ORDHD ; --- SHOW ORDER
 ;
 W "</td>",!
 ;
 ; ---------------------------- TOTAL -------------
 W "<td style=""font-size:"_$$^W3FSZ(14)_";color:red"
 ;
 I $$AUTOSEND^W3PRM(N),$P($G(^[$$^W3MAIN]W3ORD(N)),"~",36)'<$$AUTOSEND^W3PRM(N) D
 .I '$D(^[$$^W3MAIN]HZLINKWI(N)) W ";background-color:pink" D AUTOSEND(N) Q
 I '$G(NOPC) W """ width=""8%"">",!
 ;
COMPTOT ;
 N TS S TS=$$TSHL^W3HZMST(N,GL)
 N DMS S DMS=$$DMSH^W3HZMST(N,GL)
 ;
 I '$G(NOPC) D
 . W "<br />&nbsp;"_$J(TS,2,2)_"&nbsp;<br />"
 . W "<span style=""font-size:"_$$^W3FSZ(10)_";"_$G(W3ORDHD("SPANSTYLE"))_""">"
 . W " &nbsp;"_$$SHOWTS^W3ORDVW(JB,$$^W3ORD(N))
 . W "</span>"
 .W "</td>",!
 ;
 I $$WASFAX(N)!$$FAXORD(N) S SFAX=SFAX+1
 ;
 I HZMH S SHZMH=SHZMH+1 G SBMT
 ;
 S SPAY=$G(SPAY)+TS
 S SDMS=SDMS+DMS
 ;
 I 'HZMH S SHZ=SHZ+1
 ;
 I $$DELORD(N) S SDEL=SDEL+1
 ;
 I $$SUBMORD(N) S SSBM=SSBM+1 D
 .Q:'$$NOCODE
 .N A S A=$G(^[$$^W3MAIN]W3ORDSND(N)) Q:N=""
 .I $P(A,";",2)["NOK" S SNOSHUD=SNOSHUD+1
 ;
 I '$$SUBMORD(N),'$$DELORD(N) S SNOSBM=SNOSBM+1
 ;
 I $$AUTOSEND^W3PRM(N),$P($G(^[$$^W3MAIN]W3ORD(N)),"~",36)'<$$AUTOSEND^W3PRM(N),$$CODTS^W3HZMST(N,GL) D
 .I '$D(^[$$^W3MAIN]HZLINKWI(N)),'HZMH,'$$DELORD(N) S SNOSHUL=SNOSHUL+1
 ;
 S SCODTS($$CODTS^W3HZMST(N,GL),"S")=$G(SCODTS($$CODTS^W3HZMST(N,GL),"S"))+TS
 S SCODTS($$CODTS^W3HZMST(N,GL),"Q")=$G(SCODTS($$CODTS^W3HZMST(N,GL),"Q"))+1
 ;
 I $$MKR^W3HZMST(N,GL)>1 D
 .N MKR S MKR=$$MKR^W3HZMST(N,GL)
 .S SPAY(MKR)=$G(SPAY(MKR))+TS
 .S SDMS(MKR)=$G(SDMS(MKR))+DMS
 .S SHZ(MKR)=$G(SHZ(MKR))+1
 .I $$NEW(N) S SNEW(MKR)=$G(SNEW(MKR))+1
 ;
 D
 .N RST S RST=$G(^[$$^W3MAIN]W3ORD(N,"MSD")) Q:'RST
 .S SMSD(RST,"Q")=$G(SMSD(RST,"Q"))+1
 .S SMSD(RST,"S")=$G(SMSD(RST,"S"))+TS
 .S SMSD(RST,"D")=$G(SMSD(RST,"D"))+DMS
 ;
SBMT ;
 I $G(OPT) D  ; ------------- SUBMIT TIME
 .I $G(NOPC) G COMP1
 .W "<td dir=""LTR"" style=""font-weight:bold;font-size:"_$$^W3FSZ
 .I $$DELORD(N) W ";background-color:black"
 .I $$AUTOSEND^W3PRM(N),$$SUBMORD(N),'$L($$SEND2CUST(N)) D
 ..I $$^%L1DC($$DAT^W3HZMST(N,GL),3)>$H Q
 ..W ";background-color:pink"
 ..S SNODLV=SNODLV+1
 .W """"
 .W " width="""_$S($$RESHET(MSD):"14%",1:"12%")_""""
 .W ">"
 .W "<div align=""center"">",!
 .
COMP1 .I $$NEW(N),'HZMH D
 ..S SNEW=SNEW+1
 ..S SNEWPAY=SNEWPAY+TS
 ..S SNEWDM=SNEWDM+$$DMSH^W3HZMST(N,GL)
 .Q:$G(NOPC)
 .
 .I '$$SUBMORD(N),'$$DELORD(N),$$NOCODE,'$G(PHONE) D
 ..D AUTOSEND(N)
 ..
 ..I '$$RESHET(MSD) D TIME^%W1DAT("tm"_N,"","")
 ..I $$RESHET(MSD) D CHOICE
 .
 .I $$SUBMORD(N)!'$$NOCODE!$G(PHONE) W "&nbsp;"_$$SUBMTIME(N) D  W "</div></td>",! Q
 ..I $$SUBMORD(N)&$$NOCODE D
 ...N A S A=$G(^[$$^W3MAIN]W3ORDSND(N)) Q:N=""
 ...W "<br />"
 ...
 ...I $P(A,";",2)="OK" D  Q
 ....N ORDCSR S ORDCSR=$P(A,";",5)
 ....I ORDCSR D
 .....W "<span id=""ordcsr"_ORDCSR_""" "
 .....N MSDORD S MSDORD=$G(@$$^W3ORD@(N,"MSD"))
 .....N TO S TO=""
 .....I MSDORD D
 ......S TO=$$SITE^W3R(MSDORD)
 ......I $L(TO) D
 .......I $E(TO,$L(TO))'="/" S TO=TO_"/"
 .......S TO=TO_"w4ordvw.jsp?JB="_$$^%W1SsID("W4ORDVW")_"&ORD="_ORDCSR_"&FIRST=1&REM="_$G(%REM)
 .......W " onClick=""ClickOrdCSR('"_TO_"')"" "
 .....W " style=""color:green"
 .....I $L(TO)>5 D
 ......W ";cursor:pointer"
 .....W """ >"_ORDCSR_"</span>"
 ...
 ...I $P(A,";",2)["NOK" W "<span style=""color:red"">"_$$^%W1DICT("NOSENDED")_"</span>" Q
 ..
 ..N S2C S S2C=$$SEND2CUST(N) I $L(S2C) D
 ...W "<br /><span style=""color:darkred;font-size:"_$$^W3FSZ(10)_""">"
 ... W $$^%W1DICT("SEND2CUST")_" "_S2C_"</span>"
 ... N PSLN S PSLN=$G(@$$^W3ORD@(N,"PSLN"))
 ... I PSLN'=""  D
 .... W "<br /><span style=""color:darkblue;font-size:"_$$^W3FSZ(10)_""">"
 .... W $$H2U^%L1FRM(PSLN)_"</span>"
 .
 .I $$DELORD(N) D  Q
 ..W "&nbsp;"
 ..D
 ...I $$DELORD(N)=2 W $$^%W1DICT("DATEOVER") Q
 ...W $$^%W1DICT("ORDERDELETEBY",$P($G(@$$^W3ORD(N)@(N,"D")),"~",2))
 ..W "</div></td>",!
 .
 .I $$NOCODE,'$G(PHONE) D
 ..I $$AUTOSND(N) Q
 ..W "<br><span dir="""_$$^%W1DIR_""" style=""color:red"">",$S($$NEW(N):$$^%W1DICT("NEWCUST"),1:"")_"</span><br>",!
 ..D SUBMIT
 ..I $$RESHET(MSD) W "&nbsp;&nbsp;" D TIME^%W1DAT("tm"_N,"","")
 .W "</div>",!
 .W "</td>",!
 W "</tr>",!
 Q
 ;
 ;
CHOICE ;
 W "<select id=""snifid"_N_""">",!
 W "<option value=""-1"">"_$$^%W1DICT("CHOICEBRANCH")_"</option>",!
 N I,SN S SN="" F I=1:1 S SN=$O(@$$^W4GL("W3SNIF")@(SN)) Q:SN=""  D
 .W "<option value="""_I_""">"_$$H2U^%L1FRM($$SNIF^W3SNIF(SN))_"</option>",!
 W "</select>",!
 Q
SUBMIT ;
 W "<input type=""button"""
 W " style=""width:"_$S($$RESHET(MSD):"40%",1:"60%")_"; background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS(MSD))
 W "; color:"_$$FRHD^W3CSS($$COLOR^W3CSS(MSD))_""""
 W " value="""_$$^%W1DICT("SUBMIT")_""" onClick=""SubmitOrd('"_N_"','"_W3ORDLS("JB")_"')"" />"
 Q
RESHET(MSD)
 I '$G(MSD) S MSD=$$GET^%W1PRM("MSD")
 ;;I $G(MSD)=1 Q 1
 Q 0
NEW(HZ) ;
 I $G(HZ)="" Q 0
 N LKH S LKH=$$CODE^W3HZMST(HZ,$$^W3ORD(HZ))
 I $G(LKH)="" S LKH=$$NMB^W3HZMST(HZ,$$^W3ORD(HZ))
 I $G(LKH)="" Q 0
 N MSD S MSD=$G(@$$^W3ORD(HZ)@(HZ,"MSD"))
 I $G(MSD)="" Q 0
 I $O(^[$$^W3MAIN]W3LINKI(LKH,MSD,HZ),-1)="" Q 1
 Q 0
 ;
MSGTM(DAT,SHAA,IR) ;
 N PER S PER=$$PERIOD(DAT,SHAA,IR)
 I PER=0 W $$^%W1DICT("NOW!")
 I PER=1 W $$^%W1DICT("TODAY")
 I PER=-1 Q
 I PER=2 W $$^%W1DICT("FUTURE")
 Q
PERIOD(DAT,SHAA,IR)
 N TVAH
 S TVAH=$$THZ^W3TIME(IR)
 I 'TVAH S TVAH=60
 I $$^%L1DC(DAT,3)=+$H,$$MIN(SHAA)-($P($H,",",2)\60)<TVAH Q 0
 I $$^%L1DC(DAT,3)=+$H,$$MIN(SHAA)-($P($H,",",2)\60)>TVAH Q 1
 I $$^%L1DC(DAT,3)<+$H Q -1
 I $$^%L1DC(DAT,3)>+$H Q 2
 Q ""
MIN(SHAA) ;
 Q $P(SHAA,":")*60+$P(SHAA,":",2)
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
 N DLVWEB S DLVWEB=+$$DLVWEB^W4DLVCSR
 ;
 W "<select id=""nmid"""
 I $D(W3BOR) W " onChange=""ChangeRest()"""
 W ">",!
 I 'PR1 D
 .W "<option value=""ALL"""
 .I '$G(%ARG("MSD")) W " selected=""selected"""
 .W ">"_$$^%W1DICT("ALL")_"</option>",!
 ;
 N N S N="" F  S N=$O(^[$$^W3MAIN]TMP(JB,N)) Q:N=""  D
 .N A S A=$G(^(N))
 .I DLVWEB,'$$MMCC^W4PRM,A=$$MSDR^W4PRM Q
 .D SELNAME1(N,A)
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
SEDER(GR) ;
 K ^[$$^W3MAIN]TMP(JB)
 N N,N1,NS D
 .S N="" F NS=1:1 S N=$O(^[$$^W3MAIN]W3MSDR(GR,N)) Q:N=""  I $G(^(N)) D CRTMP(N) D
 ..S N1="" F  S N1=$O(^[$$^W3MAIN]W3MSDR(N,N1)) Q:N1=""  I $G(^(N1)) D CRTMP(N1)
 Q
CRTMP(MSD) ;
 N INV,NM
 S NM=$G(^[$$^W3MAIN]W3MSD(MSD))
 S INV=$$INV^%L1FRM(NM) Q:INV=""
 S ^[$$^W3MAIN]TMP(JB,INV)=MSD
 Q
STAT(KOT,VL,PR)
 I 'VL W "<td width=""7%"">&nbsp;</td>" Q
 W "<td style="""_$$FONTFM^W3CSS_";width:16%;color:"_$S($G(PR):"black",1:"gray")_";font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
 W $$^%W1DICT(KOT)_" : "
 W "&nbsp;<span style="""_$$FONTFM^W3CSS_";color:red;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
 W VL_"</span></td>"
 Q
 ;
AUTOSEND(N) ;
 I $$AUTOSEND^W3PRM(N) D  Q
 .I $D(^[$$^W3MAIN]SND4ORD(N)) Q
 .N PRM S PRM=N_"~"_$$SHAA^W3HZMST(N,GL)_"~"_W3ORDLS("JB")
 .N SNIF S SNIF=1
 .I $G(MSD)=1 D
 ..I $$CITY^W3HZMST(N,GL)["aia` lz" S SNIF=1 Q
 ..S SNIF=2
 .S PRM=PRM_"~"_SNIF
 .S ^[$$^W3MAIN]SND4ORD(N)=PRM
 Q
SF(STAM) ;
 I ($G(%ARG("MSDR"))=10)!($G(%ARG("MSD"))=1)!($G(MSD)=1) Q 1
 Q 0
SEND2CUST(HZ) ;
 Q $G(@$$^W3ORD(HZ)@(HZ,"M"))
 ;
WASFAX(HZ) ;
 I '$G(@$$^W3ORD(HZ)@(HZ,"HZRSD")) Q 0
 N HZRSD S HZRSD=^("HZRSD")
 N MSD S MSD=+$G(@$$^W3ORD(HZ)@(HZ,"MSD"))
 N SNIF S SNIF=+$G(@$$^W3ORD(HZ)@(HZ,"SNIF"))
 I $D(^[$$^W3MAIN]HZ2WEBA(MSD,SNIF_"-"_HZRSD,"WEB")) S HZRSD=SNIF_"-"_HZRSD
 N WEB S WEB=$G(^[$$^W3MAIN]HZ2WEBA(MSD,HZRSD,"WEB"))
 I WEB="" Q 0
 I $P(WEB,";",2)["F-" Q 1
 Q 0
 ;
DESCRSTAT(HZM) ;
 W "<br>",!
 W "<span style=""font-size:"_$$^W3FSZ(9)
 W ";color:"_$S($$DELORD(HZM):"red",1:"darkblue")_""">&nbsp;",!
 I $$DELORD(HZM) W $$^%W1DICT("ORDERDELETED") G DSEND
 I $$WASFAX(HZM),$$HZMH(HZM) W $$^%W1DICT("PRICELISTFAXED") G DSEND
 I $$WASFAX(HZM),'$$HZMH(HZM) W $$^%W1DICT("ORDERFAXED") G DSEND
 I $$HZMH(HZM) W $$^%W1DICT("PRICELIST") G DSEND
 I $$FAXORD(HZM) W $$^%W1DICT("FAXREMINDER") G DSEND
 I $$SUBMORD(HZM) D  G DSEND
 .;;I $$AUTOSEND^W3PRM(N) W $$^%W1DICT("ORDERSENDED2RSD")
 .W $$^%W1DICT("ORDERCONFIRMED")
 I '$$SUBMORD(HZM),$$^%L1DC(DAT,3)>$H W $$^%W1DICT("FUTUREORDER") G DSEND
 I '$$SUBMORD(HZM),$$PERIOD(DAT,SHAA,IR)=0 W $$^%W1DICT("URGENT") G DSEND
 I '$$SUBMORD(HZM) W $$^%W1DICT("ORDERINWAITING") G DSEND
DSEND ;
 W "</span>",!
 ;
 I $$PIZUIM(HZM) D
 .W "<br>",!
 .W "<span style=""color:red;font-weight:bold;font-size:"_$$^W3FSZ(12)_""">"
 . W $$^%W1DICT("PIZUIM!")
 .W "</span>"
 Q
 ;
AUTOSND(N) ;
 I $$AUTOSEND^W3PRM(N),'$$^W4MM Q 1
 I $$AUTOFAX^W4PRM Q 1
 Q 0
 ;
SHOW(STAM) ;
 I $G(%ARG("SHOW"))'="" Q %ARG("SHOW")
 Q $$GETP^%W1PRM("SHOW")
 ;
PIZUIM(HZM) ; 
 Q $L($G(@$$^W3ORD@(HZM,"PIZUIM"))) 
 ;
DTHZ(ORD,GL) ;
 N DTHZ S DTHZ=$$^%L1DC($$DAT^W3HZMST(ORD,GL),3)
 N SHAA S SHAA=$$SHAA^W3HZMST(ORD,GL)
 I '$$NIGHT^W4PRM,SHAA<5 S DTHZ=DTHZ-1
 Q DTHZ
 ;
D(ER) ; 
 S ^D(+$G(N))=ER
 Q 
 ;
BELONG2MSDR(MSDR,MSDHZ) ; 
 I '$G(MSDR) Q 1
 N GLMSDR S GLMSDR="^[$$^W3MAIN]W3MSDR"
 I $D(@GLMSDR@(MSDR,MSDHZ)) Q 1
 ;
 N OK S OK=0
 N N,N1 S N="" F  S N=$O(@GLMSDR@(N)) Q:N=""  D  Q:OK
 .I $D(@GLMSDR@(N,MSDHZ)),$D(@GLMSDR@(MSDR,N)) S OK=1  
 Q OK
 ;
BLNG2MSDR(MSDR,MSDHZ) ; 
 I '$G(MSDR) Q 1
 I $D(ARRMSD(MSDR,MSDHZ)) Q 1
 Q 0
 ;
 N GLMSDR S GLMSDR="^[$$^W3MAIN]W3MSDR"
 I $D(@GLMSDR@(MSDR,MSDHZ)) Q 1
 Q 0
 ;
 ;
CRARRMSD(MSDR) ; 
 K ARRMSD
 N GLMSDR S GLMSDR="^[$$^W3MAIN]W3MSDR"
 N N1,N2
 ;
 S N1="" F  S N1=$O(@GLMSDR@(MSDR,N1)) Q:N1=""  D
 .S ARRMSD(MSDR,N1)="" 
 ; 
 N N0,N2 S N0="" F  S N0=$O(@GLMSDR@(N0)) Q:N0=""  I $D(@GLMSDR@(MSDR,N0)),N0'=MSDR D
 .N N2 S N2="" F  S N2=$O(@GLMSDR@(N0,N2)) Q:N2=""  D 
 ..S ARRMSD(MSDR,N2)=""
 Q
 ;
 ;
FINDTEXT ;
  W "<tr>",!  
  W "<td colspan=""4"">"_$$^%W1DICT("SEARCH")_$$NBSP^%L1FRM(2)
     W "<input type=""text"" id=""search"" size=""35"" "
     W " onClick='this.select()' " 
     W " />&nbsp;"
     D ^W4BUTTON("SrchDn",">","FindText('search',false)","width:25px;height:25px;background-color:lightgrey")
     W "&nbsp;" 
     D ^W4BUTTON("SrchUp","<","FindText('search',true)","width:25px;height:25px;background-color:lightgrey")
    W "</td>",!
  W "<tr>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
