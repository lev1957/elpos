W3PAY(ORD) ; [ 11.10.26 02:31 ] [ 29.12.24 12:07 ] [ 12.05.23 06:44 ] 
 N (JB,%ARG,ORD)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S DLM=$$DLM
 ;
 I $G(ORD)="" S ORD=JB
 ;
 I $$PLC^W3PRM D
 .N TMPCA D TMPCA
 .N IND,SUM,CA S IND=$$INDCA Q:'IND
 .I $L($G(%ARG("PelecardTransactionId"))) S @TMPCA@("CA",IND,"PLCID")=%ARG("PelecardTransactionId")
 .I $L($G(%ARG("ConfirmationKey"))) S @TMPCA@("CA",IND,"PLCKEY")=%ARG("ConfirmationKey")
 .I $G(%ARG("PelecardStatusCode"))="000" D
 ..S SUM=$G(%ARG("SUM"))*.01
 ..S @TMPCA@("CA",IND,"PAID")=+SUM
 ;
 I $$NAJAX^W3PRM D
 .N TMPCA D TMPCA
 .N IND,SUM,CA S IND=$$INDCA Q:'IND
 .I $G(%ARG("replyCode"))="000" D
 ..S SUM=$G(%ARG("trans_amount")) Q:'SUM
 ..S @TMPCA@("CA",IND,"PAID")=SUM
 ;
 D W("<br>")
  S ORDSUM=$J($P($$^W4GETSUM(JB,1),";",5),2,2)
  S PAID=$$PAIDNOTIP^W3HZMST(JB)
  I $$OUTCA^W3PRM,'$D(@$$^W3ORD@(ORD)) S PAID=$$PAIDTMP
  ;
  S ITRA=ORDSUM-PAID
  D W($$SPAN("BROWN",18)_$$^%W1DICT("TOPAY")_" : "_ORDSUM_"</span>") 
  D W($$NBSP^%L1FRM(10)) 
  D W($$SPAN("BROWN",18)_$$^%W1DICT("PAID")_" <input id=""paid"" type=""text"" size=""7"" readonly=""readonly"" value="""_$J(PAID,2,2)_""" style=""font-size:"_$$^W3FSZ(16)_"""></span>") 
  D W($$NBSP^%L1FRM(10)) 
  D W($$SPAN("BROWN",18)_$$^%W1DICT("ITRA")_" <input id=""itra"" type=""text"" size=""7"" readonly=""readonly"" value="""_$J(ITRA,2,2)_""" style=""font-size:"_$$^W3FSZ(16)_"""></span>") 
  D W($$NBSP^%L1FRM(3)) 
  D W($$^%W1DICT("MOVEITRA2FIELD"))
  W $$NBSP^%L1FRM(10)
  W "<img src=""w3calc.jpg"" alt=""Calculator"" "
  W " onClick=""BOCalc('25','60')"" "
  W " style=""cursor:pointer"" />"
  ;
 D W("<br>")
 ;
 D W("<div id=""divcash""><br>")
  D W($$SPAN_$$^%W1DICT("CASH")_"</span>&nbsp;")
  D W("<input type=""text"" id=""cash"" "_$$READONLY_" size=""7"" maxlength=""9"" onClick=""this.select()"" onkeyup=""OnKeyUp(this,event)"" value="""_$$GETCASH()_""">")
 D W("</div>")
 ;
 D W("<br><br>")
 S TOP=$$^W4KF(120),HG=$$^W4KF(120)
 D
 .D W("<div id=""divca"" dir="""_$$^%W1DIR_""" style=""position:absolute;top:"_TOP_"px;height:"_$$^W4KF(HG)_"px;left:5%;width:90%;overflow:auto"">")
 . D W($$SPAN_$$^%W1DICT("TYPECCPAYMENT")_"</span>") 
 .D W("<table id=""tblca"">")
 .D W("<tr>")
 .D W(" <th>"_$$^%W1DICT("NORD")_"</th>")
 .I '$$OUTCA^W3PRM D
 ..D W(" <th>"_$$^%W1DICT("CREDITCARDNUMBER")_"</th>")
 ..D W(" <th>"_$$^%W1DICT("UNTILMMYY")_"</th>")
 ..D W(" <th> CVV </th>")
 ..D W(" <th>"_$$^%W1DICT("IDNUMBER")_"</th>")
 .D W(" <th>"_$$^%W1DICT("SUM")_"</th>")
 .D W(" <th>"_$$^%W1DICT("TIP")_"</th>")
 .
 .I $$OUTCA^W3PRM D
 ..D W(" <th>"_$$^%W1DICT("PAID")_"</th>")
 ..D W(" <th>"_$$^%W1DICT("PAY")_"</th>")
 ..D W(" <th>"_$$^%W1DICT("STATUS")_"</th>")
 .
 .D W("</tr>")
 .
 .N I F I=1:1:15 D
 ..D W("<tr>")
 .. D W("<td style=""background-color:light-grey"">"_I_"</td>")
 .. I '$$OUTCA^W3PRM D
 ... D W("<td><input type=""text"" "_$$READONLY_" id=""caid"_I_""" size=""19"" maxlength=""19"" value="""_$$GETCAID(I)_"""></td>")
 ... D W("<td>") D SELMMYY(I) D W("</td>")
 ... D W("<td><input type=""text"" "_$$READONLY_" id=""cacvv"_I_""" size=""3"" maxlength=""3"" value="""_$P($$CREDCVV2^W3HZMST(ORD),DLM,I)_"""></td>")
 ... D W("<td><input type=""text"" "_$$READONLY_" id=""catz"_I_""" size=""9"" maxlength=""9"" value="""_$P($$CREDTZ^W3HZMST(ORD),DLM,I)_"""></td>")
 ..
 .. S SUM=$P($$CREDSUM^W3HZMST(ORD),DLM,I)
 .. S TIP=0
 .. I SUM[":" S TIP=$P(SUM,":",2),SUM=+SUM
 ..
 .. I '$D(@$$^W3ORD@(ORD)),$$OUTCA^W3PRM D
 ... S SUM=$$GETCA2PAY(I)
 ... S TIP=$$GETCATIP(I)
 ..
 .. D W("<td><input type=""text"" "_$$READONLY_" id=""casum"_I_""" size=""7"" maxlength=""9"" value="""_SUM_""" onClick=""this.select()"" onkeyup=""OnKeyUp(this,event,'caid"_I_"')"" ></td>")
 .. D W("<td><input type=""text"" "_$$READONLY_" id=""catip"_I_""" size=""7"" maxlength=""9"" value="""_TIP_""" onClick=""this.select()"" onkeyup=""OnKeyUp(this,event,'caid"_I_"','1')""></td>")
 ..
 .. I $$OUTCA^W3PRM D
 ... N PAID S PAID=$$GETCAPAID(I)
 ... D W("<td><input type=""text"" id=""capaid"_I_""" readonly=""readonly"" size=""7"" maxlength=""9"" value="""_PAID_""" ></td>")
 ...
 ...D
 ....I $D(@$$^W3ORD@(ORD)) D  Q
 ..... D W("<td>&nbsp;</td>")
 .... I 'PAID D  Q
 ..... D W("<td><input type=""button"" id=""btnpaid"_I_""" value="""_$$^%W1DICT("PAY")_""" onClick=""PayOutCA('"_I_"')""></td>")
 .... I PAID D  Q
 ..... I $$PLC^W3PRM D W("<td>&nbsp;</td>") Q 
 ..... D W("<td><input type=""button"" style=""color:red"" id=""btncnc"_I_""" value="""_$$^%W1DICT("CANCEL")_""" onClick=""CancelOutCA('"_$$REFNUM(I)_"',"_SUM_")""></td>")
 ...
 ... N ST,STAT,STAT0,STAT1 S STAT=$$GETCASTAT(I)
 ... S STAT0=$P(STAT,"~"),STAT1=$$H2U^%L1FRM($P(STAT,"~",2))
 ... I STAT0="000" S ST="<span style=""color:green;font-weight:bold;text-align:center"">OK</span>"
 ... E  S ST="<span style=""color:red;font-weight:bold"">"_STAT0_" "_STAT1_"</span>"
 ... D W("<td id=""stat"_I_""">"_ST_"</td>")
 ..D W("</tr>")
 .D W("</table>")
 .D W("</div>")
 ;
 D W("<br><br>")
 S TOP=TOP+HG+$$^W4KF(50)
 S HG=$$^W4KF(120)
 D  ;
 .D W("<div id=""divtnb"" dir="""_$$^%W1DIR_""" style=""position:absolute;top:"_TOP_"px;height:"_HG_"px;left:20%;width:60%;overflow:auto"">")
 .D W($$SPAN_$$^%W1DICT("TYPETNBPAYMENT")_"</span>") 
 .D W("<table id=""tbltnb"" >")
 .D W("<tr>")
 .D W(" <th>"_$$^%W1DICT("NORD")_"</th>")
 .;;D W(" <th>"_$$^%W1DICT("COMPANYNUMBER")_"</th>")
 .D W(" <th>"_$$^%W1DICT("CARDNUMBER")_"</th>")
 .D W(" <th>"_$$^%W1DICT("SUM")_"</th>")
 .D W(" <th>"_$$^%W1DICT("TIP")_"</th>")
 .D W("</tr>")
 .
 .N I F I=1:1:10 D
 ..D W("<tr>")
 .. D W("<td style=""background-color:light:grey"">"_I_"</td>")
 .. D W("<td><input type=""text"" "_$$READONLY_" id=""tnbcard"_I_""" size=""15"" maxlength=""30"" value="""_$$GETTNBCARD(I)_"""></td>")
 .. S SUM=$$GETTNBPAY(I)
 .. D W("<td><input type=""text"" "_$$READONLY_" id=""tnbsum"_I_""" size=""7"" maxlength=""9"" value="""_$J($P(SUM,":"),2,2)_""" onClick=""this.select()"" onkeyup=""OnKeyUp(this,event,'tnbcard"_I_"')""></td>")
 .. D W("<td><input type=""text"" "_$$READONLY_" id=""tnbtip"_I_""" size=""7"" maxlength=""9"" value="""_$J($P(SUM,":",2),2,2)_""" onClick=""this.select()"" onkeyup=""OnKeyUp(this,event,'tnbcard"_I_"','1')""></td>")
 ..D W("</tr>")
 .D W("</table>")
 .D W("</div>")
 ;
 D W("<br><br>")
 ;
 S TOP=TOP+HG+$$^W4KF(50)
 S HG=$$^W4KF(120)
 D  ;
 .D W("<div id=""divcib"" dir="""_$$^%W1DIR_""" style=""position:absolute;top:"_TOP_"px;height:"_HG_"px;left:20%;width:60%;overflow:auto"">")
 .D W($$SPAN_$$^%W1DICT("TYPECIBPAYMENT")_"</span>") 
 .D W("<table id=""tblcib"" >")
 .D W("<tr>")
 .D W(" <th>"_$$^%W1DICT("NORD")_"</th>")
 .D W(" <th>"_$$^%W1DICT("CARDNUMBER")_"</th>")
 .D W(" <th>"_$$^%W1DICT("SUM")_"</th>")
 .D W(" <th>"_$$^%W1DICT("TIP")_"</th>")
 .D W("</tr>")
 .
 .N I F I=1:1:10 D
 ..D W("<tr>")
 .. D W("<td style=""background-color:light:grey"">"_I_"</td>")
 .. D W("<td><input type=""text"" "_$$READONLY_" id=""cibcard"_I_""" size=""15"" maxlength=""30"" value="""_$$GETCIBCARD(I)_""">")
 .. S SUM=$$GETCIBPAY(I)
 .. D W("<td><input type=""text"" "_$$READONLY_" id=""cibsum"_I_""" size=""7"" maxlength=""9"" value="""_$J($P(SUM,":"),2,2)_""" onClick=""this.select()"" onkeyup=""OnKeyUp(this,event,'cibcard"_I_"')""></td>")
 .. D W("<td><input type=""text"" "_$$READONLY_" id=""cibtip"_I_""" size=""7"" maxlength=""9"" value="""_$J($P(SUM,":",2),2,2)_""" onClick=""this.select()"" onkeyup=""OnKeyUp(this,event,'cibcard"_I_"','1')""></td>")
 ..D W("</tr>")
 .D W("</table>")
 .D W("</div>")
 ;
 D W("<br>")
 
 S TOP=TOP+HG+$$^W4KF(30)
 D W("<div id=""divbut"" dir="""_$$^%W1DIR_""" style=""position:absolute;top:"_TOP_"px;height:"_HG_"px;left:35%;width:30%"">")
 I '$D(@$$^W3ORD@(ORD)) D ^W4SBMBCK
 I $D(@$$^W3ORD@(ORD)) D ^W4BCK
 D W("</div>")
 Q
 ;
 ;
W(TXT)
 W TXT
 Q
 ;
CA(STAM) ;
 I $$MKRZAR Q 0
 I CODTS=3 Q 1
 Q 0
 ;
 ;
CIBUS(STAM) ;
 I $$MKRZAR Q 0
 I CODTS=5 Q 1
 Q 0
 ;
TENBIS(STAM) ;
 I $$MKRZAR Q 0
 I CODTS=7 Q 1
 Q 0
 ;
SELMMYY(I) ;
 S DLM=$$DLM
 D W("<select id=""mmid"_I_""" ")
 I $D(W5ORDVW) W " disabled=""disabled"" "
 D W(">")
 N K F K=1:1:12 D
 .N VL S VL=$E($P($$CREDMMYY^W3HZMST(ORD),DLM,I),1,2)
 .D W("<option value="""_$TR($J(K,2)," ",0)_""" "_$S(K=+VL:"selected=""selected"" ",1:"")_">"_$TR($J(K,2)," ",0)_"</option>")
 D W("</select>&nbsp;")
 ;
 N YY S YY=$ZD($H,"YY")
 D W("<select id=""yyid"_I_""" ")
 I $D(W5ORDVW) W " disabled=""disabled"" "
 D W(" >")
 F K=1:1:10 D
 .N VL S VL=$E($P($$CREDMMYY^W3HZMST(ORD),DLM,I),3,4)
 .D W("<option value="""_(2000+YY+K-1)_""""_$S(+VL=(YY+K-1):" selected=""selected""",1:"")_" >"_(2000+YY+K-1)_"</option>")
 D W("</select>")
 Q
 ;
MKRZAR(STAM) ;
 Q $$MKRZAR^W3ORDVW
 ;
SPAN(COLOR,FSZ) ;
 I $G(COLOR)="" S COLOR="green"
 I $G(FSZ)="" S FSZ=14
 Q "<span style=""color:"_COLOR_";font-size:"_$$^W3FSZ(FSZ)_""">"
 ;
 ;
SETCA(PRM) ;
 N (JB,%ARG,PRM)
 ;
 I $$OUTCA^W3PRM D  Q 1
 .N TMPCA D TMPCA
 .S (CREDCARD,CREDSUM)=""
 .N N S N="" F  S N=$O(@TMPCA@("CA",N)) Q:N=""  D
 ..S CREDCARD=CREDCARD_$G(@TMPCA@("CA",N,"CAID"))_"^"
 ..S CREDSUM=CREDSUM_$G(@TMPCA@("CA",N,"PAID"))_":"_$G(@TMPCA@("CA",N,"TIP"))_";"
 .
 .S CREDCARD=$E(CREDCARD,1,$L(CREDCARD)-1)
 .D PUT^W3HZMST(JB,"CREDCARD",CREDCARD)
 .S CREDSUM=$E(CREDSUM,1,$L(CREDSUM)-1)
 .D PUT^W3HZMST(JB,"CREDSUM",CREDSUM)
 ;
 S CA=$P(PRM,"~")
 S MM=$P(PRM,"~",2)
 S YY=$P(PRM,"~",3)
 S CVV=$P(PRM,"~",4)
 S TZ=$P(PRM,"~",5)
 S SUM=$P(PRM,"~",6)
 ;
 S DLM=$$DLM
 S CAENCR=""
 F J=1:1:$L(CA,DLM) S CAENCR=CAENCR_$$^W3ENCR(JB_";"_$P(CA,DLM,J))_"^"
 D PUT^W3HZMST(JB,"CREDCARD",$E(CAENCR,1,$L(CAENCR)-1))
 D PUT^W3HZMST(JB,"CREDCVV2",CVV)
 ;
 S TZENCR=""
 F J=1:1:$L(TZ,DLM) S TZENCR=TZENCR_$$^W3ENCR(JB_";"_$P(TZ,DLM,J))_"^"
 D PUT^W3HZMST(JB,"CREDTZ",$E(TZENCR,1,$L(TZENCR)-1))
 D PUT^W3HZMST(JB,"CREDSUM",SUM)
 ;
 S MMYY=""
 F I=1:1:$L(YY,DLM) D
 .N YY1 S YY1=$P(YY,DLM,I) I $L(YY1)=4 S YY1=$E(YY1,3,4)
 .I $L(YY1)<2 S YY1="0"_YY1
 .S MMYY=MMYY_$TR($J($P(MM,DLM,I),2)," ",0)_YY1_DLM
 S MMYY=$E(MMYY,1,$L(MMYY)-1)
 D PUT^W3HZMST(JB,"CREDMMYY",MMYY)
 Q 1
 ;
 ;
SETCASH(CASH)
 D PUT^W3HZMST(JB,"CASH",CASH)
 Q 1
 ; 
SETTNB(PRM) ;
 N (JB,%ARG,PRM)
 S DLM=$$DLM
 S CARD=$P(PRM,"~")
 S SUM=$P(PRM,"~",2)
 S CARDENCR=""
 F J=1:1:$L(CARD,DLM) S CARDENCR=CARDENCR_$$^W3ENCR(JB_";"_$P(CARD,DLM,J))_"^"
 D PUT^W3HZMST(JB,"TNBCARD",$E(CARDENCR,1,$L(CARDENCR)-1))
 D PUT^W3HZMST(JB,"TNBPAY",SUM)
 Q 1
 ;
SETCIB(PRM) ;
 N (JB,%ARG,PRM)
 S DLM=$$DLM
 S CARD=$P(PRM,"~")
 S SUM=$P(PRM,"~",2)
 S CARDENCR=""
 F J=1:1:$L(CARD,DLM) S CARDENCR=CARDENCR_$$^W3ENCR(JB_";"_$P(CARD,DLM,J))_"^"
 D PUT^W3HZMST(JB,"CIBCARD",$E(CARDENCR,1,$L(CARDENCR)-1))
 D PUT^W3HZMST(JB,"CIBPAY",SUM)
 Q 1
 ;
DLM(STAM) ;
 Q ";"
 ;
CAOUT() ;
 N VC S VC=$G(%ARG("paymentDisplay"))
 I $E(VC)="I" Q 1
 I $E(VC)="V" Q 2
 I $E(VC)="D" Q 3
 I $E(VC)="A" Q 4
 I $E(VC)="J" Q 5
 I $E(VC)="L" Q 6
 Q ""
 ;
GETCASH() ;
 N TMPCA D TMPCA
 I '$$OUTCA^W3PRM!$D(@$$^W3ORD@(ORD)) Q $$CASH^W3HZMST(ORD)
 I $$OUTCA^W3PRM Q $G(@TMPCA@("CASH"))
 Q ""
 ;
GETCAID(I)
 I '$$OUTCA^W3PRM Q $P($$CREDCARD^W3HZMST(ORD),$$DLM,I)
 Q ""
 ;
 ;
GETCA2PAY(I) ;
 N SUM
 I $D(@$$^W3ORD@(ORD))!'$$OUTCA^W3PRM D  Q SUM
 .S SUM=$P($$CREDSUM^W3HZMST(ORD),$$DLM,I)
 .I SUM S SUM=$J(SUM,2,2)
 ;
 N SUM,TMPCA S SUM=0
 D TMPCA
 S SUM=$G(@TMPCA@("CA",I,"2PAY"))
 Q SUM
 ;
 ;
GETCATIP(I) ;
 N SUM
 I $D(@$$^W3ORD@(ORD))!'$$OUTCA^W3PRM D  Q SUM
 .S SUM=$P($P($$CREDSUM^W3HZMST(ORD),$$DLM,I),":",2)
 .I SUM S SUM=$J(SUM,2,2)
 ;
 N SUM,TMPCA S SUM=0
 D TMPCA
 S SUM=$G(@TMPCA@("CA",I,"TIP"))
 Q SUM
 ;
 ;
GETCAPAID(I) ;
 N SUM,TMPCA S SUM=0
 N IND S IND=$$INDCA
 D TMPCA
 ;
 I $D(@$$^W3ORD@(ORD))!'$$OUTCA^W3PRM D  Q SUM
 .S SUM=$P($$CREDSUM^W3HZMST(ORD),$$DLM,I)
 .I SUM S SUM=$J(SUM,2,2)
 ;
 D
 .I IND,I=IND&($G(%ARG("replyCode"))="000") D  Q
 ..S SUM=$G(%ARG("trans_amount"))
 ..S @TMPCA@("CA",IND,"PAID")=SUM
 .
 .S SUM=$G(@TMPCA@("CA",I,"PAID"))
 ;
 Q SUM
 ;
 ; 
GETCASTAT(I) ; 
 N STAT,STAT1,TMPCA
 N SUM S SUM=0
 N IND S IND=$$INDCA
 D TMPCA
 ;
 I $D(@$$^W3ORD@(ORD)) Q "000 OK"
 I '$$OUTCA^W3PRM Q ""
 ;
 D
 .I IND,I=IND D  Q
 ..I $$NAJAX^W3PRM D
 ...S STAT=$G(%ARG("replyCode"))
 ...S STAT1=$G(%ARG("replyDesc"))
 ..
 ..I $$PLC^W3PRM D
 ...S STAT=$G(%ARG("PelecardStatusCode"))
 ...S STAT1=$$STAT1(STAT)
 ..
 ..S @$$^W4MAIN("TMPCA")@("CA",I,"STAT")=STAT
 ..S @$$^W4MAIN("TMPCA")@("CA",I,"STAT1")=STAT1
 .
 .S STAT=$G(@TMPCA@("CA",I,"STAT"))
 .S STAT1=$G(@TMPCA@("CA",I,"STAT1"))
 ;
 Q STAT_"~"_STAT1
 ;
 ;
STAT1(STAT)
 N STAT1 S STAT1=""
 I '$G(STAT) Q ""
 I $$PLC^W3PRM S STAT1=$G(^|$$^W3MAIN|W3PLCER(STAT))
 Q STAT1
 ;
GETTNBCARD(I) ;
 I '$$OUTCA^W3PRM!$D(@$$^W3ORD@(ORD)) Q $P($$TNBCARD^W3HZMST(ORD),$$DLM,I)
 ;
 N TMPCA D TMPCA
 Q $P($P($G(@TMPCA@("TNB")),";",I),"^")
 ;
 ;
GETCIBCARD(I) ;
 I '$$OUTCA^W3PRM!$D(@$$^W3ORD@(ORD)) Q $P($$CIBCARD^W3HZMST(ORD),$$DLM,I)
 ;
 N TMPCA D TMPCA
 Q $P($P($G(@TMPCA@("CIB")),";",I),"^")
 ;
 ;
GETTNBPAY(I) ;
 I '$$OUTCA^W3PRM!$D(@$$^W3ORD@(ORD)) Q $P($$TNBPAY^W3HZMST(ORD),$$DLM,I)
 N TMPCA D TMPCA
 Q $P($P($G(@TMPCA@("TNB")),";",I),"^",2)
 ;
 ;
GETCIBPAY(I) ;
 I '$$OUTCA^W3PRM!$D(@$$^W3ORD@(ORD)) Q $P($$CIBPAY^W3HZMST(ORD),$$DLM,I)
 N TMPCA D TMPCA
 Q $P($P($G(@TMPCA@("CIB")),";",I),"^",2)
 ;
 ;
NOMCAOUT(PRM) ;
 N TMPCA D TMPCA
 I $E(PRM,1,5)="w3pay" S PRM=$$^W4PRMSRV(PRM)
 N IND,SUM,TIP
 N PRM1 S PRM1=$P(PRM,"~")
 S IND=$P(PRM1,";")
 S SUM=$P(PRM1,";",2)
 S TIP=$P(PRM1,";",3)
 ;
 N PRM2 S PRM2=$P(PRM,"~",2)
 N CASH S CASH=PRM2
 S @TMPCA@("CASH")=CASH
 ;
 N PRM3 S PRM3=$P(PRM,"~",3)
 N TNB S TNB=PRM3
 S @TMPCA@("TNB")=TNB
 ;
 N PRM4 S PRM4=$P(PRM,"~",4)
 N CIB S CIB=PRM4
 S @TMPCA@("CIB")=CIB
 ;
 K @TMPCA@("CA",IND)
 ;
 S @TMPCA@("CA",IND,"TIP")=TIP
 
 I 'IND Q "WRONGINDEX"
 I 'SUM Q "WRONGSUM"
 ;
 D PUT^%W1PRM("INDCAOUT",IND)
 N TMPCA D TMPCA
 S @TMPCA@("CASH")=CASH
 S @TMPCA@("CA",IND,"2PAY")=SUM
 S @TMPCA@("CA",IND,"TIP")=TIP
 N ID S ID=JB_"_"_$TR($H,",","")_"_"_IND
 S @TMPCA@("CA",IND,"ID")=ID
 ; 
 Q ID
 ;
 ;
INIT ; 
 N TMPCA D TMPCA
 K @TMPCA 
 D KILL^%W1PRM("INDCAOUT")
 Q 
 ;
TMPCA ; 
 S TMPCA=$$^W4MAIN("TMPCA") 
 Q 
 ;
PAIDTMP()
 N TMPCA D TMPCA
 N SUM S SUM=0
 S SUM=SUM+$G(@TMPCA@("CASH"))
 N TNB S TNB=$G(@TMPCA@("TNB"))
 N J F J=1:1:$L(TNB,";") D
 .N SUM1 S SUM1=$P($P(TNB,";",J),"^",2)
 .S SUM=SUM+SUM1-$P(SUM1,":",2)
 N CIB S CIB=$G(@TMPCA@("CIB"))
 N J F J=1:1:$L(CIB,";") D
 .N SUM1 S SUM1=$P($P(CIB,";",J),"^",2)
 .S SUM=SUM+SUM1-$P(SUM1,":",2)
 ;
 S SUM=SUM+$$PAIDCA
 Q SUM
 ;
 ;
PAIDCA() ; 
 N TMPCA,SUM D TMPCA
 S SUM=0
 N I S I="" F  S I=$O(@TMPCA@("CA",I)) Q:I=""  I I D
 .S SUM=SUM+$G(^(I,"PAID"))-$G(^("TIP"))
 Q SUM 
 ;
INDCA() 
 I $G(%ARG("IND")) Q %ARG("IND")
 Q +$$GETP^%W1PRM("INDCAOUT") 
 ;
READONLY() ; 
 I $D(@$$^W3ORD@(ORD)) Q "readonly=""readonly"" "
 Q ""  
 ;
REFNUM(I) ;
 N TMPCA D TMPCA
 Q $G(@TMPCA@("CA",I,"ID"))
 ;
GETURLPLC(PRM) ; 
 N (JB,%ARG,%REM,PRM)
 N MSDR S MSDR=$$GETP^%W1PRM("MSDR")
 I 'MSDR Q "NOMSDR" 
 N MSD S MSD=$$GETP^%W1PRM("MSD")
 I 'MSD Q "NOREST" 
 ;
 S TERM=$$PLCTERM(MSDR,MSD) I TERM'?1N.N Q "NOOUTTERM"
 S USR=$$PLCUSR(MSDR,MSD) I USR?.P Q "NOOUTUSR"
 S PSW=$$PLCPSW(MSDR,MSD) I PSW?.P Q "NOOUTPSW"
 ;
 D TMPCA
 ;
 S ID=$$NOMCAOUT(PRM)
 I ID="WRONGINDEX" Q "NOPLCIND"
 I ID="WRONGSUM" Q "NOPLCSUM"
 ;
 S IND=$$GETP^%W1PRM("INDCAOUT") I 'IND Q "NOOUTIND"
 S SUM=$G(@TMPCA@("CA",IND,"2PAY")) I 'SUM Q "NOOUTSUM"
 ;
 S SUM=$P(SUM*100,".")
 ;
 S FL="/tmp/PLC"_JB_"_"_IND
 O FL:(REWIND:NEWVERSION)
 U FL 
 W "{",!
  W $$RKV("terminal",TERM),!
  W $$RKV("user",USR),!
  W $$RKV("password",PSW),!
  W $$RKV("ActionType","J4"),!
  W $$RKV("Currency",1),!
  W $$RKV("Total",SUM),!
  W $$RKV("CancelURL",$$SITE^W3MAIN_"/mumps-examples/jsp/w3pay.jsp?JB="_JB_"&ORD="_JB_"&IND="_IND_"&CANCEL=1"),!
  W $$RKV("ErrorURL",$$SITE^W3MAIN_"/mummps-examples/jsp/w3pay.jsp?JB="_JB_"&ORD="_JB_"&IND="_IND),!
  W $$RKV("GoodURL",$$SITE^W3MAIN_"/mumps-examples/jsp/w3pay.jsp?JB="_JB_"&ORD="_JB_"&IND="_IND_"&SUM="_SUM),!
  W $$RKV("PlaceholderCaptions","False"),!
  W $$RKV("ShowBrandLogo","False"),!
  ;;W $$RKV("FeedbackOnTop","True"),!
  W $$RKV("TakeIshurPopUp","False"),!
  W """SupportedCards"": {",!
   W $$RKV("Amex","True"),!
   W $$RKV("Diners","True"),!
   W $$RKV("Isra","True"),!
   W $$RKV("Master","True"),!
   W """Visa"" : ""True"" ",!
  W "}",!
 W "}",!
 C FL
 ;
 S FLOU="/tmp/PLCOU"_JB_"_"_IND
 S URL="https://gateway20.pelecard.biz/PaymentGW/init"
 S CMD="curl -s -m 35 -H ""content-type:application/json"" -d@"_FL_" '"_URL_"' -o "_FLOU
 ZSY CMD
 ;
 N H S H=+$H
 N SH S SH=$O(^|$$^W3MAIN|W3PLCPR(H,99999),-1)+1
 S ^|$$^W3MAIN|W3PLCPR(H,SH,"CMD")=CMD
 S ^|$$^W3MAIN|W3PLCPR(H,SH,"ZSY")=$ZSY
 ;
 I '$$EXIST^%L1ZOS(FLOU) Q "NOPLCFLOU"
 ;
 O FLOU:(REWIND:READONLY)
 S ST=""
 U FLOU
  R ST
 C FLOU
 ;
 S ERR=$$GETVL(ST,"ErrCode")
 I ERR>0 Q "ERROR "_ERR
 ;
 S CAURL=$$GETVL(ST,"URL")
 S CAID=$P($P(ST,"transactionId=",2),",")
 I $E(CAID,$L(CAID))="""" S CAID=$P(CAID,"""")
 S CAKEY=$$GETVL(ST,"ConfirmationKey")
 ;
 S @TMPCA@("CA",IND,"ST")=$E(ST,1,800)
 S @TMPCA@("CA",IND,"URL")=CAURL
 S @TMPCA@("CA",IND,"CAID")=CAID
 S @TMPCA@("CA",IND,"KEY")=CAKEY
 Q CAURL 
 ;
 ;
GETVL(ST,NM)
 N ST1 S ST1=$P(ST,""""_NM_""":",2)
 S ST1=$P(ST1,",") 
 I $E(ST1)="""" S ST1=$P(ST1,"""",2)
 Q ST1
 ;
PLCTERM(MSDR,MSD) ; 
 Q $P($G(^|$$^W3MAIN|W3PLCPRM(MSDR,MSD)),"\")
 ; 
PLCUSR(MSDR,MSD) ; 
 Q $P($G(^|$$^W3MAIN|W3PLCPRM(MSDR,MSD)),"\",2)
 ; 
PLCPSW(MSDR,MSD) ; 
 Q $P($G(^|$$^W3MAIN|W3PLCPRM(MSDR,MSD)),"\",3)
 ; 
RKV(NM,VL) ; 
 Q """"_NM_""": """_VL_""" ," 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
