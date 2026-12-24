W3ORDVW(PC) ; [ 11.10.26 13:49 ] [ 17.06.26 10:52 ] [ 04.05.26 13:50 ] 
 ; PC = 1 - SHOW FROM CUSTOMER ORDER
 ; PC = 1.5 - SHOW FROM CUSTOMER ORDER (COMPRESS VIEW)
 ; PC = 2 - SHOW FROM CUSTOMER LIST ORDER ( FOR COPY ORDERS )
 ; PC = 3 - SHOW FROM RECEIVE LIST ORDER
 ;             CODE - REGISTRY CUSTOMER,
 ;             WITHOUT CODE - RESTAURANT
 ;             CODE="http://..." NEW CUSTOMER
 ;----------------------------------------------------------------------------
 N (%ARG,JB,PC,W3ORDLS,W3FAXHTM,%REM,COMPRVIEW,COMPRDEL)
 ;
 ;;S ^AA("W3ORDVW","PC")=PC
 K @$$^W3TMPORD@(JB,"BACK")
 S JB0=JB
 ;
 D INIT
 ;
 I $G(W3ORDLS) N JB S JB=+W3ORDLS
 ;
 ;;W "W3ORDLS="_W3ORDLS_"  JB="_JB_" MD="_MSD,!
 ;
 D W("<div align=""center"" >")
 ;
 I PC=1!(PC=1.5),'$$CLOSE^W3HZMST(JB),'$G(W3ORDLS),'$G(W3FAXHTM),'$$MKR^W3HZMST(JB) D
 .I $$^W3HZMH(JB),$$ONLINE^W4DLVCSR Q
 .I $$ONLINE^W4DLVCSR S $P(@$$^W3TMPORD@(JB),"~",38)=$$AHUZ^W3HZTFR
 .
 .N IND S IND=$$CITY^W3HZMST(JB)_":"_$$STREET^W3HZMST(JB)_":"_$$HOME^W3HZMST(JB)
 .S $P(@$$^W3TMPORD@(JB),"~",8)=$J($$AHUZ^W3HZMST(JB)*$$TOTORD("D")*.01,2,2)
 .S $P(@$$^W3TMPORD@(JB),"~",11)=$$TSHL^W3HZMST(JB)
 .S $P(@$$^W3TMPORD@(JB),"~",9)=$$DMSH^W3HZMST(JB)
 ;
 D HDMSD(MSD)
 ;
 I '$G(W3FAXHTM) D
 .N STYLEHD S STYLEHD=""
 .I $$COLOR^W3CSS="RW" S STYLEHD=" style=""background-color:white;color:#cc0000"" "
 .
 .D W("<table id=""TblHeadVw"" name=""TblHeadVw"" class=""hdvw"" "_STYLEHD_" width="""_$S(PC:"100%",1:"70%")_""" border=""0"">")
 .N ORDERHD
 .S ORDERHD=$$^%W1DICT("ORDER")_" "_$$NOM
 .I '$D(@$$^W3ORD(+$$HZ)@(+$$HZ)) D
 ..I '$$^W3HZMH(+$$HZ) S ORDERHD=$$^%W1DICT("ORDERINPROCESS") Q
 ..S ORDERHD=$$^%W1DICT("PRICEOFFER")
 .D W("<tr><td dir="""_$$^%W1DIR_""" id=""orderhd"">"_ORDERHD_"</td></tr>")
 .D W("</table>")
 .D W("</div>")
 ;
 I $G(W3FAXHTM) D
 .N HZ S HZ=$$NOM
 .I $G(@$$^W3ORD(HZ)@(HZ,"HZRSD")) S HZ=^("HZRSD")
 .D W("<br><span style=""font-size:"_$$^W3FSZ(24)_""">"_$$^%W1DICT("ORDER")_" "_HZ_"</span>")
 ;
 W !
 ;
 D
 .N W3ORDHD
 .S W3ORDHD("SPANSTYLE")="color:"_$$FGFLD^W3CSS($$COLOR^W3CSS)_";font-weight:"_$$WGFLD^W3CSS($$COLOR^W3CSS)
 .D VW^W3ORDHD
 ;
 D W("<br>")
 ;
 S HZMH=$$^W3HZMH(+$$HZ)
 ;
 I PC<2!$$OUTCA^W3PRM D
 .I '$G(W3FAXHTM) D W("<div align=""center"">")
 .D W("<table name=""TblVw"" dir="""_$$^%W1DIR_""" width=""100%"" border=""0"" style=""font-weight:"_$S($$WGFLD^W3CSS($$COLOR^W3CSS):"bold",1:"normal")_""">")
 .D W(" <tr>")
 .
 .I '$G(W3FAXHTM) D
   ..D W("  <td>"_$$SP_$$^%W1DICT($S($$NOREST^W3PRM:"COMMENTS2ORDNOREST",1:"COMMENT2ORDER"))_": <input type=""text"" value="""_$$H2U^%L1FRM($$CMHD^W3HZMST(+$$HZ))_"""")
   ..D W(" id=""CMHD"" name=""CMHD"" class=""vwcmnt"" size=""56"" onBlur=""SetHr()"">")
   ..D W("  </td>")
 .
 .I $G(W3FAXHTM) D
   ..I $L($$CMHD^W3HZMST(+$$HZ))=0 Q
   ..D W("  <td style=""font-size:"_$$^W3FSZ_""">"_$$^%W1DICT("COMMENT")_": "_$$H2U^%L1FRM($$CMHD^W3HZMST(+$$HZ)))
   ..D W(" </td></tr><tr>")
 .
 .I $G(HZMH),'$G(W3FAXHTM) D  Q
 ..D W("   <td>")
 ..D W("    "_$$^%W1DICT("COMPRESSVIEW")_"&nbsp;<input type=""checkbox"" name=""comprview"" onClick=""ComprView("_JB0_",this)"" "_$S(PC=1.5:"checked=""checked""",1:"")_" />")
 ..D W("   </td>")
 ..D W(" </tr>")
 ..D W("</table>")
 .
 .I $G(W3FAXHTM)!($G(%ARG("RCV"))=9) D
 ..N STS S STS="<td style=""font-size:"_$$^W3FSZ(20)_""">"
 ..S STS=STS_$$^%W1DICT("KINDOFPAYMENT")_" : "_$$SHOWTS($$HZ)
 ..I $$CODTS^W3HZMST(JB)=3 D W(STS_"</td></tr>") S STS="<tr><td>"_$$CREDDETAILS($$HZ)
 ..I $$CODTS^W3HZMST(JB)=5 S STS=STS_$$CIBDETAILS($$HZ)
 ..I $$CODTS^W3HZMST(JB)=7 S STS=STS_$$TNBDETAILS($$HZ)
 ..S STS=STS_"</td>"
 ..D W(STS)
 .
 .I $G(HZMH) D  Q
 ..D W("</tr>")
 ..D W("</table>")
 .
 .I $G(W3FAXHTM) D
 ..D W("</tr>")
 ..D W("</table>")
 .
 .I '$G(W3FAXHTM) D PAYM
 .D W("<br>")
 ;
 I PC=2!(PC=3) D
 .D W("<table name=""TblVw"" dir="""_$$^%W1DIR_""" width=""100%"" border=0>")
 .D W(" <tr>")
 .I $L($$CMHD^W3HZMST(JB))=0 D W("<td>&nbsp;</td>")
 .I $L($$CMHD^W3HZMST(JB)) D W("<td style=""font-size:"_$$^W3FSZ_""">"_$$^%W1DICT("COMMENT")_": <span>"_$$H2U^%L1FRM($$CMHD^W3HZMST(JB))_"</span></td>")
 .N STS S STS="<td style=""font-size:"_$$^W3FSZ(16)_""">"
 .I $$OUTCA^W3PRM Q
 .I '$G(HZMH) S STS=STS_$$^%W1DICT("KINDOFPAYMENT")_" : <span>"_$$SHOWTS(JB)_"</span>"
 .I $G(HZMH) S STS=STS_" <span>"_$$SHOWTS(JB)_"</span>"
 .I $$CODTS^W3HZMST(JB)=3,MSD=10060 S STS=STS_$$CREDDETAILS($$HZ)
 .I $$CODTS^W3HZMST(JB)=5 S STS=STS_$$CIBDETAILS($$HZ)
 .I $$CODTS^W3HZMST(JB)=7 S STS=STS_$$TNBDETAILS($$HZ)
 .
 .S STS=STS_"</td></tr></table>"
 .D W(STS)
 ;
 ;
 I $$HKBEEF^W3PRM D
 .D W("<table width="""_$S(PC:"100%",1:"70%")_""" border=""0"" dir="""_$$^%W1DIR_""" >")
 .D W(" <tr><td style=""text-align:center;color:white;font-size:"_$$^W3FSZ(14)_";font-weight:bold"">"_$$^%W1DICT("NOTCHARGEDNOW")_"</td></tr>")
 .D W("</table>")
 ;
 ;----------------------- BASIC TABLE -------------------------
 D W("<br />")
 ;
 N PRTR S PRTR=0
 ;;S PC=1 ; --- 09/11/25; --> COMMENT
 D BDORD(JB)
 ;
 I '$D(W3FAXHTM("SNDMAIL")) W !
 I PRTR D TDHR
 ;
 D W("<tr>")
 I $$CODE^W3PRM D W(" <td>&nbsp;</td>")
 N AHUZ S AHUZ=$$AHUZ^W3HZTFR
 I $G(W3ORDLS)!$$DLVWEB S AHUZ=$$AHUZ^W3HZMST(JB)
 ;
 D W(" <td><span style='font-size:"_$$^W3FSZ_";color:"_$$FGDLVPAY^W3CSS_"'>&nbsp;"_$$^%W1DICT("DLVPAY")_"</span></td>")
 ;
 D W(" <td>&nbsp;</td><td>&nbsp;</td>")
 I $$DLVWEB D W("<td>&nbsp;</td>")
 D W("<td align=""center""><span style=""color:"_$$FGDLVPAY^W3CSS_""">"_$J($$DMSHMSD^W3HZMST(JB),2,2)_"</span></td>")
  D LASTTD
 D W("</tr>")
 ;
 D W("<tr>")
 I $$CODE^W3PRM D W(" <td>&nbsp;</td>")
 ;
 N DISCAH S DISCAH=$J($$TOTORD("D")*AHUZ*.01,2,2)
 N HNH S HNH=$$HNH^W3HZMST(JB)
 ;
 ;;I AHUZ,'$G(W3ORDLS)!'$$HNH^W3HZMST(JB) D
 I AHUZ,$J(HNH,1,1)=$J(DISCAH,1,1) D
 .D W(" <td><span style='font-size:"_$$^W3FSZ_";color:red'>&nbsp;"_$$^%W1DICT("DISCOUNT",+AHUZ)_"</span></td>")
 .D W(" <td>&nbsp;</td><td>&nbsp;</td>")
 .I $$DLVWEB D W(" <td>&nbsp;</td>")
 .D W("<td style=""color:red;text-align:center"" dir=""LTR"">"_$J(-DISCAH,4,2)_"</td>")
 ;
 ;;I 'AHUZ!$G(W3ORDLS),$$HNH^W3HZMST(JB) D
 I HNH,$J(HNH,1,1)'=$J(DISCAH,1,1) D
 .D W(" <td><span style='font-size:"_$$^W3FSZ_";color:red'>&nbsp;"_$$^%W1DICT("DISC")_"</span></td>")
 .D W(" <td>&nbsp;</td><td>&nbsp;</td>")
 .I $$DLVWEB D W(" <td>&nbsp;</td>")
 .D W("<td style=""color:red;text-align:center"" dir=""LTR"">"_$J($$HNH^W3HZMST(JB),2,2)_"</td>")
 ;
 I 'AHUZ,'$$HNH^W3HZMST(JB) D
 .D W(" <td>&nbsp;</td><td>&nbsp;</td>")
 .D W(" <td>&nbsp;</td><td>&nbsp;</td>")
 .I $$DLVWEB D W(" <td>&nbsp;</td>")
 ;
 D LASTTD
 D W("</tr>")
 ;
 I PRTR D TDHR
 ;
 D W("<tr>")
 I $$CODE^W3PRM D W("<td>&nbsp;</td>")
 ;
 I PC<2,'$G(W3FAXHTM) D BUTTONSPC1("hdvw") ; -- FROM ORDER
 ;
 I PC=2 D BUTTONSPC2("hdvw") ; --- CUSTOMER LIST ORDER FOR COPY - From w3ordls.jsp
 ;
 I PC=3 D BUTTONSPC3("hdvw") ; -- RECEIVE LIST ORDER OR STATISTIC CUSTOMER LIST ORDER
 ;
 I $G(W3FAXHTM) D
 .D W("<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>")
 ;
 I $$DLVWEB D W("<td>&nbsp;</td>")
 ;
 D W("<td style=""font-size:"_$$^W3FSZ_";text-align:center;color:"_$$FGTOT^W3CSS_";font-weight:bold"">"_$$TOT_"</td>")
 ;
 D LASTTD
 D W("</tr>")
 D W("</table>")
 ;;D W("</div>")
 D W("<br>")
 ;
 I $$W4PRM("PIZUIM"),$D(@$$^W3ORD@($$NOM)) D
 .N NOM S NOM=$$NOM
 .N PZM S PZM=$$PIZUIM(NOM)
 .D W("<button class=""hdvw1"" dir="""_$$^%W1DIR_""" ")
 .I PZM D W(" style=""color:red;font-weight:bold"" ")
 .D W(" onClick=""Pizuim('"_NOM_"')"">")
 .D 
 . .I 'PZM D W($$^%W1DICT("SIGNCOMPENSATION")) Q
 . .D W($$^%W1DICT("PIZUIM!")) Q
 .D W("</button>")
 ;
 N COLST S COLST=$O(@$$^W3TMPORD@(JB,9999),-1)
 F I=1:1:5-(COLST>1) D W("<br>")
 ;
 I PC=1.5,'$$DLVWEB D
 .W "<script>",!
 .I '$$^W3HZMH(+$$HZ) W "Msg(""PAYANDSUBMIT"","""",""font-size:"_$$^W3FSZ(18)_";background-color:yellow;color:black;text-align:"_$S($$^%W1DIR="RTL":"right",1:"left")_""")",!
 .I $$^W3HZMH(+$$HZ) W "Msg(""PRICEOFFERSUBMIT"","""",""font-size:"_$$^W3FSZ(18)_";background-color:yellow;color:black;text-align:"_$S($$^%W1DIR="RTL":"right",1:"left")_""")",!
 .W "</script>",!
 ;
 I $$^%L1ZOS(10,$$WEBL^W3MAIN_"w3reklama"_MSD_".jpg")>-1 D
 .W "<div align=""center"">",!
 . W "<img src="""_$$WEB^W3MAIN_"w3reklama"_MSD_".jpg"" >",!
 .W "</div>",!
 ;
 I $G(JB0),$G(JB),+$G(JB0)'=+$G(JB) D
 .K ^[$$^W3MAIN]TMPORD(JB0)
 .M ^[$$^W3MAIN]TMPORD(JB0)=^[$$^W3MAIN]TMPORD(JB)
 .K ^[$$^W3MAIN]TMPORD(JB)
 Q
 ;
 ;
INIT ;
 I $G(%ARG("RCV"))=9 S W3FAXHTM=1,PC=1 ; ***
 S PR800=$$GET^%W1PRM("PR800")
 D KILL^%W3DEB("W3ORDVW")
 ;
 D ^%W1ARG
 ;
 I '$G(W3ORDLS) S MSD=$$GET^%W1PRM("MSD")
 ;
 D PUT^%W3DEB("W3ORDVW","PC=PC & W3ORDLS=W3ORDLS & ARG=[%ARG")
 ;
 S CODE=$$GET^%W1PRM("CODE")
 I CODE["!" S CODE=$P(CODE,"!")
 I 'CODE S CODE=""
 ;
 I $G(W3ORDLS) N JB S JB=+W3ORDLS D  D PUT^%W1PRM("ORD",+W3ORDLS)
 .S MSD=$G(@$$^W3ORD(+W3ORDLS)@(+W3ORDLS,"MSD"))
 ;
 D PUT^%W3DEB("W3ORDVW","MSD=MSD")
 I 'MSD Q
 D GL
 S (MEDAT,ADDAT,ORD)=""
 ;
 I $G(W3ORDLS) D
 .S MEDAT=$P(W3ORDLS,"~",2)
 .S ADDAT=$P(W3ORDLS,"~",3)
 .S CODE=$P(W3ORDLS,"~",4)
 .S ORD=$P(W3ORDLS,"~",5)
 .S W3ORDLS=+W3ORDLS
 .K @$$^W3TMPORD@(JB)
 .M @$$^W3TMPORD@(JB)=@$$^W3ORD(W3ORDLS)@(W3ORDLS)
 .S @$$^W3TMPORD@(JB,"BACK")=2
 ;
 D PUT^%W3DEB("W3ORDVW","CODE=CODE")
 Q
 ;
 ;
DLVWEB(STAM) ;
 Q $$DLVWEB^W4DLVCSR
 ;
 ;
PAYM ;
 W "<a name=""PAY""></a>",!
 D W("  <td width="""_$S($$PICUL^W3PRM!$$DLVWEB:49,1:40)_"%"" id=""paymcomment"" name=""paymcomment"" colspan=5 style=""font-size:"_$$^W3FSZ(12)_";text-align:center;color:"_$$FGSUGT^W3CSS_""">"_$$^%W1DICT("CHOICEPAYMENT"))
 D W(" <br><span style=""color:"_$$FGENCR^W3CSS_";font-size:"_$$^W3FSZ(11)_";"_$$FONTFM^W3CSS_""">"_$$^%W1DICT("ALLPAYDATAENCRYPTED")_"</span>")
 D W("  </td>")
 ;
 I +$$OUTCA^W3PRM=0 D
 .D W("  <td id=""piculid"" width=""8%"" align=""center"" style=""font-size:"_$$^W3FSZ(11)_""">")
 .D W(" <input type=""button"" value="""_$$^%W1DICT("PICUL")_""" class=""btn"" style=""font-size:"_$$^W3FSZ(14)_""" id=""picul"" onClick=""Pay('"_JB_"','"_$$GETP^%W1PRM("CODE")_"')""/>")
 .D W("  </td>")
 D W("</tr>")
 ;
 D W("<tr>")
 D W("   <td>")
 ;;D W("    "_$$SP_$$^%W1DICT("COMPRESSVIEW")_"&nbsp;<input type=""checkbox"" name=""comprview"" onClick=""ComprView("_JB0_",this)"" "_$S(PC=1.5:"checked=""checked""",1:"")_" />")
 D W("    "_$$SP_$$^%W1DICT("COMPRESSVIEW")_"&nbsp;<input type=""checkbox"" name=""comprview"" onClick=""ComprView("_JB0_",this)"" "_$S($G(COMPRVIEW):"checked=""checked""",1:"")_" />")
 D W("   </td>")
 ;
 I $$PICUL(JB),+$$OUTCA^W3PRM=0 G EPAYM
 ;
 I $$NOCRCARD=1 D W("   <td width=""10%"">&nbsp;</td>")
 D W("   <td width=""10%"" name=""tdcash"" id=""cashid"">")
 I $$NOCASH D W(" <p style=""visibility:hidden"">")
 D W("     "_$$^%W1DICT("CASH")_"<input type=""radio"" class=""radiovw"" id=""cash"" name=""payment"""_$S($$CODTS^W3HZMST(JB)=1:" checked=""checked""",1:"")_" onClick=""SubmPay()""/>")
 I $$NOCASH D W(" </p>")
 D W("   </td>")
 ;
 D W("   <td width="""_$S($$NOCHECK:"1%",1:"10%")_""" id=""checkid"">&nbsp;")
 I $$NOCHECK D W(" <p style=""visibility:hidden"">")
 D W("     "_$$^%W1DICT("CHECK")_"<input type=""radio"" class=""radiovw"" id=""check"" name=""payment"""_$S($$CODTS^W3HZMST(JB)=2:" checked=""checked""",1:"")_" onClick=""SubmPay()""")
 D W("  />")
 I $$NOCHECK D W(" </p>")
 D W("   </td>")
 ;
 I +$$OUTCA^W3PRM=0 D 
 .D W("   <td id=""crcardid"" width="""_$S($$NOCRCARD=1:"1%",1:"15%")_""">")
 .I $$NOCRCARD'=1 D W(" "_$$^%W1DICT("CRCARD")_"<input type=""radio"" class=""radiovw"" id=""crcard"" name=""payment"" "_$S($$CODTS^W3HZMST(JB)=3&'$$GET^%W1PRM("REST"):" checked=""checked""",1:"")_" onClick=""SubmPay()"" />")
 .D W("   </td>")
 ;
 I $$OUTCA^W3PRM D
 .D W("  <td id=""payments"" align=""center"" style=""font-size:"_$$^W3FSZ(11)_""">")
 . ;;D W($$^%W1DICT("PAYMENTS")_" <input type=""radio"" class=""radiovw"" id=""picul"" name=""payment"" onClick=""Pay('"_JB_"','"_$$GETP^%W1PRM("CODE")_"')""/>")
 . N PAYM S PAYM="PAYMENTS"
 . I $D(@$$^W3ORD@(JB)) S PAYM="SHOWPAYMENTS"
 . D W("<button style=""font-size:"_$$^W3FSZ_""" onClick=""Pay('"_JB_"','"_$$GETP^%W1PRM("CODE")_"')"">"_$$^%W1DICT(PAYM)_" </button>")
 .D W("  </td>")
 ; 
 I $$CIBUS D
 .D W("   <td align=""center"" id=""cibusid"" >")
 .D W("<img src=""w3sfsodexo.jpg"" width=""60px"" /><input type=""radio"" class=""radiovw"" id=""cibus"" name=""payment"""_$S($$CODTS^W3HZMST(JB)=5:" checked=""checked""",1:"")_" onClick=""SubmPay()"" />")
 .D W("   </td>")
 ;
 I $$TENBIS D
 .D W("   <td align=""center"" id=""tenbisid"" >")
 .D W($$^%W1DICT("TENBIS")_" <input type=""radio"" class=""radiovw"" id=""tenbis"" name=""payment"""_$S($$CODTS^W3HZMST(JB)=7:" checked=""checked""",1:"")_" onClick=""SubmPay()"" />")
 .D W("   </td>")
 ;
 I '$$NOASR^W3PRM D
 .D W("   <td width=""12%"" style=""text-align:center"" id=""creditid"">")
 .I $$ISCR^W3L(CODE)!$$ISCR^W3L(CODE,$$GLA^W3L),'$$MKRZAR D
 ..D W("     "_$$^%W1DICT("CREDIT")_"<input type=""radio"" class=""radiovw"" id=""credit"" name=""payment"""_$S($$CODTS^W3HZMST(JB)=4:" checked=""checked""",1:"")_" onClick=""SubmPay()"" />")
 .I '$$ISCR^W3L(CODE),'$$ISCR^W3L(CODE,$$GLA^W3L),'$$MKRZAR D W("&nbsp;")
 .D W("</td>")
 ;
EPAYM ;
 D W("</tr>")
 D W("</table>")
 D W("</div>")
 ;
 I $$CIBUS D
 .D W("<div id=""divcib"" style=""position:absolute;left:5px;visibility:hidden"">")
 .D W("<table dir=""RTL"" align=""left""><tr>")
 .D W("<td>"_$$^%W1DICT("COMPANYNUMBER")_" : <input type=""text"" id=""cibcompany"" size=""5"" maxlength=""5"" />&nbsp;</td><td>&nbsp;"_$$^%W1DICT("CARDNUMBER")_" : <input type=""text"" id=""cibcard"" /> </td>")
 .D W("</tr></table>")
 .D W("</div>")
 
 I $$TENBIS D
 .D W("<div id=""divtnb"" style=""position:absolute;left:5px;visibility:hidden"">")
 .D W("<table dir=""RTL"" align=""left""><tr>")
 .;;D W("<td>"_$$^%W1DICT("COMPANYNUMBER")_" : <input type=""text"" id=""tnbcompany"" size=""5"" maxlength=""5"" />&nbsp;</td><td>&nbsp;"_$$^%W1DICT("CARDNUMBER")_" : <input type=""text"" id=""tnbcard"" /> </td>")
 .D W("<td>&nbsp;"_$$^%W1DICT("CARDNUMBER")_" : <input type=""text"" id=""tnbcard"" /> </td>")
 .D W("</tr></table>")
 .D W("</div>")
 ;
 D W("<div id=""divca"" style=""left:"_$S($$^%W1DIR="RTL":"5px",1:"40%")_";visibility:hidden"">")
 D W("<table dir="""_$$^%W1DIR_""" ><tr>")
 D W(" <td>"_$$^%W1DICT("CREDITCARDNUMBER")_" : <input type=""text"" id=""caid"" size=""19"" maxlength=""19"" />&nbsp;</td>")
 D W(" <td>&nbsp;"_$$^%W1DICT("UNTILMMYY")_" : ")
 D SELMMYY D W("</td>")
 D W(" <td>&nbsp;CVV : <input type=""text"" id=""cacvv"" size=""2"" maxlength=""4"" />&nbsp;</td>")
 D W(" <td>&nbsp;"_$$^%W1DICT("IDNUMBER")_" : <input type=""text"" id=""catz"" size=""9"" maxlength=""9"" />&nbsp;</td>")
 D W("</tr></table>")
 D W("</div>")
 Q
 ;
 ;
BUTTONSPC1(CLASS) ;
 D W("<td>&nbsp;</td>")
 D W("<td width=""10%"">")
 D W(" <input type=""button"" name=""update"" id=""updid"" class="""_CLASS_""" value="""_$$^%W1DICT("BACK")_""" style=""width:100%;font-size:"_$$^W3FSZ_""" onClick=""Back2Ord("_JB0_",'TblOrdVw')"" />")
 D W("</td>")
 D W("<td width=""10%"">")
 I '$$PICUL(JB)!$D(@$$^W3ORD(+$$HZ)@(+$$HZ)) D
 .D W(" <input type=""button"" name=""subm"" id=""submid"" class="""_CLASS_"""")
 . D W(" value="""_$$^%W1DICT("SUBMIT")_""" style=""width:100%;font-size:"_$$^W3FSZ_"""")
 . D W($$CLICKPC1_" />")
 D W("</td>")
 Q
 ;
CLICKPC1(STAM) ;
 N GL D GL
 Q " onClick=""SaveOrd("_JB0_",'TblOrdVw','"_$S($D(@GL@(JB,"NOCODE")):"",1:$G(CODE))_"')"""
 ;
BUTTONSPC2(CLASS) ;
 D W("<td>&nbsp;</td><td><input type=""button"" name=""copy"" id=""cpid"" class="""_CLASS_""" value="""_$$^%W1DICT("COPY2ORD")_""" style=""width:100%;font-size:"_$$^W3FSZ_""" onClick=""Copy2Ord("_JB0_",'TblOrdVw')"" /></td>")
 D W("<td>")
 I $G(ADDAT) D
 .D W("<input type=""button"" name=""back"" id=""backid"" class="""_CLASS_""" value="""_$$^%W1DICT("BACK")_""" style=""width:100%;font-size:"_$$^W3FSZ_""" "_$$CLICKPC2_" />")
 D W("</td>")
 Q
 ;
CLICKPC2(STAM) ;
 Q " onClick=""Back2OrdList('"_$G(JB0)_"','"_$G(CODE)_"','"_PC_"')"""
 ;
 ;
BUTTONSPC3(CLASS) ;
 I '$$^W3HZMH($$HZ) D
 .I $$DLVWEB,$G(%ARG("DLVFND"))=2 D  Q
 ..D W("<td><input type=""button"" name=""copy"" id=""copyid"" ")
 ..D W("class="""_CLASS_""" value="""_$$^%W1DICT("COPY2NEWORDER")_""" ")
 ..D W("style=""width:100%;font-size:"_$$^W3FSZ_""" onClick=""Copy('"_JB_"')"" ")
 ..D W("/></td>")
 .D W("<td>&nbsp;</td>")
 ;
 I $$^W3HZMH($$HZ) D
 .N ST S ST="<td "_$$INV^%W1ALIGN_" >"
 .
 .I $$DLVWEB D
 ..S ST=ST_"<input name=""print"" id=""sendid"" class="""_CLASS_""""
 ..S ST=ST_" value="""_$$^%W1DICT("MOVE")_""""
 ..S ST=ST_" style=""cursor:pointer;width:40%;font-size:"_$$^W3FSZ_""""
 ..S ST=ST_" onClick=""SendPrcOfr('"_$$HZ_"')"" />"
 .
 .S ST=ST_"</td>"
 .D W(ST)
 ;
 ;
 D W("<td "_$$ALIGN_">")
  D W(" <input type=""button"" name=""print"" id=""printid"" class="""_CLASS_""" value="""_$$^%W1DICT("PRINT")_""" style=""width:100%;font-size:"_$$^W3FSZ_""" onClick=""Print()"" onBeforePrint=""BeforePrint()"" />")
 D W("</td>")
 ;
 ;;I '$G(ADDAT) D W("<td>&nbsp;</td>") Q  ; -- 11.10.26
 ;
 D W("<td "_$$ALIGN_" >")
 D W(" <input type=""button"" name=""back"" id=""backid"" class="""_CLASS_"""")
 D W("  value="""_$$^%W1DICT("BACK")_"""")
 D W("  style=""width:100%;font-size:"_$$^W3FSZ_";""")
 D W($$CLICKPC3_" />")
 D W("</td>")
 Q
 ;
 ;
CLICKPC3(STAM) ;
 Q " onClick=""Back2OrdList('"_$G(JB0)_"','"_$G(CODE)_"','"_(PC_"~"_$G(MEDAT)_"~"_$G(ADDAT))_"~"_$G(ORD)_"')"" "
 ;
ALIGN(STAM) ;
 I $$^%W1DIR="RTL" Q " align=""left"""
 Q " align=""right"""
 ;
CDA(A) ;
 I $E($$CD(A))="A" Q 1
 I $$CD(A)[$$H2U^%L1FRM("A") Q 1
 Q 0
 ;
SUG(A) ;
 I $G(A)="" Q "&nbsp;"
 I $G(W3ORDLS) N JB S JB=+W3ORDLS
 Q $$H2U^%L1FRM($$SUG1^W4P($$CD(A)))
 ;
CDC(A) ;
 I $$CD(A)["-C" Q 1
 Q 0
 ;
CDH(A) ;
 I $E($$CD(A))="H" Q 1
 Q 0
 ;
CD(A) ;
 N NM
 S NM=$P(A,"~",2)
 I NM="" Q "&nbsp;"
 Q NM
 ;
NAM(A) ;
 N NM
 S NM=$$H2U^%L1FRM($$CNWEB^%L1FRM($P(A,"~",3)))
 I NM="" Q "&nbsp;"
 Q NM
 ;
MH(A) ;
 N MH
 S MH=$P(A,"~",4)
 I MH="" Q "&nbsp;"
 Q MH
 ;
QN(A) ;
 N QN
 S QN=$P(A,"~",5)
 I $E(QN,1,2)="1*" Q $P(QN,"*",2)
 I QN="" Q "&nbsp;"
 Q QN
 ;
QNR(A) ;
 Q $$QNMH^W3HZMST(A)
 ;
QNPIZZA(A) ;
 Q $$QNMH^W3HZMST(A)
 ;
 N QN S QN=$$QN(A) I QN'["+" Q "&nbsp;"
 N ST S ST=""
 N J F J=1:1:4 D
 .S ST=ST_$S($E(QN,J)="+":$E(QN,J),1:"<span style=""font-size:"_$$^W3FSZ(12)_""">&nbsp;-</span>")_"&nbsp;"
 Q ST
 ;
SUM(A) Q $J($$QNR(A)*$$MH(A),2,2)
 ;
TOT(STAM) ;
 N AHUZ
 ;;N AHUZ S AHUZ=$$AHUZ^W3HZTFR
 ;;I $G(W3ORDLS) S AHUZ=$$AHUZ^W3HZMST(JB)
 S AHUZ=$$AHUZ^W3HZMST(JB)
 N TOT S TOT=$$TOTORD
 N TOTD S TOTD=$$TOTORD("D")
 S DMS=$$DMSHMSD^W3HZMST(JB)
 N HN S HN=$$HNH^W3HZMST(JB)
 ;;I AHUZ,'$G(W3ORDLS) S HN=TOTD*AHUZ*.01
 S TOT=TOT+DMS-HN
 Q $J(TOT,2,2)
 ;
TOTORD(PRM) ;
 Q $$TOTORD^W3HZMST(JB,$G(PRM))
 ;
FIRSTNAME(STAM) ;
 N NM,FN S NM=$$SPA^%L1FRM($$NAME^W3HZMST(JB))
 I $$^%W1DIR="RTL" S FN=$$CLWEB^%L1FRM($P(NM," ",2))
 I $$^%W1DIR="LTR" S FN=$$CLWEB^%L1FRM($P(NM," "))
 I FN="" S FN="NONAME"
 Q FN
 ;
LASTNAME(STAM) ;
 N NM,FN S NM=$$SPA^%L1FRM($$NAME^W3HZMST(JB))
 I $$^%W1DIR="RTL" S FN=$$CLWEB^%L1FRM($P(NM," ",1))
 I $$^%W1DIR="LTR" S FN=$$CLWEB^%L1FRM($P(NM," ",2))
 I FN="" S FN="NONAME"
 Q FN
 ;
NMTD(SH) ;
 Q "QN"_SH
NMTDI(SH) ;
 Q "QNID"_SH
 ;
SHOWTS(HZ,GL) ;
 I '$D(GL) D GL
 N JB S JB=HZ
 N MKBN S MKBN=$G(@$$^W3ORD(HZ)@(HZ,"MKBN"))
 ;;I $$^W3HZMH(HZ) Q $$^%W1DICT("HZMH")_" "_$G(@$$^W3ORD(HZ)@(HZ,"HZRSD"))_" "_$$^%W1DICT("FROM")_" "_$$H2U^%L1FRM($P(MKBN,";"))
 ;
 N CODTS S CODTS=$$CODTS^W3HZMST(HZ,GL)
 ;
 Q $$^W3SHOWTS(CODTS)
 ;
DLVTERM(STAM) ; -- SAVE PHONE ORDER
 N DLV
 S DLV=$$^%W1SsID("DLVWEB")
 D SETMKR^W3MENUBT
 S MKBL=$$GETP^%W1PRM("MLZR")
 ;
 N MYDVN S MYDVN=$$^W4MYDVN
 I 'MKBL,$G(^[$$^W3MAIN]TMPMKBL(MYDVN)) S MKBL=^(MYDVN)
 ;
 I MKBL D
 .D PUT^W3HZMST(JB,"MKBL",MKBL)
 ;
 N GL D GL
 I '$D(@GL@(JB,"HZRSD")) S @GL@(JB,"HZRSD")=""
 D TERM
 Q DLV
 ;
 ;
TERM ;
 N (JB,JB0,%ARG,%REM,DLV,MEMSHAK,OK)
 N ORD S ORD=JB
 I $G(DLV) S ORD=$P(DLV,";")
 D PUT^%W1PRM("ORD",ORD)
 ;
 D PUT(JB,ORD) I OK'=1 Q
 ;
 D CODE
 ;
 I $L($TR(CODE,"-! ","")),'$$D^W3L($TR(CODE,"!- ","")) D
 .N CODA S CODA=$TR(CODE,"!- ","") Q:'CODA
 .N GLKHA S GLKHA=$$GLA^W3L
 .S @$$GLA^W3L@(CODA)=$$NAME^W3HZMST(JB,GL)
 .D PUT^W3L(CODA,$$STREET^W3HZMST(JB,GL),"KTV",GLKHA)
 .D PUT^W3L(CODA,$$FLOOR^W3HZMST(JB,GL),"KOMA",GLKHA)
 .D PUT^W3L(CODA,$$FLAT^W3HZMST(JB,GL),"DIRA",GLKHA)
 .D PUT^W3L(CODA,$$HOME^W3HZMST(JB,GL),"BAIT",GLKHA)
 .D PUT^W3L(CODA,$$ENTRANCE^W3HZMST(JB,GL),"CNISA",GLKHA)
 .D PUT^W3L(CODA,$$CITY^W3HZMST(JB,GL),"IR",GLKHA)
 .D PUT^W3L(CODA,$$PELE^W3HZMST(JB,GL),"PELE",GLKHA)
 .D PUT^W3L(CODA,$$NMB^W3HZMST(JB,GL),"TELB",GLKHA)
 .D PUT^W3L(CODA,$$COMMENT^W3HZMST(JB,GL),"CMNT",GLKHA)
 ;
 S OK=1
ENDT Q
 ;
 ;
CODE ;
 D GL
 S CODE=$$CODE^W3HZMST(JB,GL)
 I CODE="" S CODE=$$GET^%W1PRM("CODE")
 S CODE=$TR(CODE,"-","")
 ;
 I CODE="" D
 .S NMB=$$NMB^W3HZMST(JB,GL) Q:NMB=""
 .I $$LKH^W3L(NMB)'="" Q
 .S CODE=$TR(NMB,"-","")
 Q
 ;
 ;
PUT(JB,ORD) ;
 N (JB,JB0,%ARG,%REM,ORD,DLV,MEMSHAK,OK)
 D GL S OK=0
 I '$D(@GL@(JB)) S OK="NORD" Q
 I $D(@GL@(JB))'=11 S OK="NOFULLORD" Q
 ;
 S A=$G(@GL@(JB))
 S MSD=$G(@GL@(JB,"MSD"))
 S DBL=$$DOUBLE(JB,A,+$H,MSD)
 I DBL D  S OK="DOUBLE" Q
 .M ^|$$^W3MAIN|TMPDBL(JB)=@GL@(JB)
 .S ^|$$^W3MAIN|TMPDBL(JB,"DOUBLE")=DBL
 .K @GL@(JB)
 ;
 K @$$^W3ORD(ORD)@(ORD)
 M @$$^W3ORD(ORD)@(ORD)=@GL@(JB) ; --- ^TMPORD --> ^W3ORD
 S @$$^W3ORD(ORD)@(ORD,"NEW")=$H
 ;
 ;;S ^AA("MSD0",ORD)=MSD
 ;
 S MSDFROM=""
 S HZMKR=""
 I $G(%ARG("HZMKR")) S HZMKR=%ARG("HZMKR")
 ;
 I $$^W4MM D
 .S MSDFROM=$$GETP^%W1PRM("MSD")
 .S @$$^W3ORD(ORD)@(ORD,"MSDFROM")=MSDFROM
 ;
 I 'MSD S MSD=$$GETP^%W1PRM("MSD")
 ;;S ^AA("MSD1",ORD)=MSD
 ;
 ;;S ^AA("MRKTO",ORD)=$$GETP^%W1PRM("MRKTO")
 ;
 I $$DLVWEB,'$D(@$$^W3ORD@(ORD,"MSDTO")) D
 .I $$GETP^%W1PRM("MRKTO") S MSD=$$GETP^%W1PRM("MRKTO")
 .I MSD'["!" D
 ..N MSDPRT S MSDPRT=$$MSDPRT(ORD,$$^W3ORD)
 ..I MSDPRT S MSD=MSDPRT
 .I MSD["!" S MSD=+MSD
 .D KILL^%W1PRM("MRKTO")
 ;
 ;;S ^AA("MSD3",ORD)=MSD
 ;
 D SETMSD(ORD,MSD)
 ;
 I $P($G(DLV),";",5) D
 .S @$$^W3ORD(ORD)@(ORD,"SNIF")=$P($G(DLV),";",5)
 ;
 N MKBL S MKBL=$$GETP^%W1PRM("MLZR")
 ;
 I $$DLVWEB,MKBL D
 .S @$$^W3ORD(ORD)@(ORD,"MKBL")=MKBL
 .S @$$^W3ORD(ORD)@(ORD,"MKBN")=$$^W4NAME(MKBL)
 ;
 I $$DLVWEB D
 .S @$$^W3ORD(ORD)@(ORD,"DLVWEB")=1
 .S $P(@$$^W3ORD(ORD)@(ORD),"~",51)=98
 ;
 D CODE
 ;
 D
 .N N S N="" F  S N=$O(@$$^W3ORD(JB)@(JB,N)) Q:N=""  D
 ..I N["COUP:",CODE D
 ...S MVC=$P(N,":",2) Q:MVC=""
 ...S @$$^W4GL("W3COUP")@(MVC,CODE)=$H
 ;
 I $G(DLV)="" S $P(@$$^W3ORD(ORD)@(ORD),"~",11)=$$TOT
 ;
 I $G(MSD),$$DEMO^W3PRM(MSD) S @$$^W3ORD(ORD)@(ORD,"DEMO")=$H
 ;
 N HZMHPAR S HZMHPAR=$$HZMH^W3PRM
 ;
 I $$^W3HZMH(JB),'$$^W3PRCOFR(JB),HZMHPAR D
 .N IND S IND=$O(@$$^W3ORD(ORD)@(ORD,99999),-1)+1
 .S @$$^W3ORD(ORD)@(ORD,IND)="0~"_HZMHPAR_"~"_$$SHEM^W3P(HZMHPAR)_"~~1"
 ;
 I $P($G(DLV),";",4) S @$$^W3ORD(ORD)@(ORD,"HZRSD")=$P(DLV,";",4)
 ;
 I ORD>0,'$$CLOSE^W3HZMST(ORD) D
 .N SOURCEORD S SOURCEORD=$G(@$$^W3ORD@(ORD,"MIMUSHPZM"))
 .I SOURCEORD D
 ..S @$$^W3ORD@(SOURCEORD,"PIZUIM","ORD")=ORD
 ..N IND S IND=$$INDPZM^W3PIZUIM(SOURCEORD) Q:IND=""
 ..S $P(@$$^W4GL("W3PIZUIM")@(IND,SOURCEORD),"\",3)=ORD
 ;
 D ^%S2GLSV($$^W3ORD_"("_ORD_")",$$^W3FGIB(0))
 ;
 M @$$^W3ORDGIB@(ORD)=@$$^W3ORD(ORD)@(ORD)
 ;
 D SETLINK
 ;
 ;;I '$$^W4MM,$$SNDLATE^W3PRM(MSD)?1N.E,$P($H,",",2)\3600'<$$SNDLATE^W3PRM(MSD) D  ; *** LEV 15/01/25 --> COMMENT
 .N MSG2HOST S MSG2HOST=""
 .N OK S OK=$$SNDMAIL^W3FAXHTM(ORD,MSD) S:OK=1 OK="OK"
 ;
 I $L($G(DLV)) D SNDDLV(MSD,ORD,DLV) G ENDT
 ;
 I $D(MEMSHAK),'$$AUTOSEND^W3PRM(ORD) D  G ENDT
 .D ^W3FAXHTM(ORD,MSD)
 .I $P($G(@$$^W3ORD(ORD)@(ORD)),"\")=4 S OK=1
 ;
 S OK=1
 Q
 ;
 ;
SETMSD(ORD,MSD)
 S @$$^W3ORD(ORD)@(ORD,"MSD")=MSD
 S @$$^W3ORD(ORD)@(ORD,"MSDN")=$$MSDN^W3R(MSD)
 Q
 ;
SETLINK ;
 N DT,DTR S DT=$$DTHZ^W3ORDLS(JB,GL)
 S DTR=$$^%L1DC($P($$DATCB^W3HZMST(JB,GL),"  "),3)
 ;
 N ASM,ASMU S ASM=$$HZMLAK^W3HZMST(JB,GL),ASMU=""
 I ASM["/" S ASMU=$P(ASM,"/",2)
 I ASMU D
 .S ^[$$^W3MAIN]W3LINKU(ASMU)=ORD
 ; 
 S ASM=$$SPA^%L1FRM(ASM)
 I $L(ASM) S ^[$$^W3MAIN]W3HZMLAK(+$G(MSD),ASM)=ORD_"\"_$H
 ;
 S ^[$$^W3MAIN]W3LINK(ORD)=MSD_"~"_CODE_"~"_$H_"~"_DT_"~"_$G(MSDFROM)_"~"_$G(HZMKR)
 S ^[$$^W3MAIN]W3LINKO(ORD)=MSD_"~"_CODE_"~"_$H_"~"_DT_"~"_$G(MSDFROM)_"~"_$G(HZMKR)
 S ^[$$^W3MAIN]W3LINKD(DT,ORD)=MSD
 ;
 I $G(MSDFROM) D
 .S ^[$$^W3MAIN]W3LINKD(DT,ORD)=MSD_"~"_MSDFROM_"~"_$G(HZMKR)
 ;
 I $G(HZMKR),$D(@$$^W4GL("W4LINK")@(HZMKR)) D
 .S $P(^(HZMKR),"~",6)=ORD
 .S @$$^W4GL("W4LINKO")@(HZMKR)=$G(@$$^W4GL("W4LINK")@(HZMKR))
 .I $D(@$$^W4GL("W4LINKD")@(DT,HZMKR)) D
 ..S $P(@$$^W4GL("W4LINKD")@(DT,HZMKR),"~",3)=ORD
 ;
 I DTR S ^[$$^W3MAIN]W3LINKDR(DTR,ORD)=MSD D
 .I $G(MSDFROM) D
 ..S ^[$$^W3MAIN]W3LINKDR(DTR,ORD)=MSD_"~"_MSDFROM_"~"_$G(HZMKR)
 ;
 I $L(CODE),$L(MSD) D
 .S ^[$$^W3MAIN]W3LINKI(CODE,MSD,ORD)=$H
 .S ^[$$^W3MAIN]W3LINKR(MSD,ORD)=$H
 ;
 D ^%S2GLSV("^["""_$$^W3MAIN_"""]W3LINK("_ORD_")",$$^W3FGIB(0))
 D ^%S2GLSV("^["""_$$^W3MAIN_"""]W3LINKD("_DT_","_ORD_")",$$^W3FGIB(0))
 D ^%S2GLSV("^["""_$$^W3MAIN_"""]W3LINKI("""_CODE_""","_MSD_","_ORD_")",$$^W3FGIB(0))
 D ^%S2GLSV("^["""_$$^W3MAIN_"""]W3LINKR("""_MSD_""","_ORD_")",$$^W3FGIB(0))
 Q
 ;
 ;
DELLINK(ORD) ;
 N GL S GL="^[$$^W3MAIN]W3ORD"
 N DT,DTR S DT=$$^%L1DC($$DAT^W3HZMST(ORD,GL),3)
 S DTR=$$^%L1DC($P($$DATCB^W3HZMST(ORD,GL),"  "),3)
 N CODE S CODE=$$NMB^W3HZMST(ORD,GL) 
 N MSD S MSD=$$MSD^W3HZMST(ORD,GL)
 ;
 K ^[$$^W3MAIN]W3LINK(ORD)
 K ^[$$^W3MAIN]W3LINKO(ORD)
 K ^[$$^W3MAIN]W3LINKD(DT,ORD)
 ;
 ;
 I DTR K ^[$$^W3MAIN]W3LINKDR(DTR,ORD)
 ;
 I $L(CODE),$L(MSD) D
 .K ^[$$^W3MAIN]W3LINKI(CODE,MSD,ORD)
 .K ^[$$^W3MAIN]W3LINKR(MSD,ORD)
 ;
 D ^%S2GLSV("^["""_$$^W3MAIN_"""]W3LINK("_ORD_")",$$^W3FGIB(0),"K")
 D ^%S2GLSV("^["""_$$^W3MAIN_"""]W3LINKD("_DT_","_ORD_")",$$^W3FGIB(0),"K")
 D ^%S2GLSV("^["""_$$^W3MAIN_"""]W3LINKI("""_CODE_""","_MSD_","_ORD_")",$$^W3FGIB(0),"K")
 D ^%S2GLSV("^["""_$$^W3MAIN_"""]W3LINKR("""_MSD_""","_ORD_")",$$^W3FGIB(0),"K")
 Q
 ;
 ;
ZPRN ;
 N TXT
 S TXT=$$^%W1DICT("PRINT")_" ?"
 I $$^%W1LNG="E" W TXT Q
 I $$^%W1LNG="H" D  Q
 .S TXT=$$INV^%L1FRM(TXT)
 .W $$^%W1TXTJS(TXT)
 Q
 ;
SAVECMNT(CMNT) ;
 N JB S JB=$P(CMNT,"~"),CMNT=$P(CMNT,"~",2,300)
 D PUT^%W3DEB("W3ORDVW-SAVECMNT","CMNT=CMNT")
 N I F I=1:1:$L(CMNT,"~") D
 .N J,K S K=0 F J=1:1 Q:'$D(^[$$^W3MAIN]TMPORD(JB,J))  I $D(^[$$^W3MAIN]TMPORD(JB,J,"CM")) S K=K+1 D
 ..I K=I D
 ...I $$^%W1DIR="RTL" S $P(^[$$^W3MAIN]TMPORD(JB,J),"~",7)=$$INVH^%L1FRM($P(CMNT,"~",I)) Q
 ...S $P(^[$$^W3MAIN]TMPORD(JB,J),"~",7)=$P(CMNT,"~",I)
 Q
 ;
TDHR ;
 D W("<tr>")
 N J F J=1:1:CC D W("<td><hr></td>")
 D W("</tr>")
 Q
 ;
CMTD ;
 D W("   <td id=""cmtd"_I_""" class=""hdgr"" style=""font-size:"_$$^W3FSZ_";text-align:center"" >&nbsp;")
    I PC<2,'$G(W3FAXHTM) D
       .D W("<input type=""text"" value="""_$$H2U^%L1FRM($$CMST^W3HZMST(JB,I,GL))_"""")
       .D W(" id=""CM"_I_""" name=""CM"_I_""" class=""vwcmnt"" size=""32"" maxlength=""36"" >&nbsp;")
       .S ^[$$^W3MAIN]TMPORD(JB,I,"CM")=""
    I PC>1.9!$G(W3FAXHTM) D
       .W $$H2U^%L1FRM($$CMST^W3HZMST(JB,I,GL))
 D W("   </td>")
 Q
 ;
HDMSD(MSD) ;
 ;;S $ZGBLDIR=$$^W3UCI(MSD)
 N PRLOGO S PRLOGO=0
 I $$^%L1ZOS(10,$$WEBL^W3MAIN_"w3hdfax"_MSD_".gif")>-1 S PRLOGO=1
 I $$SFC^W3CSS,'$G(W3FAXHTM) D ^W3SFHD W "<br ><br ><br ><br >" Q
 I $G(W3FAXHTM),PRLOGO Q  ; LOGO SHEL FAX
 ;
 I $$MMCC^W4PRM,$$GETP^%W1PRM("MRKTO") S MSD=$$GETP^%W1PRM("MRKTO")
 ;
 D W("<table width=""100%"" id=""TblHeadMsd"" name=""TblHeadMsd"" cellspacing=""0"" style=""font-size:"_$$^W3FSZ_";color:"_$$FGHDMSD^W3CSS_""" dir="""_$$^%W1DIR_""">")
 D W("<tr>")
   D W("<td width=""5%"">&nbsp;</td>")
   D W("<td style=""font-size:"_$$^W3FSZ(18)_""">"_$$NAME^W3MSD(MSD)_"</td>")
   D W("<td>&nbsp;</td>")
   I $G(W3FAXHTM) D W("</tr><tr><td>&nbsp;</td>")
   I $L($$ADDR^W3MSD(MSD)) D W("<td style=""text-align:center"" dir="""_$$^%W1DIR_""">"_$$ADDR^W3MSD(MSD)_"</td>")
   I $G(W3FAXHTM) D W("<td width=""20%"">&nbsp;</td>")
   ;
   I '$G(W3FAXHTM) D
   .D W("<td>&nbsp;</td>")
   .D W("<td>"_$$^%W1DICT("TEL")_" "_$$TEL(MSD)_"</td>")
   .D W("<td width=""5%"">&nbsp;</td>")
   .I '$D(PC) D W("<td width=""10%"">&nbsp;</td>") Q
   .I PC<2 D BUTTONSPC1("hdvw1")
   .I PC=2 D BUTTONSPC2("hdvw1")
   .I PC=3 D BUTTONSPC3("hdvw1")
 D W("</tr>")
 D W("</table>")
 Q
 ;
TEL(MSD) ;
 N TEL,MSL
 S MSL=$$GET^%W1PRM("MSL")
 S TEL="<span dir=""LTR"" style=""color:"_$$FGHDMSD^W3CSS()_""" >"_$$TEL^W3MSD(MSD)_"</span>"
 I MSL S TEL="</td><td>057-5000-500</td><td>"_$$^%W1DICT("SHLUHA")_"</td><td>"_MSL
 Q TEL
 ;
SETPAYM(PARM) ;
 N SUGT,HR
 D PUT^%W3DEB("W3ORDVW","PARM=PARM")
 S SUGT=$P(PARM,"~")
 S HR=$P(PARM,"~",2)
 D PUTCODTS(SUGT)
 Q
 ;
PUTCODTS(SUGT) ;
 I $$CLOSE^W3HZMST(JB) Q
 S $P(^[$$^W3MAIN]TMPORD(JB),"~",21)=SUGT
 Q
 ;
SETCIBUS(PRMCIB) ;
 N CIBCOMP,CIBCARD
 D PUT^%W3DEB("W3ORDVW","PRMCIB=PRMCIB")
 S CIBCOMP=$P(PRM,";")
 S CIBCARD=$P(PRM,";",2)
 S $P(^[$$^W3MAIN]TMPORD(JB),"~",45)=CIBCOMP
 S $P(^[$$^W3MAIN]TMPORD(JB),"~",46)=CIBCARD
 Q
 ;
SETTENBIS(PRMTNB) ;
 N TNBCOMP,TNBCARD
 D PUT^%W3DEB("W3ORDVW","PRMTNB=PRMTNB")
 S TNBCOMP=$P(PRM,";")
 S TNBCARD=$P(PRM,";",2)
 S $P(^[$$^W3MAIN]TMPORD(JB),"~",52)=TNBCOMP
 S $P(^[$$^W3MAIN]TMPORD(JB),"~",53)=TNBCARD
 Q
 ;
SETCREDIT(PRMCRED) ;
 N CREDCARD
 D PUT^%W3DEB("W3ORDVW","PRMCRED=PRMCRED")
 S CREDCARD=$P(PRM,";",1)
 S CREDMM=$P(PRM,";",2)
 S CREDYY=$P(PRM,";",3)
 S CREDTZ=$P(PRM,";",4)
 S CREDCVV=$P(PRM,";",5)
 I $L(CREDMM)=1 S CREDMM="0"_CREDMM
 I $L(CREDYY)=4 S CREDYY=$E(CREDYY,3,4)
 S $P(^[$$^W3MAIN]TMPORD(JB),"~",48)=CREDCARD
 S $P(^[$$^W3MAIN]TMPORD(JB),"~",49)=CREDMM_"/"_CREDYY
 S $P(^[$$^W3MAIN]TMPORD(JB),"~",50)=CREDTZ
 S $P(^[$$^W3MAIN]TMPORD(JB),"~",61)=CREDCVV
 Q
 ;
W(TXT)
 W TXT I '$D(W3FAXHTM("SNDMAIL")) W !
 Q:'$G(W3FAXHTM)
 N IND S IND=$O(^[$$^W3MAIN]TMPFAX(JB,99999),-1)+1
 S ^[$$^W3MAIN]TMPFAX(JB,IND)=$E(TXT,1,800)
 Q
 ;
CIBUS(STAM) ;
 I $$MKRZAR Q 0
 I $$^%W1LNG="H"&$G(@$$^W4GL("P1PRM")@("CIBUS")) Q 1
 Q 0
 ;
CIBDETAILS(HZ) ;
 N GL D GL
 N JB S JB=HZ
 I $G(W3ORDLS) S GL=$$^W3ORD
 N ST S ST="&nbsp;&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("COMPANYNUMBER")_" : "_$$CIBCOMP^W3HZMST(HZ,GL)_"&nbsp;&nbsp;&nbsp;"
 S ST=ST_"&nbsp;&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("CARDNUMBER")_" : "_$$CIBCARD^W3HZMST(HZ,GL)_"&nbsp;&nbsp;&nbsp;"
 Q ST
 ;
COUPONPHONE(STAM) ;
 I $$MKRZAR Q 0
 I $$^%W1LNG="H"&$G(@$$^W4GL("P1PRM")@("COUPONPHONE")) Q 1
 Q 0
 ;
TENBIS(STAM) ;
 I $$MKRZAR Q 0
 I $$^%W1LNG="H"&$G(@$$^W4GL("P1PRM")@("10BIS")) Q 1
 Q 0
 ;
TNBDETAILS(HZ) ;
 N GL D GL
 N JB S JB=HZ
 I $G(W3ORDLS) S GL=$$^W3ORD
 N ST S ST="&nbsp;&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("COMPANYNUMBER")_" : "_$$TNBCOMP^W3HZMST(HZ,GL)_"&nbsp;&nbsp;&nbsp;"
 S ST=ST_"&nbsp;&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("CARDNUMBER")_" : "_$$TNBCARD^W3HZMST(HZ,GL)_"&nbsp;&nbsp;&nbsp;"
 Q ST
 ;
CREDDETAILS(HZ) ;
 N GL D GL
 N JB S JB=HZ
 I $G(W3ORDLS) S GL=$$^W3ORD
 N ST S ST="&nbsp;&nbsp;&nbsp;&nbsp;"_$$CREDCARD^W3HZMST(HZ,GL)_"&nbsp;&nbsp;&nbsp;"
 S ST=ST_"&nbsp;&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("UNTILMMYY")_" : "_$$CREDMMYY^W3HZMST(HZ,GL)_"&nbsp;&nbsp;&nbsp;"
 S ST=ST_"&nbsp;&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("IDNUMBER")_" : "_$$CREDTZ^W3HZMST(HZ,GL)_"&nbsp;&nbsp;&nbsp;"
 S ST=ST_"&nbsp;&nbsp;&nbsp;&nbsp;CVV2 : "_$$CREDCVV2^W3HZMST(HZ,GL)_"&nbsp;&nbsp;&nbsp;"
 Q ST
 ;
PCHZ(HZ) ;
 I '$G(HZ) Q 1
 I HZ[";" S REM=$P(HZ,";",2),HZ=+HZ
 I $G(REM)="" S REM="UNKNOWN"
 N JB S JB=HZ
 I $D(@$$^W3ORD(HZ)@(HZ,"S")) Q 1
 I $D(@$$^W3ORD(HZ)@(HZ,"D")) Q 1
 I $D(@$$^W3ORD(HZ)@(HZ,"PC",REM)) Q 1
 I $$^%L1DC($$DAT^W3HZMST(HZ,$$^W3ORD(HZ)),3)<$H Q 1
 Q 0
 ;
GETSOUND(HZ) ;
 I '$G(HZ) Q 1
 N JB S JB=HZ
 I $D(@$$^W3ORD(HZ)@(HZ,"SOUND",$$REM)) Q 1
 I $$^%L1DC($$DAT^W3HZMST(HZ,$$^W3ORD(HZ)),3)<$H Q 1
 Q 0
 ;
SETPC(HZ) ;
 I '$G(HZ) Q
 I HZ[";" S REM=$P(HZ,";",2),HZ=+HZ
 I $G(REM)="" S REM="UNKNOWN"
 N JB S JB=HZ
 S @$$^W3ORD(HZ)@(HZ,"PC",REM)=""
 Q
 ;
SETSOUND(HZ) ;
 I '$G(HZ) Q 0
 I HZ[";" S REM=$P(HZ,";",2),HZ=+HZ
 I $G(REM)="" S REM="UNKNOWN"
 N JB S JB=HZ
 S @$$^W3ORD(HZ)@(HZ,"SOUND",REM)=""
 Q 1
 ;
REM(STAM) S REM=$$GET^%W1PRM("REM")
 I REM["UNDEF" S REM="UNKNOWN"
 Q REM
 ;
GL ;
 S GL="^[$$^W3MAIN]TMPORD"
 Q
 ;
SELMMYY ;
 N I,YY
 D W("<select id=""mmid"" ")
 I $D(W5ORDVW) W " disabled=""disabled"" "
 D W(">")
 F I=1:1:12 D W("<option value="""_$TR($J(I,2)," ",0)_""">"_$TR($J(I,2)," ",0)_"</option>")
 D W("</select>&nbsp;")
 S YY=$ZD($H,"YY")
 D W("<select id=""yyid"" ")
 I $D(W5ORDVW) W " disabled=""disabled"" "
 D W(" >")
 F I=1:1:10 D
 .D W("<option value="""_(2000+YY+I-1)_""""_$S(I=2:" selected=""selected""",1:"")_" >"_(2000+YY+I-1)_"</option>")
 D W("</select>")
 Q
 ;
NOM(STAM) ;
 I $G(W3ORDLS("NOM")) Q W3ORDLS("NOM")
 Q $$HZ
 ;
HZ(STAM) ;
 N HZ S HZ=$S($G(W3ORDLS):W3ORDLS,1:JB)
 ;;I $G(@$$^W3ORD(HZ)@(HZ,"HZRSD")) Q ^("HZRSD")
 Q +HZ
 ;
MKRZAR(STAM) ;
 I $$MKR^W3HZMST(JB)=2 Q 1
 Q 0
 ;
NOCASH(STAM) ;
 I $$OUTCA^W3PRM Q 1
 I $$GET^%W1PRM("REST")!$$NOCASH^W3PRM Q 1
 Q 0
 ;
NOCHECK(STAM) ;
 I '$$ISCH^W3L(CODE)!$$NOCHECK^W3PRM Q 1
 Q 0
 ;
NOCRCARD(STAM) ;
 Q 0  ; -- 12/04/22
 Q +$$NOCRCARD^W3PRM
 ;
PIC(CD) ;
 S W3GETPIC("MSD")=MSD
 D W("<td align=""center""><img src="""_$$PICTURE^W3HZPRTN(CD,"pic")_""" width=""100"" height=""67"" onMouseOver=""openPic1('"_CD_"','"_MSD_"')"" onMouseOut=""closePic1()"" ></td>")
 Q
 ;
LASTTD ;
 I '$$^W3HZMH($$HZ),$$CMNT^W3PRM D W("<td>&nbsp;</td>")
 I $$^W3HZMH($$HZ),$$PICTURE^W3PRM D W("<td>&nbsp;</td>")
 Q
 ;
SNDDLV(MSD,ORD,DLV) ;
 ;
 I $G(DLV)[";" D
 .N SND,FAX,EMAIL,LINK,DET
 .S SND=$P($P(DLV,";",2),"-")
 .S DET=$P($P(DLV,";",2),"-",2)
 .S OK=0
 .I SND="F" D  Q
 ..S FAX=$P(DLV,";",3) Q:'FAX
 ..I $$SNDFAX^W3SNDHMH(FAX_";;"_DET) D ^W3REGFAX(ORD) S OK=1
 .
 .I SND="E" D  Q
 ..S ^LL(1)=DLV
 ..S EMAIL=$P(DLV,";",3) Q:'$L(EMAIL)
 ..S LINK=$P($$WEB^W3MAIN,"//",2,20)_"w3ordvw.jsp?MSD="_MSD_"&W3ORDLS="_ORD_"&RCV=1"
 ..D PUT^%W1PRM("ORD",ORD)
 ..N MENU,KASHRUT,ISHUR,TXT
 ..S MENU=$P(DLV,";",7)
 ..S KASHRUT=$P(DLV,";",8)
 ..S ISHUR=$P(DLV,";",9)
 ..S TXT=$P(DLV,";",10,200)
 ..;
 ..I $$SNDMAIL^W3SNDHMH(EMAIL_";"_LINK_";"_DET_";"_MENU_";"_KASHRUT_";"_ISHUR_";"_TXT) D
 ...S @$$^W3ORD(ORD)@(ORD,"EMAIL")=$H,OK=1
 Q
 ;
 ;
SP(STAM) ;
 I $$^%W1LNG'="H" Q "&nbsp;&nbsp;"
 Q ""
 ;
CHKMMYY(PRM) ;
 N MM,YY,DAT,J
 S MM=$E(PRM,1,2)
 S YY=$E(PRM,5,6)
 F J=31:-1:28 S DT=$$^%L1DC(J_MM_YY,3) Q:DT
 I DT<$H Q 0
 Q 1
 ;
MSDPRT(ORD,GL) ;
 N A,N,CD,MSDPRT S N="",MSDPRT=""
 F  S N=$O(@GL@(ORD,N)) Q:N=""  I N D  Q:MSDPRT
 .S A=$G(^(N))
 .S CD=$P(A,"~",2) Q:'CD
 .I $G(@$$^W4GL("W4MSDPRT")@(CD)) S MSDPRT=^(CD)
 Q MSDPRT
 ;
PICUL(ORD) 
 I $G(ORD)="" Q 0
 I $D(@$$^W3TMPORD@(ORD,"PICUL")) Q 1
 Q 0 
 ;
COPY(ORDFROM) ;
 D ^W4TMPOP("HIST")
 Q 1
 ;
PIZUIM(ORD) ;
 Q $L($G(@$$^W3ORD@(ORD,"PIZUIM")))
 ;
CHOICEREST(STAM); 
 I '$$DLVWEB^W4DLVCSR Q 0
 N MSDR S MSDR=$$MSDR^W4PRM I 'MSDR Q 0
 N MSDF S MSDF=$O(^|$$^W3MAIN|W3MSDR(MSDR,"")) I 'MSDF Q 0 
 I MSDF=MSDR,$O(^|$$^W3MAIN|W3MSDR(MSDR,MSDF))="" D  Q 0
 .D PUT^%W1PRM("MRKTO",MSDF)
 I +$$GETP^%W1PRM("MRKTO")=0&(+$$MSD^W3HZMST(JB)=0) Q 1
 I $$W4PRM("CHCREST") Q 1
 Q 0
 ;
CHKCA(PRM) ; 
 N (JB,JB0,%ARG,%REM,PRM) ;
 ;;S ^AA("W3ORDVW-CHKCA","PRM")=PRM
 S VIZ=$P(PRM,";") 
 S ASHCVV2=$P(PRM,";",2) 
 S ASHTZ=$P(PRM,";",3) 
 S MMYYYY=$P(PRM,";",4)
 S PAY=$P(PRM,";",5)*100
 I $L(MMYYYY)=6 S YYMM=$E(MMYYYY,5,6)_$E(MMYYYY,1,2) 
 E  S YYMM=$E(MMYYYY,3,4)_$E(MMYYYY,1,2) 
 S (SUGIS,SUGMTB,SUGAS,SUGMRB)=1
 S SUGBC=51 
 S KOHAV=0 
 S AUTHNO=""
 S KUP=901 
 S (P1,PN,PC,PF,PG,PH)=0
 S %ARG("J5")=1
 D ^W4STRIN
 ;
 S A=$$INOUT^W4PAYCA(STRIN)
 ;
 S STA=$P(A,"~",2)
 I STA'="000" D
 .N MSG S MSG=$G(^[$$^W3MAIN]KOD(+STA))
 .S STA=STA_"~"_MSG
 ;
 Q STA
 ;
 ; 
W4PRM(PRM) ; 
 I $G(JB0) N JB S JB=JB0
 N OU X "S OU=$$"_PRM_"^W4PRM"
 Q OU 
 ;
 ;
DOUBLE(JB,A,DT,MSD) ; 
 N OK S OK=0
 N B,N
 ;
 ;;I $G(MSD),$D(^|$$^W3MAIN|W3MSDR(10222,MSD)) Q 0  ; -- LO LIVDOK FOR PAPA
 ;; --- 22.03.24 --> COMMENT
 ;
 S A=$P(A,"~",1,31)
 S $P(A,"~",4)=""
 N SHAAA S SHAAA=$P(A,"~",6)
 S $P(A,"~",6)=""
 ;
 N HZMLAK S HZMLAK=$$SPA^%L1FRM($$HZMLAK^W3HZMST(JB))
 ;  
 S N="" F  S N=$O(^[$$^W3MAIN]W3LINKD(DT,N)) Q:N=""  D  Q:OK
 .Q:N=JB
 .S B=$G(^|$$^W3MAIN|W3ORD(N))
 .S B=$P(B,"~",1,31)
 .S $P(B,"~",4)=""
 .N SHAAB S SHAAB=$P(B,"~",6)
 .S $P(B,"~",6)=""
 .
 .N J F J=8,9,11,12,17,19 D
 ..S $P(A,"~",J)=$J($P(A,"~",J),2,2)
 ..S $P(B,"~",J)=$J($P(B,"~",J),2,2)
 .
 .I $G(MSD),$G(^|$$^W3MAIN|W3ORD(N,"MSD")),MSD'=^("MSD") S OK=0 Q
 .I A=B,$$BDKSUM(JB,"TMPORD")=$$BDKSUM(N,"W3ORD"),$$DIF^%L1TIME(SHAAA,SHAAB)<30 D
 ..N HL S HL=$G(^|$$^W3MAIN|W3HZMLAK(+$G(MSD),HZMLAK))
 ..I $L(HZMLAK),HL,+HL'=JB D  Q
 ...N TIME S TIME=$P(HL,"\",2) Q:'TIME
 ...I $$DIF^%L1TIME($H,TIME)<30 S OK=N
 ..;;I '$L(HZMLAK) S OK=N Q  ; -- 22/03/24 --> COMENT
 ;
 Q OK 
 ;
 ;
BDKSUM(N,GL) 
 S GL="^|"""_$$^W3MAIN_"""|"_GL
 N BDKSUM S BDKSUM=0
 N I S I="" F  S I=$O(@GL@(N,I)) Q:I=""  I I D
 .N A S A=$G(^(I))
 .S BDKSUM=BDKSUM+($P(A,"~",2)*$P(A,"~",5))
 Q BDKSUM 
 ;
 ; 
BDORD(JB) ;
 D
 .N TBL,RULES S RULES="cols"
 .I $D(W3FAXHTM("SNDMAIL")) S RULES="rows"
 .S TBL="<table width="""_$S(PC:"100%",1:"70%")_""" cellspacing=""0"" "
 .S TBL=TBL_"class=""vw"" border=""1"" rules="""_RULES_""" "
 .S TBL=TBL_" dir="""_$$^%W1DIR_""" id=""TblOrdVw"" name=""TblOrdVw"" >"
 .D W("<table width="""_$S(PC:"100%",1:"70%")_""" cellspacing=""0"" class=""vw"" border=""1"" rules=""cols"" dir="""_$$^%W1DIR_""" id=""TblOrdVw"" name=""TblOrdVw"" >")
 ;
 D W(" <tr class=""hdvw"" style=""font-size:"_$$^W3FSZ(12)_""">")
 S CC=0
 I $$CODE^W3PRM S CC=CC+1 D W("  <th style=""width:12%"">"_$$^%W1DICT("ITEMCODE")_"</th>")
 S CC=CC+1 D W("  <th style=""width:"_$S($$CMNT^W3PRM:"30%",1:"50%")_""">"_$$^%W1DICT("ITEMNAME")_"</th>")
 S CC=CC+1 D W("  <th style=""width:14%"">"_$$^%W1DICT("PRICE")_"</th>")
 S CC=CC+1 D W("  <th style=""width:14%"">"_$$^%W1DICT("QUANT")_"</th>")
 I $$DLVWEB D
 .S CC=CC+1
 .D W("  <th style=""width:6%"">"_$$^%W1DICT("DISCPERCENT")_"</th>")
 S CC=CC+1 D W("  <th width=""14%"">"_$$^%W1DICT("SUM")_"</th>")
 ;
 I '$$^W3HZMH($$HZ),$$CMNT^W3PRM D
 .S CC=CC+1
 .D W("  <th style=""width:30%"">"_$$^%W1DICT($S($$NOREST^W3PRM:"COMMENT",1:"COMMENT2KITCHEN"))_"</th>")
 ;
 I $$^W3HZMH($$HZ),$$PICTURE^W3PRM D
 .S CC=CC+1
 .D W("  <th style=""width:30%"">"_$$^%W1DICT("PICTURE")_"</th>")
 ;
 D W(" </tr>")
 D TDHR
 ;
 I '$D(W3FAXHTM("SNDMAIL")) W !
 ;
 N SKIPDEL,QN,QNR S PR0=1,CD0=""
 N I F I=1:1 Q:'$D(@$$^W3TMPORD@(JB,I))  D
 .N A S A=$G(^(I))
 .I $P(A,"~")=0 D  S PR0=1 ; ---------------------- PRITIM
 ..S QNR=$P(A,"~",5),SKIPDEL=0 
 ..S DISCP=$P(A,"~",6)
 ..I $G(COMPRDEL),QNR'>0 S SKIPDEL=1 Q
 ..S QN=QNR I $G(COMPRDEL) S QN=$$ITRAST^W3HZMST(JB,I)
 ..I PRTR D TDHR
 ..S PRTR=1
 ..
 ..S CD0=$$CD(A)
 ..I CD0=$$HZMH^W3PRM!(CD0=$$HZMH2^W3PRM) D
 ...D W("<tr id=""LV0"_I_""" name=""LV0"_I_""" style=""background-color:96ce98;color:black"" >")
 ..I CD0'=$$HZMH^W3PRM,CD0'=$$HZMH2^W3PRM D
 ...D W("<tr id=""LV0"_I_""" name=""LV0"_I_""" class=""vw0"">")
 ..
 ..I $$CODE^W3PRM D W("  <td>&nbsp;"_$$CD(A)_"</td>")
 ..N NAM
 ..S NAM=$$NAM(A)
 ..D W("   <td style='font-size:"_$$^W3FSZ_"'>&nbsp;"_NAM_"</td>")
 ..
 ..N MH S MH=$$MH(A)
 ..D W("   <td align=""center"">&nbsp;"_MH_"</td>")
 ..
 ..D W("   <td align=""center"">&nbsp;"_QN_"</td>")
 ..
 ..I $$DLVWEB D
 ...D W("   <td align=""center"" style=""color;red"">&nbsp;"_$S($G(DISCP):$J(DISCP,2,2)_"%",1:"")_"</td>")
 ..
 ..D W("   <td align=""center"">&nbsp;"_$J(QN*MH*(100-DISCP)*.01,2,2)_"</td>")
 ..
 ..I '$$^W3HZMH($$HZ),$$CMNT^W3PRM D CMTD
 ..I $$^W3HZMH($$HZ),$$PICTURE^W3PRM D PIC($$CD(A))
 ..
 ..D W("</tr>")
 .
 .I $P(A,"~")=1!($P(A,"~")=2) D  ; --------------------------- TOSAFOT
 ..I $$CDA(A) Q  ; !$$CDC(A)!$$CDH(A) Q
 ..I $G(SKIPDEL) Q
 ..I PC=1.5,'$G(W3FAXHTM)!$D(W3FAXHTM("COMPRESS")),'$$^W3HZMH($$HZ)!$D(W3FAXHTM("COMPRESS")) D  S PR0=0 Q  ; -- COMPRESS ADDONS
 ...Q:'PR0
 ...N MHADD,MHADD1,A1 S (MHADD,MHADD1)=0
 ...N I1 F I1=I:1 Q:'$D(@$$^W3TMPORD@(JB,I1))  S A1=$G(^(I1)) Q:'$P(A1,"~")  D
 ....N QNT S QNT=$$QNR^W3HZMST(JB,I1)
 ....I $G(COMPRDEL) S QNT=$$ITRAST^W3HZMST(JB,I1)
 ....N SUMT,SUMT1 S (SUMT,SUMT1)=$P(A1,"~",4)*QNT
 ....I DISCP S SUMT1=SUMT1*(100-DISCP)*.01
 ....S MHADD=MHADD+SUMT
 ....S MHADD1=MHADD1+SUMT1
 ...
 ...D W("  <tr class=""vw1"" id=""ADD"_I_""" name=""ADD"_I_""" >")
 ...I $$CODE^W3PRM D W("    <td>&nbsp;</td>")
 ...
 ...D W("   <td>"_$$^%W1DICT("ADDITIONS")_"</td>")
 ...
 ...N ST S ST="   <td dir=""LTR"" align=""center"""
 ...I MHADD S ST=ST_" style=""color:black"""
 ...S ST=ST_">&nbsp;&nbsp;"_$J(MHADD,5,2)_"&nbsp;</td>"
 ...D W(ST)
 ...
 ...D W("   <td>&nbsp;</td>")
 ...I $$DLVWEB D W("   <td>&nbsp;</td>")
 ...
 ...N ST S ST="   <td dir=""LTR"" align=""center"""
 ...I MHADD S ST=ST_" style=""color:black"""
 ...S ST=ST_">&nbsp;&nbsp;"_$J(MHADD1,5,2)_"&nbsp;</td>"
 ...D W(ST)
 ..
 ..; ----------------------------- FULL VIEW ----------
 ..I '$$MH(A),$$^W3HZMH($$HZ),$G(COMPRVIEW) Q
 ..;
 ..I $G(COMPRDEL) S QNT=$$ITRAST^W3HZMST(JB,I) I QNT'>0 Q
 ..
 ..D W("  <tr class=""vw1"" id=""LV1"_I_""" name=""LV1"_I_""" >")
 ..I $$CODE^W3PRM D W("    <td>&nbsp;"_$S($$CDC(A)!$$CDH(A):"&nbsp;",1:$$CD(A))_"</td>")
 ..
 ..D W("   <td")
 .. I $$CDC(A) D W(" class=""hdgr"" style=""font-size:"_$$^W3FSZ(12)_""" ")
 ..D W(">")
 ..D W("&nbsp;&nbsp;&nbsp;&nbsp;"_$$NAM(A)_"</td>")
 ..
 ..N ST S ST="   <td dir=""LTR"" style=""text-align:center"
 ..N MH S MH=$$MH(A)
 ..I MH S ST=ST_";color:black"
 ..S ST=ST_""""
 ..S ST=ST_">&nbsp;"_$S($$CDC(A)!$$CDH(A):"&nbsp;",1:MH)_"</td>"
 ..D W(ST)
 ..
 ..S ST="   <td dir=""LTR"" style=""text-align:center"">&nbsp;"
 ..N QNT S QNT=$S($$CDC(A)!$$CDH(A):"&nbsp;",$$QN(A)["+":$$QNPIZZA(A),1:$$QN(A))
 ..I $G(COMPRDEL) S QNT=$$ITRAST^W3HZMST(JB,I) I QNT'>0 Q
 ..S ST=ST_QNT
 ..S ST=ST_"</td>"
 ..D W(ST)
 ..I $$DLVWEB D W("<td>&nbsp;</td>")
 ..S ST="   <td dir=""LTR"" style=""text-align:center"">&nbsp;"
 ..N SUM S SUM=MH*QNT I $G(DISCP) S SUM=SUM*(100-DISCP)*.01
 ..S SUM=$J(SUM,2,2)
 ..N ST1 S ST1=SUM
 ..I SUM S ST1="<span color=""black"">"_SUM_"</span>"
 ..S ST=ST_$S($$CDC(A)!$$CDH(A):"&nbsp;",1:ST1)_"</td>"
 ..D W(ST)
 ..D
 ...I $$^W3HZMH($$HZ) D  Q
 ....I $$PICTURE^W3PRM D W("   <td>&nbsp;</td>")
 ...I $$CMNT^W3PRM=2,'$$CDC(A) D CMTD Q
 ...I $$CMNT^W3PRM,$$CDC(A)!($$CMNT^W3PRM=1) D
 ....D W("   <td id=""cmtd"_I_""">&nbsp;</td>")
 ..D W("  </tr>")
 .
 .I $P(A,"~")>1,$G(SKIPDEL) Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
