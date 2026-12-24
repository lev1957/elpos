W4HBPY(SPK,NOMPY,SHOW) ; [ 23.06.22 11:16 ] [ 22.06.22 14:57 ] [ 17.09.18 07:29 ] 
 N (JB,%ARG,%REM,SPK,NOMPY,SHOW)
 W "<div align=""center"">",!
 W "<br />",!
 S ETEK=0,EDIT=0
 I '$G(SPK),$G(NOMPY) S SPK=$$SPK^W4PY(NOMPY)
 ;
 I $G(%ARG("PRINT"))!$G(%ARG("VIEWONLY"))!($G(SHOW)=1) S ETEK=1
 I '$G(SHOW),'$G(%ARG("PRINT")),'$G(%ARG("VIEWONLY")),$G(NOMPY) S EDIT=1
 ;
 I $G(NOMPY),EDIT D
 .W "<span style=""color:black;font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("PAYMENT")_" "_NOMPY_"</span>",!
 .W "<br />",!
 .W "<br />",!
 ;
 S SHHB=0
 D INVOICESLIST
 ;
 W "</div>",!
 ;
 I 'SHHB,'$G(NOMPY) D  Q
 .W "<script>",!
 .W " Back()",!
 .W "</script>",!
 ;
 W "<br />",!
 ;
 I '$G(ETEK) D
 .W "<div id=""divbut"" align=""center"">"
 .W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
 .W "<tr>",!
 . W " <td>",!
 .  D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit('"_SPK_"','"_NOMPY_"')","color:green",",,,100")
 .  W "</td>",!
 .  W "<td>&nbsp;</td>",!
 .  W "<td>",!
 .   D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
 .  W " </td>",!
 . W "</tr>",!
 .W "</table>",!
 .W "</div>",!
 Q
 ;
 ;
LINE ;
 W "<tr><td></td><td></td></tr>",!
 Q
 ;
INVOICESLIST ;
 I $G(SPK)="" Q
 N STRING,TOT S STRING=SPK
 I $G(EDIT)!'$G(NOMPY) D
 .W "<table border=""0""  width=""60%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 .W "  <tr>",!
 .S TOT=$J($$TOT(NOMPY),2,2),TOTPAID=$J($$TOTALPAID(NOMPY),2,2)
 .W "  <td width=""18%""><b>"_$$^%W1DICT("TOTAL4PAY")_" : </b></td>",!
 .W "  <td id=""totalpy"" "_$$STYLEBLACK_" >"_$J(TOT,2,2)_"</td>",!
 .W "  <td width=""16%""><b>"_$$^%W1DICT("TOTALPAID")_" : </b></td>",!
 .W "  <td id=""totalpaid"" "_$$STYLEBLACK_">"_TOTPAID_"</td>",!
 .W "  <td width=""10%""><b>"_$$^%W1DICT("BALANCE")_" : </b></td>",!
 .W "  <td id=""itrapy"" "_$$STYLEBLACK_" >"_$J(TOT-TOTPAID,2,2)_"</td>",!
 .W "</tr>",!
 .W "</table>",!
 .W "<br />",!
 ;
 W "<table id=""listinvoices"" border=""1""  width=""60%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 W "<caption style=""color:black;font-size:"_$$^W3FSZ_""">"_$$^%W1DICT("INVOICES4PAYMENT")_"</caption>",!
 W "  <tr>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("INVOICE")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("TODATE")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SUM")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("PAIDBEFORE")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("PAIDINPAYMENT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("BALANCE")
 W "   </th>",!
 I '$G(ETEK) D
 .W "   <th>",!
 .W "    "_$$^%W1DICT("SIGN")
 .W "   </th>",!
 W "  </tr>",!
 ;
 N GLHB,DIR D GLHB,GLPY,DIR
 ;
 S SHHB=0
 I $G(ETEK)!$G(EDIT) D
 .N HB,A,N,W4HSB
 .S HB="" F  S HB=$O(@GLPY@(NOMPY,"H",HB)) Q:HB=""  D
 ..S CODDOC=$S(HB>0:"IHB",1:"IHBZ")
 ..D ^W4HSBGET(HB,"IHB",SPK) Q:$D(W4HSB)<10
 ..S SHHB=SHHB+1
 ..S N=HB
 ..D TRSTYLE
 ..D LINEINV(HB)
 ..W "</tr>",!
 ;
 I '$G(ETEK)!$G(EDIT) D
 .N N,A D TMPY
 .D
 ..S N="" F  S N=$O(@$$^W4GLS@(SPK,"IHB",N)) Q:N=""  D
 ...I $G(EDIT),$D(@TMPY@("H",N)) Q
 ...D LINEHB(SPK,"IHB",N)
 ..S N="" F  S N=$O(@$$^W4GLS@(SPK,"IHBZ",N)) Q:N=""  D
 ...I $G(EDIT),$D(@TMPY@("H",N)) Q
 ...D LINEHB(SPK,"IHBZ",N)
 ;
 W " </table>",!
 Q
 ;
 ;
LINEHB(SPK,CODDOC,N) ;
 N W4HSB
 N DT1,DT2 S (DT1,DT2)=""
 I $G(%ARG("DAT1")) S DT1=$$^%L1DC(%ARG("DAT1"),3)
 I $G(%ARG("DAT2")) S DT2=$$^%L1DC(%ARG("DAT2"),3)
 ;
 D ^W4HSBGET(N,CODDOC,SPK) Q:$D(W4HSB)<10
 I +W4HSB("TOT")=+W4HSB("PAID"),'$G(EDIT) Q
 ;;W "NPY="_W4HSB("NPY")_"  NOMPY="_NOMPY,!
 I $G(EDIT),+W4HSB("TOT")=+W4HSB("PAID"),+$P($G(W4HSB("NPY")),":",2)'=+NOMPY Q
 N DT S DT=$$^%L1DC(W4HSB("TODATE"),3)
 I DT1,DT<DT1 Q
 I DT2,DT>DT2 Q
 S SHHB=SHHB+1
 D TRSTYLE
 I CODDOC="IHBZ",$E(N)'="-" S N="-"_N
 D LINEINV(N)
 W "</tr>",!
 Q
 ;
LINEINV(N)
 N PAIDPY D TMPY
 S PAIDPY=$$PAIDPY(NOMPY,N)
 W " <td " D SHOWINVOICE(SPK,CODDOC,N) W ">&nbsp;&nbsp;&nbsp;"_N_"</td>"
 W " <td " D SHOWINVOICE(SPK,CODDOC,N) W ">&nbsp;&nbsp;"_W4HSB("TODATE")_"</td>",!
 W " <td " D SHOWINVOICE(SPK,CODDOC,N) W ">&nbsp;"_$J(W4HSB("TOT"),2,2)_"</td>",!
 W " <td " D SHOWINVOICE(SPK,CODDOC,N) W ">&nbsp;"_$J(W4HSB("PAID")-PAIDPY,2,2)_"</td>",!
 W " <td " D SHOWINVOICE(SPK,CODDOC,N) W ">&nbsp;<span id=""paid"_N_""" style=""color:black"">"_PAIDPY_"</span></td>",!
 W " <td " D SHOWINVOICE(SPK,CODDOC,N) W ">&nbsp;<span id=""itrahb"_N_""">"_$J(W4HSB("TOT")-W4HSB("PAID"),2,2)_"</span></td>",!
 I '$G(NOMPY)!$$UPDHB D
 .W " <td align=""center"" >"
 .  W "<input type=""checkbox"" id=""chkbox"_N_""" "
 .   I $D(@TMPY@("H",N)) W " checked=""checked"" "
 .   W "onClick=""ClickChkBox(this,'"_N_"')"" >"
 .W " </td>",!
 Q
 ;
SPAN(STAM) ;
 Q " <span style=""color:black"""
 ;
SHOWINVOICE(SPK,CODDOC,N) ;
 W " style=""cursor:pointer"" onClick=""ShowSupplInvoice('"_SPK_"','"_N_"','ifr','"_CODDOC_"','1')"""
 Q
 ;
STYLEBLACK(STAM) ;
 Q " style=""color:black;font-weight:bold;text-align:right"""
 ;
TOTALPAID(NOMPY) ;
 I '$G(NOMPY) Q $$TOTPAID^W4SPPY(0)
 Q $$TOTPAID^W4PY(NOMPY)
 ;
TOT(NOMPY) ;
 Q $$TOPAY^W4SPPY(NOMPY)
 ;
DAT(NOMPY) ;
 D TMPY
 I '$G(NOMPY) Q $P($G(@TMPY),"\",2)
 Q $$PAYMDAT^W4PY(NOMPY)
 ;
PAIDPY(NOMPY,NOMHB) ;
 I '$G(NOMPY) Q ""
 Q $P($G(@GLPY@(NOMPY,"H",NOMHB)),"\",2)
 ;
GLPY ;
 S GLPY=$$^W4GL("W4TSHL")
 Q
 ;
GLHB ;
 S GLHB=$$^W4GLS
 Q
 ;
DIR S DIR=$$^W4INPDIR
 Q
 ;
 ;
PUT(PRM) ;
 N (PRM,JB,%ARG,%REM)
 N TMPY D TMPY
 ;
 S (STRING,SPK)=$P(PRM,";")
 S NOMPY=$P(PRM,";",2)
 S DAT1=$P(PRM,";",3)
 S DAT2=$P(PRM,";",4)
 S UPDHB=$P(PRM,";",5)
 ;
 I 'SPK Q "SUPPLIERNUMBERISWRONG"
 ;
 S STR=$P(PRM,";",6,$L(PRM,";")-1)
 D PUT^%W3DEB("W4HBPY-PUT","SPK=SPK & NOMPY=NOMPY & STR=STR")
 ;
 N SSUM S SSUM=0
 L +@TMPY@(NOMPY):2
 K @TMPY@("H")
 ;
 F I=1:1:$L(STR,";") D
 .N A,HB,SUM
 .S A=$P(STR,";",I)
 .S HB=$P(A,"~")
 .S SUM=$P(A,"~",2)
 .I 'HB!'SUM Q
 .S SSUM=SSUM+SUM
 .S @TMPY@("H",HB)=SUM
 ;
 S $P(@TMPY,"\")=SPK
 S NAME=$P($G(@TMPY),"\",3)
 I NAME="" S NAME=$$NAME^W4SPK(SPK)
 S $P(@TMPY,"\",3)=NAME
 S $P(@TMPY,"\",5)=DAT1
 S $P(@TMPY,"\",6)=DAT2
 S $P(@TMPY,"\",7)=SSUM
 S AHNIK=$P($G(@TMPY),"\",17)
 I 'AHNIK S AHNIK=$$AHNIKMAS^W4SPK(SPK)
 S $P(@TMPY,"\",17)=AHNIK
 S TOKNIK=$P($G(@TMPY),"\",18)
 I 'TOKNIK S TOKNIK=$$NIKMASAD^W4SPK(SPK)
 S $P(@TMPY,"\",18)=TOKNIK
 S YA=$P($G(@TMPY),"\",19)
 I 'YA S YA=$$SHOTEF^W4SPK(SPK)
 S $P(@TMPY,"\",19)=YA
 ;
 I UPDHB D
 .K @$$GLPY^W4SPPY(NOMPY)@("H")
 .M @$$GLPY^W4SPPY(NOMPY)@("H")=@$$TMPY^W4SPPY@("H")
 .S $P(@$$GLPY^W4SPPY(NOMPY),"\",7)=SSUM
 ;
 L  ;
 Q 1
 ;
TRSTYLE ;
 W "<tr"
 W ">"
 Q
 ;
TMPY S TMPY=$$^W4MAIN("TMPY")
 Q
 ;
INIT ;
 D ^W3CSS,TMPY,GLPY
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 ;
 I $G(%ARG("FIRST")),$G(%ARG("NOMPY")),'$G(%ARG("SHOW")),'$G(%ARG("VIEWONLY")) D
 .N NOM S NOM=%ARG("NOMPY")
 .K @TMPY M @TMPY=@GLPY@(NOM)
 Q
 ;
UPDHB() ; 
 Q +$G(%ARG("UPDHB"))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
