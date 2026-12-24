W4KOTINP(NUMBER,SPK,DAT,VD,EDIT) ; [ 18.08.15 09:30 ] [ 08.02.14 18:32 ] [ 21.01.14 09:23 ]
  D PUT^%W3DEB("W4KOTINP","NUMBER=NUMBER&SPK=SPK&DAT=DAT&VD=VD&EDIT=EDIT")
  I $G(SPK)="" Q
  I $G(VD)="" Q
  ;
  N STRING S STRING=SPK
  ;
  N CODDOC S CODDOC=$$CODDOC(VD)
  ;
  D GLHB(VD,SPK)
  D GETINP^W4HSBGET(CODDOC,SPK,NUMBER)
  ;
  D MYKOT
  ;
  W "<div align=""center"">",!
  W "<table border=""0"" width=""90%"" dir="""_$$^%W1DIR_""">",!
  D LINE
  ;
  D MYDETAILS
  ;
  N MSD S MSD=$$GET^%W1PRM("MSD")
  I $$DEMO^W3PRM(MSD) D STDEMO
  ;
  D DOCNAME
  ;
  W "<tr><td colspan=""4"">&nbsp;</td></tr>",!
  ;
  I $G(NUMBER) D
  .D TYPINGTIME
  .D GETKOT(SPK,NUMBER,$G(VD))
  ;
  I $G(SPKNAME)="" S SPKNAME=$$NAME^W4SPK(SPK)
  I $G(SPKKTV)="" S SPKKTV=$$KTVMM^W4SPK(SPK)
  I $G(SPKTZ)=""!($$FUNC^%UCASE(SPKTZ)="UNDEFINED") S SPKTZ=$$TZ^W4SPK(SPK)
  S SPKTEL=$$TEL^W4SPK(SPK)
  I $G(SPKPELE)="" S SPKPELE=$$PELE^W4SPK(SPK)
  ;
  S SPKEMAIL=$$EMAIL^W4SPK(SPK)
  S SPKFAX=$$FAX^W4SPK(SPK)
  ;
  W "<tr>",!
   W "<td>" W $$^%W1DICT("TODATE")_" </td>",!
   W "<td id=""todate"" dir=""LTR"" "_$$^%W1ALIGN_" style="""_$$STYLERKV_""">"_DAT_"</td>",!
    ;
   W "<td>" W $$^%W1DICT("TYPINGTIME")_" </td>",!
   W "<td id=""typingdate"" dir=""LTR"" "_$$^%W1ALIGN_" style="""_$$STYLERKV_""">"_$G(W4HSB("ISSUETIME"))_"</td>",!
  W "</tr>",!
  ;
  I VD["IHB" D
  .W "<tr>",!
  . W "<td>" W $$^%W1DICT("PAYMENTDATE")_" </td>",!
  . W "<td id=""paymentdate"" dir=""LTR"" "_$$^%W1ALIGN_" style="""_$$STYLERKV_""">"_$G(W4HSB("PDATE"))_"</td>",!
  .  ;
  . W "<td>" W $$^%W1DICT("PAID")_" </td>",!
  . W "<td id=""paid"" dir=""LTR"" "_$$^%W1ALIGN_" style="""_$$STYLERKV_""">"_$G(W4HSB("PAID"))_"</td>",!
  .W "</tr>",!
  ;
  I $G(SPK) D
  .W "<tr>"
  .   W "<td width=""12%"">"_$$^%W1DICT("NAME")_"</td>"
  .   W "<td id=""spk1"" align=""right"" style="""_$$STYLERKV()_""">"_$$SPKNAME_"</td>"
  .   W "<td width=""15%"">" W $$^%W1DICT("SPKNUMBER")_"</td>"
  .   W "<td id=""spk"" style="""_$$STYLERKV_""">"_SPK_"</td>"
  .W "</tr>",!
  ;
  I VD="ITK" D  G KOTE
  .N DEP,DEPNAME S (DEP,DEPNAME)=""
  .I $G(W4HSB("DEP")) S DEP=W4HSB("DEP")
  .I $G(%ARG("DEP")) S DEP=%ARG("DEP")
  .I $L($G(W4HSB("DEPNAME"))) S DEPNAME=W4HSB("DEPNAME")
  .I DEPNAME="",DEP S DEPNAME=$G(@$$^W4GL("DEP")@(DEP))
  .I DEP D
  ..W "<tr>"
  ..   W "<td width=""15%"">" W $$^%W1DICT("DEPNUMBER")_"</td>"
  ..   W "<td id=""spk"" style="""_$$STYLERKV_""">"_DEP_"</td>"
  ..   W "<td width=""12%"">"_$$^%W1DICT("NAME")_"</td>"
  ..   W "<td id=""spk1"" align=""right"" style="""_$$STYLERKV()_""">"_$$H2U^%L1FRM(DEPNAME)_"</td>"
  ..W "</tr>",!
  ;
  W "<tr>",!
     W "<td>" W $$^%W1DICT("ADDR")_" </td>"
     W "<td id=""ktv"" >"_$$SPKKTV_"</td>"
     W "<td>"_$$^%W1DICT("TEL")_"</td><td id=""tel"">"_SPKTEL_"</td>"
  W "</tr>",!
  ;
  W "<tr>",!
    W "<td>"_$$^%W1DICT("BUSINESSID")_"</td>"
    W "<td id=""TZ"">"_$$SPKTZ_"</td>"
    ;
    W "<td>"_$$^%W1DICT("PELE")_"</td><td id=""pele"">"_$G(SPKPELE)_"</td>",!
  W "</tr>",!
 ;
  W "<tr>",!
    W "<td>"_$$^%W1DICT("EMAIL")_"</td>"
    W "<td id=""email"">"_$G(SPKEMAIL)_"</td>"
    ;
    W "<td>"_$$^%W1DICT("FAX")_"</td><td id=""fax"">"_$G(SPKFAX)_"</td>",!
  W "</tr>",!
 ;
 ;
KOTE ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
MYDETAILS ;
  I $$NOMYDETS^W4PRM Q
  ;---------------------- ESEK DETAILS ------------------
  W "<tr>"
     W "<td colspan=""4"" align=""center"" style="""_$$STYLERKV()_""">"
      W $$H2U^%L1FRM(MYKTV)
     W "</td>"
  W "</tr>",!
  ;
  W "<tr>"
     W "<td width=""10%"">" W $$^%W1DICT("TEL")_"</td>"
     W "<td style="""_$$STYLERKV_""" width=""40%"">"_MYTEL_"</td>"
     W "<td width=""20%"">"_$$^%W1DICT("MYESEK")_"</td>",!
     W "<td align=""right"" style="""_$$STYLERKV()_""">"_MYESEK_"</td>"
  W "</tr>",!
  ;
  W "<tr>"
     W "<td>" W $S($L(MYFAX):$$^%W1DICT("FAX"),1:"&nbsp;")_"</td>"
     W "<td style="""_$$STYLERKV_""">"_MYFAX_"</td>"
     W "<td>"_$S($L(MYEMAIL):$$^%W1DICT("EMAIL"),1:"&nbsp;")_"</td>",!
     W "<td align=""right"" style="""_$$STYLERKV()_""">"_MYEMAIL_"</td>"
  W "</tr>",!
 Q
 ;
 ;
MYKOT ;
 I $G(@$$^W4GL("PLUK"))'["MLY" G MYKOT1
 N MRK S MRK=$G(@$$^W4GLM("STAT(""MLY"",""EM"",""MRKZ"")"))
 S MYNAME=$$MYNAME
 I $G(@$$^W4PL@("LOGO")) S MYLOGO=@$$^W4PL@("LOGO"),MYNAME=""
 S MYKTV=$P($G(@$$^W4GLM("YZRN")@(MRK,10)),"*")
 S MYTEL=$P($G(@$$^W4GLM("YZRN")@(MRK,10)),"*",5)
 S MYESEK=$P($G(@$$^W4GLM("YZRN")@(MRK,10)),"*",12)
 S MYFAX=$P($G(@$$^W4GLM("YZRN")@(MRK,10)),"*",11)
 S MYEMAIL=$P($G(@$$^W4GLM("YZRN")@(MRK,4)),"*",3)
 Q
 ;
MYKOT1 ;
 S MYNAME=$$MYNAME
 I $G(@$$^W4PL@("LOGO")) S MYLOGO=@$$^W4PL@("LOGO"),MYNAME=""
 S MYKTV=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",2))),"#",""),"_")
 S MYTEL=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",3))),"#",""),"_")
 S MYESEK=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",4))),"#",""),"_")
 S MYFAX=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",5))),"#",""),"_")
 S MYEMAIL=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",6))),"#",""),"_")
 Q
 ;
MYNAME(STAM) ;
 N HD
 S HD=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",1))),"#",""),"_")
 ;;I $G(@$$^W4GL("PLUK"))["MLY" S HD=$G(@$$^W4GLM("YZRN")@(1000))
 N MSD S MSD=$$GET^%W1PRM("MSD")
 I $$DEMO^W3PRM(MSD) S HD="DEMO - "_HD
 Q HD
 ;
DOCNAME ;
  ;------------ MAKOR OR ETEK , NAZV DOC, NOMER
  I $G(VD)="IHB"!($G(VD)="ITM")!($G(VD)="IHBZ")!($G(VD)="ITZ")!(VD="ITK")!(VD="IHZ") D
  .W "<tr>"
  .W " <td colspan=""4"" "
  .W "   style=""text-align:center;color:black;font-size:"_$$^W3FSZ(18)_""""
  .W "   id=""invoicenumber"">"
  .W $S(VD="IHBZ":$$^%W1DICT("SUPPLDEBINVOICE"),VD="ITM":$$^%W1DICT("SUPPLDLVDOC"),VD="ITZ":$$^%W1DICT("INCOMEDLVBACKDOC"),VD="IHZ":$$^%W1DICT("ORDER2SUPPLIER"),VD="ITK":$$^%W1DICT("TKDOC"),1:$$^%W1DICT("SUPPLINVOICE"))_" "
  .I NUMBER W " "_$$^%W1DICT("NPP")_" &nbsp;"_NUMBER
  .W "</td>",!
  .;W " <td>"
  .;W "&nbsp;"
  .;W " </td>"
  .W "</tr>",!
  ;
  I $G(VD)="IPY" D
  .W "<tr>",!
  .W " <td colspan=""4"" style=""text-align:center;color:black;font-size:"_$$^W3FSZ(18)_""" id=""prcofrnumber"">"
  .  W $$^%W1DICT("PAYMENT")_" "_$G(NUMBER)
  .W " </td>",!
  .W "</tr>",!
  .Q
  .W "<tr>"
  .W " <td colspan=""3"" style=""text-align:center;color:black;font-size:"_$$^W3FSZ(18)_""" id=""paymntnumber"">"
  .  W $$^%W1DICT("PAYMENTNMB")_" "_$S(NUMBER:NUMBER,1:"")
  .W " </td>",!
  .W " <td>"
  .W "&nbsp;"
  .W " </td>",!
  .W "</tr>",!
  ;
  Q
 ;
 ;
TYPINGTIME ;
  Q
  I $G(NUMBER)>0 D
  .W "<tr>"
  .W " <td>&nbsp;</td><td>&nbsp;</td>"
  .N ORGTIME
  .D GETKOT(SPK,NUMBER,VD)
  .W " <td colspan=""2"">"_$$^%W1DICT("ORIGINALTIME")_" "_ORGTIME_"</td>"
  .W "</tr>",!
  ;
 Q
 ;
 ;
GETKOT(STRING,NUMBER,VD) ;
 ;
 D GLHB(VD,STRING)
 ;
 D ^W4HSBGET(NUMBER,$$CODDOC($G(VD)),STRING)
 S ORGTIME=$G(W4HSB("TYPINGTIME"))
 S SPKNAME=$G(W4HSB("SPKNAME"))
 S SPKKTV=$G(W4HSB("KTV"))
 S SPKTZ=$G(W4HSB("TZ"))
 Q
 ;
LINE ;
 W "<tr><td></td><td></td></tr>"
 Q
 ;
STYLERKV() ;
 Q "color:black;font-weight:bold;font-size:"_$$^W3FSZ(12)
 ;
RKV(VL,VD) ;
 I $G(VL)="" Q "&nbsp;"
 I $G(VD)="H" Q $$H2U^%L1FRM(VL)
 I $G(VD)="N" Q $S(VL<0:"<span style=""color:red"">",1:"")_$J(VL,2,2)_$S(VL<0:"</span>",1:"")
 Q VL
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
CODDOC(VD) ;
  Q VD
  ;
GLHB(VD,SPK)
 S GLHB=$$^W4GLS Q:GLHB=""
 S GLHB=GLHB_"("""_SPK_""","""_VD_""")"
 Q
 ;
SPKNAME(STAM) ;
 Q $$H2U^%L1FRM(SPKNAME)
 ;
SPKKTV(STAM) ;
 Q $$H2U^%L1FRM(SPKKTV)
 ;
SPKTZ(STAM) ;
 Q $$H2U^%L1FRM(SPKTZ)
 ;
