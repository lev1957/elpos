W3ORDVW(PC) ; [ 04.09.17 17:12 ] [ 03.09.17 10:02 ] [ 30.08.17 13:39 ] 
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
 .Q
 .S $P(@$$^W3TMPORD@(JB),"~",9)=$$DMSH^W3HZTFR(IND)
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
 I PC<2 D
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
 .I '$G(W3FAXHTM) D
 ..D W("<tr>")
 ..D W("   <td>")
 ..D W("    "_$$SP_$$^%W1DICT("COMPRESSVIEW")_"&nbsp;<input type=""checkbox"" name=""comprview"" onClick=""ComprView("_JB0_",this)"" "_$S(PC=1.5:"checked=""checked""",1:"")_" />")
 ..D W("   </td>")
 ..
 ..D W("   <td>")
 ..D W("    "_$$SP_"<input type=""button"" value="""_$$^%W1DICT("PAY")_""" onClick=""Pay('"_JB_"')"" class=""btn"" ")
 ..D W("   </td>")
 ..
 .
 .D W("</tr>")
 .D W("</table>")
 .
 I PC=2!(PC=3) D
 .D W("<table name=""TblVw"" dir="""_$$^%W1DIR_""" width=""100%"" border=0>")
 .D W(" <tr>")
 .I $L($$CMHD^W3HZMST(JB))=0 D W("<td>&nbsp;</td>")
 .I $L($$CMHD^W3HZMST(JB)) D W("<td style=""font-size:"_$$^W3FSZ_""">"_$$^%W1DICT("COMMENT")_": <span>"_$$H2U^%L1FRM($$CMHD^W3HZMST(JB))_"</span></td>")
 .N STS S STS="<td style=""font-size:"_$$^W3FSZ(16)_""">"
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
 S CC=CC+1 D W("  <th style=""width:16%"">"_$$^%W1DICT("PRICE")_"</th>")
 S CC=CC+1 D W("  <th style=""width:16%"">"_$$^%W1DICT("QUANT")_"</th>")
 S CC=CC+1 D W("  <th>"_$$^%W1DICT("SUM")_"</th>")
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
 N PRTR,SKIPDEL,QN,QNR S PRTR=0,PR0=1,CD0=""
 N I F I=1:1 Q:'$D(@$$^W3TMPORD@(JB,I))  D
 .N A S A=$G(^(I))
 .I $P(A,"~")=0 D  S PR0=1 ; ---------------------- PRITIM
 ..S QNR=$P(A,"~",5),SKIPDEL=0 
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
 ..D W("   <td align=""center"">&nbsp;"_$J(QN*MH,2,2)_"</td>")
 ..
 ..I '$$^W3HZMH($$HZ),$$CMNT^W3PRM D CMTD
 ..I $$^W3HZMH($$HZ),$$PICTURE^W3PRM D PIC($$CD(A))
 ..
 ..D W("</tr>")
 .
 .I $P(A,"~")=1 D  ; --------------------------- TOSAFOT
 ..I $$CDA(A) Q  ; !$$CDC(A)!$$CDH(A) Q
 ..I $G(SKIPDEL) Q
 ..;;I (PC=1.5&'$G(W3FAXHTM)!$$^W3HZMH($$HZ)) D  S PR0=0 Q  ; -- COMPRESS ADDONS
 ..I PC=1.5,'$G(W3FAXHTM)!$D(W3FAXHTM("COMPRESS")),'$$^W3HZMH($$HZ)!$D(W3FAXHTM("COMPRESS")) D  S PR0=0 Q  ; -- COMPRESS ADDONS
 ...Q:'PR0
 ...N MHADD,A1 S MHADD=0
 ...N I1 F I1=I:1 Q:'$D(@$$^W3TMPORD@(JB,I1))  S A1=$G(^(I1)) Q:'$P(A1,"~")  D
 ....N QNT S QNT=$$QNR^W3HZMST(JB,I1)
 ....I $G(COMPRDEL) S QNT=$$ITRAST^W3HZMST(JB,I1)
 ....S MHADD=MHADD+($P(A1,"~",4)*QNT)
 ...;;Q:'MHADD
 ...D W("  <tr class=""vw1"" id=""ADD"_I_""" name=""ADD"_I_""" >")
 ...I $$CODE^W3PRM D W("    <td>&nbsp;</td>")
 ...D W("   <td>"_$$^%W1DICT("ADDITIONS")_"</td>")
 ...N ST S ST="   <td dir=""LTR"" align=""center"""
 ...I MHADD S ST=ST_" style=""color:black"""
 ...S ST=ST_">&nbsp;&nbsp;"_$J(MHADD,5,2)_"&nbsp;</td>"
 ...D W(ST)
 ...D W("   <td>&nbsp;</td>")
 ...N ST S ST="   <td dir=""LTR"" align=""center"""
 ...I MHADD S ST=ST_" style=""color:black"""
 ...S ST=ST_">&nbsp;&nbsp;"_$J(MHADD,5,2)_"&nbsp;</td>"
 ...D W(ST)
 ..
 ..; ----------------------------- FULL VIEW ----------
 ..I '$$MH(A),$$^W3HZMH($$HZ),$G(COMPRVIEW) Q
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
 ..
 ..S ST="   <td dir=""LTR"" style=""text-align:center"">&nbsp;"
 ..N SUM S SUM=$J(MH*QNT,2,2)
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
 ;
 I '$D(W3FAXHTM("SNDMAIL")) W !
 I PRTR D TDHR
 ;
 D W("<tr>")
 I $$CODE^W3PRM D W(" <td>&nbsp;</td>")
 N AHUZ S AHUZ=$$AHUZ^W3HZTFR
 I $G(W3ORDLS)!$$DLVWEB^W4DLVCSR S AHUZ=$$AHUZ^W3HZMST(JB)
 ;
 D W(" <td><span style='font-size:"_$$^W3FSZ_";color:"_$$FGDLVPAY^W3CSS_"'>&nbsp;"_$$^%W1DICT("DLVPAY")_"</span></td>")
 ;
 D W(" <td>&nbsp;</td><td>&nbsp;</td><td align=""center""><span style=""color:"_$$FGDLVPAY^W3CSS_""">"_$J($$DMSHMSD^W3HZMST(JB),2,2)_"</span></td>")
  D LASTTD
 D W("</tr>")
 ;
 D W("<tr>")
 I $$CODE^W3PRM D W(" <td>&nbsp;</td>")
 ;
 I AHUZ,'$G(W3ORDLS)!'$$HNH^W3HZMST(JB) D
 .D W(" <td><span style='font-size:"_$$^W3FSZ_";color:red'>&nbsp;"_$$^%W1DICT("DISCOUNT",+AHUZ)_"</span></td>")
 .D W(" <td>&nbsp;</td><td>&nbsp;</td><td style=""color:red;text-align:center"" dir=""LTR"">"_$J(-$$TOTORD("D")*AHUZ*.01,4,2)_"</td>")
 ;
 I 'AHUZ!$G(W3ORDLS),$$HNH^W3HZMST(JB) D
 .D W(" <td><span style='font-size:"_$$^W3FSZ_";color:red'>&nbsp;"_$$^%W1DICT("DISC")_"</span></td>")
 .D W(" <td>&nbsp;</td><td>&nbsp;</td><td style=""color:red;text-align:center"" dir=""LTR"">"_$J($$HNH^W3HZMST(JB),2,2)_"</td>")
 ;
 I 'AHUZ,'$$HNH^W3HZMST(JB) D
 .D W(" <td>&nbsp;</td><td>&nbsp;</td>")
 .D W(" <td>&nbsp;</td><td>&nbsp;</td>")
 ;
 D LASTTD
 D W("</tr>")
 ;
 I PRTR D TDHR
 D W("<tr>")
 I $$CODE^W3PRM D W("<td>&nbsp;</td>")
 ;
 I PC<2,'$G(W3FAXHTM) D BUTTONSPC1("hdvw") ; -- FROM ORDER
 ;
 I PC=2 D BUTTONSPC2("hdvw") ; --- CUSTOMER LIST ORDER FOR COPY - From w3ordls.jsp
 ;
 I PC=3 D BUTTONSPC3("hdvw") ; -- RECEIVE LIST ORDER OR STATISTIC CUSTOMER LIST ORDER
 ;
 I $G(W3FAXHTM) D W("<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>")
 ;
 D W("<td style=""font-size:"_$$^W3FSZ_";text-align:center;color:"_$$FGTOT^W3CSS_";font-weight:bold"">"_$$TOT_"</td>")
 ;
 D LASTTD
 D W("</tr>")
 D W("</table>")
 ;;D W("</div>")
 D W("<br>")
 ;
 N COLST S COLST=$O(@$$^W3TMPORD@(JB,9999),-1)
 F I=1:1:5-(COLST>1) D W("<br>")
 ;
 I PC=1.5,'$$DLVWEB^W4DLVCSR D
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
 I $G(%ARG("RCV"))=9 S W3FAXHTM=1,PC=1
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
BUTTONSPC1(CLASS) ;
 D W("<td>&nbsp;</td>")
 D W("<td width=""10%"">")
 D W(" <input type=""button"" name=""update"" id=""updid"" class="""_CLASS_""" value="""_$$^%W1DICT("BACK")_""" style=""width:100%;font-size:"_$$^W3FSZ_""" onClick=""Back2Ord("_JB0_",'TblOrdVw')"" />")
 D W("</td>")
 D W("<td width=""10%"">")
 D W(" <input type=""button"" name=""subm"" id=""submid"" class="""_CLASS_"""")
  D W(" value="""_$$^%W1DICT("SUBMIT")_""" style=""width:100%;font-size:"_$$^W3FSZ_"""")
  D W($$CLICKPC1_" />")
 D W("</td>")
 Q
CLICKPC1(STAM) ;
 N GL D GL
 Q " onClick=""SaveOrd("_JB0_",'TblOrdVw','"_$S($D(@GL@(JB,"NOCODE")):"",1:$G(CODE))_"')"""
 ;
BUTTONSPC2(CLASS) ;
 D W("<td>&nbsp;</td><td><input type=""button"" name=""copy"" id=""cpid"" class="""_CLASS_""" value="""_$$^%W1DICT("COPY2ORD")_""" style=""width:100%;font-size:"_$$^W3FSZ_""" onClick=""Copy2Ord("_JB0_",'TblOrdVw')"" /></td>")
 D W("<td>")
 I $G(ADDAT) D
 .D W("<input type=""button"" name=""back"" id=""backid"" class="""_CLASS_""" value="""_$$^%W1DICT("BACK2ORDLIST")_""" style=""width:100%;font-size:"_$$^W3FSZ_""" "_$$CLICKPC2_" />")
 D W("</td>")
 Q
 ;
CLICKPC2(STAM) ;
 Q " onClick=""Back2OrdList('"_$G(JB0)_"','"_$G(CODE)_"','"_PC_"')"""
 ;
 ;
BUTTONSPC3(CLASS) ;
 I '$$^W3HZMH($$HZ) D
 .I $$DLVWEB^W4DLVCSR,'$$CLOSE^W3HZMST($$HZ) D  Q
 ..D W("<td "_$$ALIGN_">")
 ..D W(" <input type=""button"" name=""edit"" id=""editid"" class="""_CLASS_""" value="""_$$^%W1DICT("EDIT")_""" style=""width:100%;font-size:"_$$^W3FSZ_""" onClick=""Edit('"_$$HZ_"')"" />")
 ..D W("</td>")
 .;
 .D W("<td>&nbsp;</td>")
 ;
 I $$^W3HZMH($$HZ) D
 .N ST S ST="<td "_$$INV^%W1ALIGN_" >"
 .
 .I $$DLVWEB^W4DLVCSR D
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
 I '$G(ADDAT) D W("<td>&nbsp;</td>") Q
 ;
 D W("<td "_$$ALIGN_" >")
 D W(" <input type=""button"" name=""back"" id=""backid"" class="""_CLASS_"""")
 D W("  value="""_$$^%W1DICT("BACK2ORDLIST")_"""")
 D W("  style=""width:100%;font-size:"_$$^W3FSZ_";""")
 D W($$CLICKPC3_" />")
 D W("</td>")
 Q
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
 I AHUZ,'$G(W3ORDLS) S HN=TOTD*AHUZ*.01
 S TOT=TOT+DMS-HN
 Q $J(TOT,1,1)
 ;
TOTORD(PRM) ;
 Q $$TOTORD^W3HZMST(JB,$G(PRM))
 ;
 N GL D GL
 N TOT S TOT=0
 N A,I F I=1:1 Q:'$D(@$$^W3TMPORD@(JB,I))  S A=$G(^(I)) D
 .S TOT=TOT+($$MHST^W3HZMST(JB,I,GL)*$$QNR^W3HZMST(JB,I,GL))
 Q TOT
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
 D PUT^W3HZMST(JB,"MKR",99)
 I $$GET^%W1PRM("MLZR") D
 .D PUT^W3HZMST(JB,"MKBL",$$GET^%W1PRM("MLZR"))
 N GL D GL
 I '$D(@GL@(JB,"HZRSD")) S @GL@(JB,"HZRSD")=""
 D TERM
 Q DLV
 ;
 ;
TERM ;
 N (JB,%ARG,%REM,DLV,MEMSHAK,OK)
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
 N (JB,%ARG,%REM,ORD,DLV,MEMSHAK,OK)
 D GL S OK=0
 I '$D(@GL@(JB)) S OK="NORD" Q
 I $D(@GL@(JB))'=11 S OK="NOFULLORD" Q
 K @$$^W3ORD(ORD)@(ORD)
 M @$$^W3ORD(ORD)@(ORD)=@GL@(JB) ; --- ^TMPORD --> ^W3ORD
 ;
 S MSD=$G(@GL@(JB,"MSD"))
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
 ;
 I $$DLVWEB^W4DLVCSR,$$GETP^%W1PRM("MRKTO") D
 .S MSD=$$GETP^%W1PRM("MRKTO")
 .N MSDPRT S MSDPRT=$$MSDPRT(ORD)
 .I MSDPRT S MSD=MSDPRT
 .D KILL^%W1PRM("MRKTO")
 ;
 D SETMSD(ORD,MSD)
 ;
 I $P($G(DLV),";",5) D
 .S @$$^W3ORD(ORD)@(ORD,"SNIF")=$P($G(DLV),";",5)
 ;
 N MKBL S MKBL=$$GETP^%W1PRM("MLZR")
 ;
 I $$DLVWEB^W4DLVCSR,MKBL D
 .S @$$^W3ORD(ORD)@(ORD,"MKBL")=MKBL
 .S @$$^W3ORD(ORD)@(ORD,"MKBN")=$$^W4NAME(MKBL)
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
 D ^%S2GLSV($$^W3ORD_"("_ORD_")",$$^W3FGIB(MSD))
 ;
 M @$$^W3ORDGIB@(ORD)=@$$^W3ORD(ORD)@(ORD)
 ;
 D SETLINK
 ;
 I '$$^W4MM,$$SNDLATE^W3PRM(MSD)?1N.E,$P($H,",",2)\3600'<$$SNDLATE^W3PRM(MSD) D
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
 N DT,DTR S DT=$$^%L1DC($$DAT^W3HZMST(JB,GL),3)
 S DTR=$$^%L1DC($P($$DATCB^W3HZMST(JB,GL),"  "),3)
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
 D ^%S2GLSV("^["""_$$^W3MAIN_"""]W3LINKI("""_CODE_""","_MSD_","_ORD_")",$$^W3FGIB(0))
 D ^%S2GLSV("^["""_$$^W3MAIN_"""]W3LINKR("""_MSD_""","_ORD_")",$$^W3FGIB(0))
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
 D W("<table width=""100%"" id=""TblHeadMsd"" name=""TblHeadMsd"" cellspacing=""0"" style=""font-size:"_$$^W3FSZ_";color:"_$$FGHDMSD^W3CSS_""" dir="""_$$^%W1DIR_""">")
 D W("<tr>")
   D W("<td width=""5%"">&nbsp;</td>")
   D W("<td style=""font-size:"_$$^W3FSZ(18)_""">"_$$NAME^W3MSD(MSD)_"</td>")
   D W("<td>&nbsp;</td>")
   I $G(W3FAXHTM) D W("</tr><tr><td>&nbsp;</td>")
   I $L($$ADDR^W3MSD(MSD)) D W("<td style=""text-align:center"" dir="""_$$^%W1DIR_""">"_$$ADDR^W3MSD(MSD)_"</td>")
   I $G(W3FAXHTM) D W("<td width=""20%"">&nbsp;</td>")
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
 I $$^W4DLVCSR>1 Q 0
 I $$^%W1LNG="H"&$G(@$$^W4GL("P1PRM")@("CIBUS")) Q 1
 Q 0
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
 I $$^%W1LNG="H"&$G(@$$^W4GL("P1PRM")@("TENBIS")) Q 1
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
 I $$GET^%W1PRM("REST")!$$NOCASH^W3PRM Q 1
 Q 0
 ;
NOCHECK(STAM) ;
 I '$$ISCH^W3L(CODE)!$$NOCHECK^W3PRM Q 1
 Q 0
 ;
NOCRCARD(STAM) ;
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
MSDPRT(ORD) ;
 N A,N,CD,MSDPRT S N="",MSDPRT=""
 F  S N=$O(@$$^W3ORD@(ORD,N)) Q:N=""  I N D  Q:MSDPRT
 .S A=$G(^(N))
 .S CD=$P(A,"~",2) Q:'CD
 .I $G(@$$^W4GL("W4MSDPRT")@(CD)) S MSDPRT=^(CD)
 Q MSDPRT
 
 
 
 
 
 
 
 
 
 
 
 
