W4KOTHSB(NUMBER,LKH,DAT,PR,PELE) ; [ 10.08.26 15:41 ] [ 19.02.26 03:17 ] [ 26.11.25 08:57 ] 
  D PUT^%W3DEB("W4KOTHSB","NUMBER=NUMBER&LKH=LKH&DAT=DAT&PR=PR&PELE=PELE")
  N STRING S STRING=LKH
  S PR=$G(PR)
  ;
  N CODDOC S CODDOC=$$CODDOC(PR)
  ;
  I $E(CODDOC)="I" D ^W4KOTINP(NUMBER,LKH,DAT,PR,0) Q
  ;
  ;;D GLHB,KOT
  ;
  W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
  ;
  I $G(@$$^W4PRM@("MSDNAME")) D MSDNAME^W4PCHBP
  ;
  D MYDETAILS
  ;
  ;;W "<br>",!
  ;
  W "<table border=""0"" width=""98%"" dir="""_$$^%W1DIR_""" >",!
  ;
  N MSD S MSD=$$GET^%W1PRM("MSD")
  I $$DEMO^W3PRM(MSD) D STDEMO
  ;
  D DOCNMB
  ;
  D LINE
  ;
  I $G(LKH)="",$G(NUMBER),$$HZMHC S LKH=$$LKH^W4HZMHC(NUMBER)
  ;
  ;;W "LKH="_LKH_"  NUMBER="_NUMBER_" PR="_PR,!
  ;
  I NUMBER D GETKOT(LKH,NUMBER,$G(PR))
  ;
  I '$$NOISSUETIME^W3PRM,'$$HZMHC D ISSUETIME D LINE
  ;
  D DOPKOT(LKH)
  ;
  D LKHDET($$ORD(NUMBER,$G(PR)))
 ;
 ;;W "<tr><td colspan=""2"">&nbsp;</td></tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
MYDETAILS ;
  ;---------------------- ESEK DETAILS ------------------
 D GLHB,KOT
 W "<div id=""mydet"" width=""98%"" >",!
 I $$LOGODET^W4PRM D LOGODET W "</div>",! Q
 ;
 I $$LOGO,'$$NOHD^W4PRM D PICLOGO
 ;
 I $$NOHD^W4PRM D
 .F I=1:1:$$NOHD^W4PRM W "<br>",!
 ;
 I $$NOMYDETS=1 Q
 ;
 W "<table width=""96%"" dir="""_$$^%W1DIR_""" border=""0"" "
  I $$LOGO W "style=""font-size:"_$$^W3FSZ(11)_""" "
 W ">",!
 ;
 I $$NOMYDETS'=2 D
  .W "<tr>"
  . D TDFULL
  .  W $$^%W1ALIGN_" >"
  .  W $$H2U^%L1FRM(MYKTV)
  . W "</td>"
  .I '$$LOGO W "</tr>",!
  .I $$LOGO D TDSP
  .;
  .I $L(MYDOAR),MYDOAR'=MYKTV D
  ..I '$$LOGO W "<tr>"
  ..   W "<td "_$$^%W1ALIGN_" colspan=""2"">"_$$^%W1DICT("POSTADDRESS")_" : "_$$H2U^%L1FRM(MYDOAR)_"</td>"
  ..I '$$LOGO W "</tr>",!
  ..I $$LOGO D TDSP
  ;
  I '$$LOGO W "<tr>"
   D TDFULL W ">",$$^%W1DICT("MYESEK")
   W " "_MYESEK_"</td>"
  W "</tr>",!
  ;
  W "<tr>"
   ;
  I $$NOMYDETS'=2 D
   .D TDFULL W ">" W $$^%W1DICT("TEL")
   .W " : "_MYTEL
   .I $L(MYPELE) D
   ..W "<BR>"_$$^%W1DICT("PELE")
   ..W " : "_MYPELE
   .;
   .I MYFAX D
   ..W "<BR>"_$$^%W1DICT("FAX")
   ..W " : "_MYFAX
   .W "</td>",!
  ;
  W "<td colspan=""4"" "_$$^%W1ALIGN_" >"
  ;
  I $G(MEUHAD) D
  .W $$^%W1DICT("MEUHAD")
  .W " "_MEUHAD_$$NBSP^%L1FRM(14)
   ;
  I $L($G(MYEMAIL)) D
   . W $$^%W1DICT("EMAIL")
   . W " : <a href='mailto:"_MYEMAIL_"'>"_MYEMAIL_"</a>"
   . W "&nbsp;&nbsp;&nbsp;&nbsp;"
  ;
  I $L($G(MYSITE)) D
  .  W $$^%W1DICT("SITE")
  .  W " : "_MYSITE
   W "</td>",!
  W "</tr>",!
  ;
  I $$KOTACNT^W4PRM,$D(@$$^W4GL("W4ACNT")),'$$KOTACNTD^W4PRM D
  .N AC S AC="" F  S AC=$O(@$$^W4GL("W4ACNT")@(AC)) Q:AC=""  D
  ..N A S A=$G(^(AC))
  ..W "<tr>"
  .. W "<td>"_$$^%W1DICT("BANK")_" : "_$P(A,"\")_" "_$$H2U^%L1FRM($P(A,"\",2))_"</td>"
  .. W "<td>"_$$^%W1DICT("SNIF")_" : "_$P(A,"\",3)_"</td>"
  .. W "<td colspan=""4"">"_$$^%W1DICT("ACCOUNT")_" : "_$P(A,"\",4)_"</td>"
  ..W "</tr>",!
  .D KOTACNTTX
 W "</table>",!
 W "<hr>"
 W "</dev>",!
 ;
 I $$KOTACNT^W4PRM,$$KOTACNTD^W4PRM,$D(@$$^W4GL("W4ACNT")) D KOTACNTD
 Q
 ;
 ;
KOT ;
 S MYNAME=$$MYNAME
 I $L($$LOGO^W3PRM) S MYLOGO=$$LOGO^W3PRM,MYNAME=""
 S MYKTV=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",2))),"#",""),"_")
 S MYTEL=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",3))),"#",""),"_")
 I MYTEL,MYTEL'["-",MYTEL'["," S MYTEL=$E(MYTEL,1,2)_"-"_$E(MYTEL,3,20)
 S MYESEK=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",4))),"#",""),"_")
 S MEUHAD=$$SPA^%L1FRM($$MEUHAD^W4PRM)
 S MYFAX=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",5))),"#",""),"_")
 I MYFAX,MYFAX'["-",MYFAX'["," S MYFAX=$E(MYFAX,1,2)_"-"_$E(MYFAX,3,20)
 S MYEMAIL=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",6))),"#",""),"_")
 S MYPELE=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",7))),"#",""),"_")
 I MYPELE,MYPELE'["-",MYPELE'["," S MYPELE=$E(MYPELE,1,3)_"-"_$E(MYPELE,4,20)
 S MYSITE=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",8))),"#",""),"_")
 S MYDOAR=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",9))),"#",""),"_")
 S MYEMAIL=$$FUNC^%LCASE(MYEMAIL)
 S MYSITE=$$FUNC^%LCASE(MYSITE)
 Q
 ;
MYNAME(STAM) ;
 N HD
 S HD=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",1))),"#",""),"_")
 N MSD S MSD=$$GET^%W1PRM("MSD")
 I $G(%ARG("MSD")) S MSD=%ARG("MSD")
 I $$CCWEBR^W4PRM!$$MMCC^W4PRM S HD=$$MSD^W3R(MSD)
 I $$DEMO^W3PRM(MSD) S HD="DEMO - "_HD
 Q HD
 ;
 ;
DOCNMB ;
  ;------------ MAKOR OR ETEK , NAZV DOC, NOMER
  ;
  I $G(PR)="HB"!($G(PR)="HY")!($G(PR)="HBW")!($G(PR)="TZ")!($G(PR)="HMK")!($G(PR)="HMKI")!($G(PR)="TM")!($G(PR)="TMZ")!($G(PR)="HZ")!($G(PR)="HZMH")!(PR="HI") D
  .N HZM S HZM=$$GETP^%W1PRM("HZM")
  .
  .I $G(PR)="HMK",HZM,$$TOCUSNAME^W4HZMST(HZM)'="" D
  ..W "<tr>"
  ..W "<td width=""10%"">",!
  .. W $$^%W1DICT("TOCUSNAME")
  ..W "</td>"
  ..W "<td>"
  .. W "&nbsp;"
  ..W "</td>",!
  ..W "</tr>",!
  ..W "<tr>"
  ..W "<td width=""30%"" style=""font-weight:bold"">",!
  .. W $$H2U^%L1FRM($$TOCUSNAME^W4HZMST(HZM))
  ..W "</td>"
  ..W "<td>"
  .. W "&nbsp;"
  ..W "</td>",!
  ..W "</tr>",!
  .
  .W "<tr>"
  .D TDFULL1
  .W "   style=""text-align:center;color:black;font-size:"_$$^W3FSZ(18)_""""
  .W "   id=""invoicenumber"">"
  .N NMDOC
  .S NMDOC=$S(PR="TZ"!(NUMBER<0):"DEBINVOICENMB",PR="HMK"!(PR="HMKI"):"INVRCPNMB",PR="TM":"DLVDOCNMB",PR="TMZ":"DLVBACKDOCNMB",PR="HZ":"ORDER",PR="HZMH":"PRICEOFFER",PR="HI"&'$$GETP^%W1PRM("HI2HB"):"DEALINVOICE",1:"INVOICENMB")
  .W $$^%W1DICT(NMDOC)_" "
  .W "   "_$S(NUMBER<0:-NUMBER,NUMBER:NUMBER,1:"")_"</td>",!
  .W " <td id=""makor"" style=""color:gray;font-size:"_$$^W3FSZ(18)_""">"
  .D
  ..I $G(PR)="HZMH"!($G(PR)="HZ") W "&nbsp;" Q
  ..N ET S ET=$$^%W1DICT("ORIGINAL")
  ..I '$$MAKOR(NUMBER,$G(PR)) D
  ...I $G(@$$^W4PRM@("EQORIG")) S ET=$$^%W1DICT("EQORIG") Q
  ...S ET=$$^%W1DICT("THECOPY")
  ..W "   "_ET
  .W " </td>"
  .W "</tr>",!
  ;
  I $G(NUMBER),$G(PR)="HB"!($G(PR)="HY")!($G(PR)="HBW")!($G(PR)="TZ")!($G(PR)="HMK") D
  .W "<tr>",!
  . N CDOC S CDOC=$S(PR="HB"!(PR="HY")!(PR="HBW"):"H",1:PR)
  . N HBMAS S HBMAS=$$GETNOM^W4HBMAS(NUMBER,CDOC)
  . S HBMAS=$$HBR^%L1FRM(HBMAS,9)
  . W "<td colspan=""6"" align=""center"">"_$$^%W1DICT("HBMAS",HBMAS)_$$NBSP^%L1FRM(18)_"</td>"
  .W "</tr>",!
  I $G(PR)="CB" D
  .W "<tr>"
  .D TDFULL1 W " style=""text-align:center;color:black;font-size:"_$$^W3FSZ(18)_""" id=""receiptnumber"">"
  . I '$$HMK^W4LHB D
  ..  W $$^%W1DICT("RECEIPTNMB")_" "_$S(NUMBER:NUMBER,1:"")
  . I $$HMK^W4LHB!$$SUMHB^W4CUST D
  ..  N SUM S SUM=$P($G(@$$^W4MAIN("TMP")),"\",2)
  ..  I $$SUMHB^W4CUST S SUM=$$SUMHB^W4CUST
  ..  W "<br><br><span style=""font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("TOPAY")_" : <span id=""topay"" style=""color:green;font-size:"_$$^W3FSZ(16)_""">"_$J(SUM,2,2)_"</span> "_$$^%W1DICT("NIS")_"</span>"
  .W " </td>",!
  .W " <td id=""makor"" style=""color:gray;font-size:"_$$^W3FSZ(18)_""">"
  . I $G(PR)="HZMH" Q
  . W $S($$MAKOR(NUMBER,$G(PR)):$$^%W1DICT("ORIGINAL"),1:$$^%W1DICT("THECOPY"))
  .W " </td>",!
  .W "</tr>",!
  ;
  I $$SRV D
  .W "<tr>",!
  .D TDFULL1 W " style=""text-align:center;color:black;font-size:"_$$^W3FSZ(18)_""" id=""srvcardnumber"">"
  .  W $$^%W1DICT("SRVCARDNMB")_" "_$S(NUMBER:NUMBER,1:"")
  .W " </td>",!
  .W "</tr>",!
  ;
  I $$HZMHC D
  .W "<tr>",!
  .D TDFULL1 W " style=""text-align:center;color:black;font-size:"_$$^W3FSZ(18)_""" id=""prcofrnumber"">"
  .  W $$^%W1DICT("PRCOFRNMB")_" "_$S(NUMBER&'$G(%ARG("NEWDOC")):NUMBER,1:"")
  .W " </td>",!
  .W "</tr>",!
  ;
  ;;I $$PY,$G(NUMBER) D  ; -- > ^W4KOTINP !!
  .W "<tr>",!
  .D TDFULL1 W "style=""text-align:center;color:black;font-size:"_$$^W3FSZ(18)_""" id=""prcofrnumber"">"
  .  W $$^%W1DICT("PAYMENT")_" "_NUMBER
  .W " </td>",!
  .W "</tr>",!
  ;
  Q
 ;
 ;
ISSUETIME ;
  W "<tr>"
  W " <td colspan=""2"">"_$$^%W1DICT("ISSUETIME")_" "_$ZD($H,"DD.MM.YY  24:60")_"</td>"
  I $G(NUMBER)>0 D
  .N ORGTIME
  .D GETKOT(LKH,NUMBER,PR)
  .I '$$MAKOR(NUMBER,$G(PR)) D
  ..W " <td colspan=""2"">"_$$^%W1DICT("ORIGINALTIME")_" "_$G(ORGTIME)_"</td>"
  W "</tr>",!
  ;
 Q
 ;
 ;
GETKOT(STRING,NUMBER,PR) ;
 ;
 I $G(PR)="CB" D GETKOT^W4LCBCR(STRING,NUMBER) Q
 ;
 D GLHB
 ;
 I $G(PR)="HZ" D  Q
 .Q:$G(LKH)=""
 .N NOM S NOM=$$^W4ORDD(STRING,+NUMBER)
 .D ^W4HSBGET(NOM,$$CODDOC($G(PR)))
 ;
 I $$CODDOC($G(PR))="H"!($G(PR)="HI")!($G(PR)="TZ")!($G(PR)["HMK")!($G(PR)="TM")!($G(PR)="TMZ")!$$HZMH!$$HZMHC D  Q
 .D ^W4HSBGET(NUMBER,$$CODDOC($G(PR)))
 .S ORGTIME=$G(W4HSB("ISSUETIME"))
 .S LKHNAME=$G(W4HSB("LKHNAME"))
 .S LKHKTV=$G(W4HSB("KTV"))
 .S LKHTZ=$G(W4HSB("TZ"))
 .I $$HZMH S LKHPELE=$$TEL2^W4HZMHC(NUMBER)
 ;
 I $$SRV D  Q
 .N A S A=$G(@GLHB@(NUMBER))
 .S ORGTIME=$P(A,"\",15)
 .S LKHNAME=$P(A,"\",3)
 .S LKHKTV=$P(A,"\",4)
 .S LKHPELE=$P(A,"\",5)
 ;
 Q
 ;
 ;
DOPKOT(LKH) ;
 I $G(LKHNAME)="" S LKHNAME=$$LKH^W4L(LKH)
 I $G(LKHKTV)="" S LKHKTV=$$KTVMM^W4L(LKH)
 I '$G(LKHTZ) S LKHTZ=$$TZ^W4L(LKH)
 I $G(LKHTEL)="" S LKHTEL=$$TEL^W4L(LKH)
 I LKHTEL="",$L(LKH)>6 S LKHTEL=$$TEL^W4LHB(LKH)
 I $G(LKHPELE)="" S LKHPELE=$$PELE^W4L(LKH)
 ;
 I $G(LKHEMAIL)="" S LKHEMAIL=$$EMAIL^W4L(LKH)
 I $G(LKHFAX)="" S LKHFAX=$$FAX^W4L(LKH)
 Q
 ;
LINE ;
 W "<tr>"
 D TDFULL1 W ">&nbsp;</td></tr>"
 Q
 ;
STYLERKV(FSZ,COLOR) ;
 I '$G(FSZ) S FSZ=12
 I $G(COLOR)="" S COLOR="black"
 Q "color:"_COLOR_";font-weight:bold;font-size:"_$$^W3FSZ(FSZ)
 ;
RKV(VL,PR) ;
 I $G(VL)="" Q "&nbsp;"
 I $G(PR)="H" Q $$H2U^%L1FRM(VL)
 I $G(PR)="N" Q $S(VL<0:"<span style=""color:red"">",1:"")_$J(VL,2,2)_$S(VL<0:"</span>",1:"")
 Q VL
 ;
GLHB ;
 I $$HZMHC S GLHB=$$^W4GL("HZMHC") Q
 I $$SRV S GLHB=$$^W4GL("SRVC") Q
 S GLHB=$$^W4GL("KLF")_"(STRING,""H"")"
 Q
 ;
SRV(STAM) ;
 I $G(PR)="SRVC" Q 1
 Q 0
 ;
MAKOR(NUMBER,PR) ;
 I '$G(NUMBER) Q 1
 I $G(%ARG("MKRYD")) Q 1
 I $$GET^%W1PRM("MKRYD")=(NUMBER_$G(PR)) Q 1
 Q 0
 ;
STDEMO ;
  W "<tr><td colspan=""3"">&nbsp;</td>",!
  S DEMO="&nbsp;"
  N MSD S MSD=$$GET^%W1PRM("MSD")
  I $$DEMO^W3PRM(MSD) D
  .W " <td style=""color:red;font-size:"_$$^W3FSZ(18)_""">"
  .W $$^%W1DICT("DRAFT")
  .W "</td>",!
  I '$$DEMO^W3PRM(MSD) W "<td>&nbsp;</TD>",!
  W "</tr>",!
  Q
  ;
CODDOC(PR) ;
  N CODDOC S CODDOC=PR
  I $G(PR)="HB"!($G(PR)="HY")!($G(PR)="HBW")!($G(PR)="") S CODDOC="H"
  I $G(PR)="HMK"!($G(PR)="HMKI") S CODDOC="HMK"
  I $G(PR)="HBZ" S CODDOC="TZ"
  I $G(PR)="TZ"!($G(PR)="TM")!($G(PR)="TMZ")!($G(PR)="CB")!($G(PR)="HZMHC") S CODDOC=PR
  Q CODDOC
  ;
HZMH(STAM) ;
 I $G(PR)="HZMH" Q 1
 Q 0
 ;
HZMHC(STAM) ;
 I $G(PR)="HZMHC" Q 1
 Q 0
 ;
PY(STAM) ;
 I $G(PR)="IPY" Q 1
 Q 0
 ;
LKHDET(ORD) ;
  D TRHR
  W "<tr>"
     W "<td width=""15%"">"_$$^%W1DICT("CUSTOMNAME")_"</td>"
     W "<td width=""45%"" id=""lkh1"" align=""right"" style="""_$$STYLERKV()_""">"
      W $$H2U^%L1FRM(LKHNAME)
     W "</td>"
     N ZNMB
     S ZNMB="CUSTOMNUMBER"
     I $E($G(PR))="I" S ZNMB="SPKNUMBER"
     W "<td width=""15%"">" W $$^%W1DICT(ZNMB)_"</td>"
     W "<td id=""lkh"" style="""_$$STYLERKV_""" >"_LKH_"</td>"
  W "</tr>",!
  ;
  I $L($G(LKHFOR)) D
  .W "<tr>"
  .   W "<td width=""15%"">" W $$^%W1DICT("LKHFOR")_"</td>"
  .   W "<td id=""lkhfor"" align=""right"" style="""_$$STYLERKV()_""">"
  .    W $$H2U^%L1FRM(LKHFOR)
  .   W "</td>"
  .   W "<td>&nbsp;</td>"
  .   W "<td>&nbsp;</td>"
  .W "</tr>",!
  ;
  I $L($G(MAZMIN)) D
  .S MAZMIN=$$SPA^%L1FRM($G(MAZMIN))
  .I $L(MAZMIN),MAZMIN'=$$SPA^%L1FRM($G(LKHNAME)) D
  ..W "<tr>"
  ..   W "<td width=""15%"">" W $$^%W1DICT("MAZMIN")_"</td>"
  ..   W "<td id=""lkhfor"" align=""right"" style="""_$$STYLERKV()_""">"
  ..    W $$H2U^%L1FRM(MAZMIN)
  ..   W "</td>"
  ..   W "<td>&nbsp;</td>"
  ..   W "<td>&nbsp;</td>"
  ..W "</tr>",!
  ;
  W "<tr>",!
     W "<td>" W $$^%W1DICT("ADDR")_" </td>"
     W "<td id=""ktv"" >"_$$H2U^%L1FRM(LKHKTV)_"</td>"
     W "<td>"_$$^%W1DICT("TEL")_"</td><td id=""tel"">"_LKHTEL_"</td>"
  W "</tr>",!
  ;
  I $$HZMH!($G(PR)="HZ")!($G(PR)="HMK"&$$MM^W4PRM) D
  .W "<tr>"
  .   ;;W "<td colspan=""2"" style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
  .   W "<td>"_$$^%W1DICT("COMMENT")_"</td>"
  .   W "<td style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
  .   D 
  .    .I $$DELIS^W4PRM W $$H2U^%L1FRM($$CMNT^W4HZMST(ORD)) Q
  .    .W $$H2U^%L1FRM($$HRA(ORD))
  .   W "</td>"
  .   W "<td width=""15%"">" W $$^%W1DICT("MAZMIN")_"</td>"
  .   W "<td id=""lkhfor"" align=""right"" style="""_$$STYLERKV()_""">"
  .    W $$H2U^%L1FRM($$MAZMIN^W4HZMST(ORD))
  .    I $L($G(LKHPELE)),LKHPELE'=$G(LKHTEL) W " "_LKHPELE
  .   W "</td>"
  .W "</tr>",!
  ;
  W "<tr>",!
     W "<td>" W $$^%W1DICT("EMAIL")_" </td>"
     ;
     W "<td id=""email"" >"_$$H2U^%L1FRM($G(LKHEMAIL))_"</td>"
     W "<td>"_$$^%W1DICT("FAX")_"</td><td id=""fax"">"_$G(LKHFAX)_"</td>"
  W "</tr>",!
  ;
  W "<tr>",!
    I '$$SRV,'$$HZMHC D
    .W "<td>" W $$^%W1DICT("TODATE")_" </td>"
    I $$SRV!$$HZMHC D
    .W "<td>" W $$^%W1DICT("DATE")_" </td>"
    ;
    W "<td id=""todate"" "_$$^%W1ALIGN_" style="""_$$STYLERKV(16,"BROWN")_""">"
     W DAT
     D TIME(PR,NUMBER)
    W "</td>"
    ;
    I '$$SRV,'$$HZMHC D
    .W "<td>"_$$^%W1DICT("BUSINESSID")_"</td>"
    .I $$MAKOR(NUMBER,$G(PR))&'$G(NUMBER) D
    ..;;W "<td><input type=""text"" id=""TZ"" value="""_LKHTZ_""" maxlength=""12"" size=""9"" "_$S(LKHTZ:" readonly=""readonly""",1:"")_" ></td>"
    ..W "<td><input type=""text"" id=""TZ"" value="""_LKHTZ_""" maxlength=""12"" size=""9"" ></td>"
    .I '$$MAKOR(NUMBER,$G(PR))!$G(NUMBER) D
    ..W "<td id=""TZ"">"_LKHTZ_"</td>"
    ;
    I $$SRV!$$HZMHC D
    .W "<td>"_$$^%W1DICT("PELE")_"</td><td id=""pele"">"_$G(LKHPELE)_"</td>",!
 W "</tr>",!
 ;
 I $$HZMHC D TRHR
 ;
 ;;I '$$HZMHC,'$$HZMH,$$ITRA^W4PRM D
 .W "<tr>"
 .W " <td>"_$$^%W1DICT("ITRALKH")_"</td>"
 .W " <td id=""itra"" dir=""LTR"" "_$$^%W1ALIGN_" style="""_$$STYLERKV_""">"
 . W $J($$CBH^W4KLOST(LKH,DAT),2,2)_" "_$$^W4SMBMTB
 . W "</td>"
 .W "</tr>",!
 ;
 I $$HZMH!($G(PR)="HZ") D
 .W "<tr>"
 .W " <td>"_$$^%W1DICT("SOADIM")_"</td>"
 .W " <td id=""soadim"" dir=""LTR"" "_$$^%W1ALIGN_" style="""_$$STYLERKV_""">"
 .  W $$SOAD^W4HZMST(ORD)
 .W " </td>"
 .
 .W " <td>"_$$^%W1DICT("RECEIVER")_"</td>"
 .W " <td>"
 .  W $$H2U^%L1FRM($$^W4NAME($$MKBL^W4HZMST(ORD)))
 .W " </td>"
 .
 .W "</tr>",!
 .
 .I $G(ORD)>0,$$HZMLAK^W4HZMST(ORD)'?.P D
 ..W "<tr>"
 ..W " <td>"_$$^%W1DICT("AUTHNO")_"</td>"
 ..W " <td>"_$$H2U^%L1FRM($$HZMLAK^W4HZMST(ORD))_"</td>"
 ..W "</tr>",!
 ;
 ;
 Q
 ;
 ;
TDFULL ;
 I $$LOGO W "<td " Q
 D TDFULL1
 Q
TDFULL1 ;
 W "<td colspan=""4"" "
 Q
 ;
LOGO(STAM) ;
 ;;I $G(%ARG("MAIL")) Q 0
 I $G(@$$^W4PL@("LOGO"))?1E.E1"."1A.A Q 1
 Q 0
 ;
PICLOGO ;
 N PICLOGO S PICLOGO=$G(@$$^W4PL@("LOGO")) Q:PICLOGO=""
 N WEB ;;S WEB="" I $G(%ARG("MAIL")) S WEB=$$WEB^W3MAIN
 S WEB=$$WEB^W3MAIN(1)
 I $G(%ARG("MAIL")) S WEB=$$WEBL^W3MAIN
 W "<img src="""_WEB_PICLOGO_""" "
 I $G(@$$^W4PL@("LOGO","HEIGHT")) W " height="""_^("HEIGHT")_""" "
 I $G(@$$^W4PL@("LOGO","WIDTH")) W " width="""_^("WIDTH")_""" "
 W " />"
 Q
 ;
TDSP ;
 W "<td>"_$$NBSP^%L1FRM(4)_"</td>"
 Q
 ;
TRHR ;
 W "<tr><td colspan=""10""><hr style=""height:1px;border-style:dotted""></td>"
 Q
 ;
NOMYDETS(STAM) ; 
 I '$G(%ARG("PRINT")) Q 0
 Q $$NOMYDETS^W4PRM 
 ;
LK4HSB 
 S ORGTIME=$G(W4HSB("ISSUETIME"))
 S LKHTEL=$G(W4HSB("TEL"))
 S LKHPELE=$G(W4HSB("PELE"))
 S LKHNAME=$G(W4HSB("LKHNAME"))
 S LKHKTV=$G(W4HSB("KTV"))
 S LKHTZ=$G(W4HSB("TZ"))
 S LKHEMAIL=$G(W4HSB("EMAIL"))
 S LKHFAX=$G(W4HSB("FAX"))
 Q
 ;
TIME(PR,NUMBER) ; 
 I $$ELPOSDOC(PR) D
 .N NUMBER S NUMBER=$$GETP^%W1PRM("HZM")
 .I '$$ADSHAA^W4HZMST(NUMBER) D  Q
 ..W "&nbsp;&nbsp;"_$$^%W1DICT("TOTIME")_" "_$$SHAA^W4HZMST(NUMBER)
 .W "&nbsp;&nbsp;"_$$^%W1DICT("TOPERIOD")_" "_$$ADSHAA^W4HZMST(NUMBER)_" - "_$$SHAA^W4HZMST(NUMBER)
 Q
 ;
ELPOSDOC(PR) ;
 I $$HZMH!(PR="HZ")!(PR="HMK"),$$^W4ELPOS Q 1
 Q 0 
 ;
 ;
LOGODET ;
 N WD S WD=$G(%ARG("LOGODETWD"),98)
 W "<table width="""_WD_"%"" dir="""_$$^%W1DIR_""" border=""0"" "
  W ">",!
 W " <tr><td width=""50%"">"
  W " <table width=""100%"" ",!
  W ">",! 
   ;
   W " <tr><td width=""40%"">"_$$^%W1DICT("ADDRESS")_"</td>"
    W "<td>"_$$H2U^%L1FRM(MYKTV)_"</td>"
   W "</tr>",!
 
 I $L(MYDOAR),MYDOAR'=MYKTV D
 . W " <tr>"
 .  W " <td >"_$$^%W1DICT("POSTADDRESS")_"</td>"
 .  W " <td>"_$$H2U^%L1FRM(MYDOAR)_"</td>"
 . W " </tr>",!
 
   W " <tr>"
   W "  <td>",$$^%W1DICT("MYESEK")_"</td>"
    W " <td>"_MYESEK_"</td>"
   W " </tr>",!
 
   W " <tr>"
   W "  <td>",$$^%W1DICT("TEL")_"</td>"
    W " <td>"_MYTEL_"</td>"
   W " </tr>",!
 
   I MYFAX D
   .W " <tr>"
   .W "  <td>",$$^%W1DICT("FAX")_"</td>"
   . W " <td>"_MYFAX_"</td>"
   .W " </tr>",!
 
   I $G(MEUHAD) D
   .W " <tr>"
   .W "  <td>",$$^%W1DICT("MEUHAD")_"</td>"
   . W " <td>"_MEUHAD_"</td>"
   .W " </tr>",!
   ;
   I $L($G(MYEMAIL)) D
   .W " <tr>"
   .W "  <td>",$$^%W1DICT("EMAIL")_"</td>"
   . W " <td><a href='mailto:"_MYEMAIL_"'>"_MYEMAIL_"</a></td>"
   .W " </tr>",!
   ;
  I $L($G(MYSITE)) D
   .W " <tr>"
   .W "  <td>",$$^%W1DICT("SITE")_"</td>"
   . W " <td><a href='"_MYSITE_"'>"_MYSITE_"</a></td>"
   .W " </tr>",!
  W "</table>",!
  W "</td>"
  ;
  W "<td width=""50%"" "_$$INV^%W1ALIGN_" >"
   D PICLOGO
  W "</td>",!
  ;
  W "</tr>",!
 W "</table>",!
 Q
 ;
KOTACNTD ;
 W "<dev id=""divacnt"" align=""center"" style=""display:none;position:absolute;left:0;top:985px;width:100%"" >",! ; -- WAS 1035
 W "<hr>",!
 W "<table width=""100%"">",!
 N AC S AC="" F  S AC=$O(@$$^W4GL("W4ACNT")@(AC)) Q:AC=""  D
 .N A S A=$G(^(AC))
 .W "<tr>"
 . W "<td>"_$$^%W1DICT("BANK")_" : "_$P(A,"\")_" "_$$H2U^%L1FRM($P(A,"\",2))_"</td>"
 . W "<td>"_$$^%W1DICT("SNIF")_" : "_$P(A,"\",3)_"</td>"
 . W "<td>"_$$^%W1DICT("ACCOUNT")_" : "_$P(A,"\",4)_"</td>"
 .W "</tr>",!
 D KOTACNTTX
 W "</table>",!
 W "</dev>",!
 Q
 ;
KOTACNTTX ;
 I $G(@$$^W4PRM@("KOTACNTT"))'="" D
 .W "<tr>"
 .W "<td colspan=""6"">"
 . W $$H2U^%L1FRM($G(@$$^W4PRM@("KOTACNTT")))
 .W "</td>"
 .W "</tr>",!
 Q
 ;
ORD(NOM,PR) ;
 N ORD I '$G(NOM) Q $$GETP^%W1PRM("HZM")
 I $E(PR,1,2)="HZ" Q NOM
 I PR="HMK" S ORD=$P($G(@$$^W4GL("P1HB")@(NOM)),"\")
 I PR="TM" S ORD=$P($G(@$$^W4GL("P1TM")@(NOM)),"\")
 I $$GETP^%W1PRM("HZM") Q $$GETP^%W1PRM("HZM")
 Q NOM
 ;
HRA(ORD) ; 
 N HRA S HRA=$$HRA^W4HZMST(ORD)
 I HRA'["[" Q HRA
 S HRA1=$P(HRA,"[")
 ;
 N J S J=$F(HRA,":MSH") I J<0 Q HRA
 I $G(@$$^W4PRM@("SHOWHRA")) D
 .S HRA1=HRA1_" ["_$E(HRA,J,$L(HRA))
 Q HRA1 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
