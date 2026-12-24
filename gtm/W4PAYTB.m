W4PAYTB(ORD,TOPAY,RCVD,COLPAY) ; [ 13.10.24 15:01 ] [ 04.07.24 11:16 ] [ 27.09.17 13:13 ] 
 N (JB,%ARG,ORD,TOPAY,RCVD,COLPAY)
 S DLM=$$DLM
 ;;D W("<br>")
  I $G(ORD)="" S ORD=$$GETP^%W1PRM("HZM")
  D W($$SPAN("BROWN",18)_$$^%W1DICT("ORDER")_" "_ORD_"</span>")
  D W($$NBSP^%L1FRM(5))
  D W($$SPAN("BLACK",12)_$$^%W1DICT("SHULHAN")_" "_$$NMB^W4HZMST(ORD)_"</span>")
 D W("<br><br>")
  ;
  S PAID=0
  ;
  I 'TOPAY,RCVD D
  .S TOPAY=RCVD
  .I TOPAY>$$ITRA^W4HZMST(ORD) S TOPAY=$$ITRA^W4HZMST(ORD)
  ;
  S ITRA=RCVD-PAID
  D W($$SPAN("BROWN",18)_$$^%W1DICT("TOPAY")_" : "_TOPAY_"</span>") 
  D W($$NBSP^%L1FRM(10)) 
  D W($$SPAN("BROWN",18)_$$^%W1DICT("RECEIVED")_" : "_RCVD_"</span>") 
  D W($$NBSP^%L1FRM(10)) 
  D W($$SPAN("BROWN",18)_$$^%W1DICT("PAID")_" <input id=""paid"" type=""text"" size=""7"" readonly=""readonly"" value="""_$J(PAID,2,2)_""" style=""font-size:"_$$^W3FSZ(16)_"""></span>") 
  I RCVD>TOPAY D
  .D W($$NBSP^%L1FRM(10)) 
  .D W($$SPAN("BROWN",18)_$$^%W1DICT("TIP")_" <input id=""tip"" type=""text"" size=""7"" readonly=""readonly"" value="""_$J(RCVD-TOPAY,2,2)_""" style=""font-size:"_$$^W3FSZ(16)_"""></span>") 
  D W($$NBSP^%L1FRM(10)) 
  D W($$SPAN("BROWN",18)_$$^%W1DICT("ITRA")_" <input id=""itra"" type=""text"" size=""7"" readonly=""readonly"" value="""_$J(ITRA,2,2)_""" style=""font-size:"_$$^W3FSZ(16)_"""></span>") 
  D W($$NBSP^%L1FRM(10)) 
  ;
 D W("<br>")
 ;
 D W("<br><br>")
 S MAX=COLPAY+1
 I MAX>7 S MAX=7
 S TOP=$$^W4KF(120),HG=$$^W4KF(60*MAX)
 D
 .D W("<div id=""divtnb"" dir="""_$$^%W1DIR_""" style=""position:absolute;top:"_TOP_"px;height:"_$$^W4KF(HG)_"px;left:10%;width:80%;overflow:auto"">")
 . D W($$SPAN_$$^%W1DICT("TYPETNBPAYMENT")_"</span>") 
 .D W("<table id=""tbltnb"" width=""100%"" >")
 .D W("<tr>")
 .D W(" <th>"_$$^%W1DICT("NORD")_"</th>")
 .D W(" <th>"_$$^%W1DICT("TBCARD")_"</th>")
 .D W(" <th>"_$$^%W1DICT("SUM")_"</th>")
 .D W(" <th>"_$$^%W1DICT("TIP")_"</th>")
 .D W(" <th >"_$$^%W1DICT("RESULTCODE")_"</th>")
 .D W(" <th width=""20%"">"_$$^%W1DICT("RESULTMSG")_"</th>")
 .D W("</tr>")
 .S PAY=0,STIP=0
 .
 .N I F I=1:1:COLPAY D
 ..D W("<tr align=""center"">")
 .. D W("<td style=""background-color:light-grey"">"_I_"</td>")
 .. D W("<td><input type=""text"" id=""tnbid"_I_""" size="""_$$SZ(17)_""" "_$$FOCUS_" onKeyUp=""OnKeyUp(event,this)"" ></td>")
 .. I I<COLPAY D
 ... S SUM=$J(RCVD/COLPAY,2,2)
 ... S TIP=$J(RCVD-TOPAY/COLPAY,2,2)
 ... S PAY=PAY+SUM
 ... S STIP=STIP+TIP
 .. I I=COLPAY D
 ... S SUM=$J(RCVD-PAY,2,2)
 ... S TIP=$J(RCVD-TOPAY-STIP,2,2)
 .. D W("<td><input type=""text"" id=""tnbsum"_I_""" size="""_$$SZ(7)_""" maxlength=""9"" value="""_SUM_""" "_$$READONLY_" ></td>")
 .. D W("<td><input type=""text"" id=""tnbtip"_I_""" size="""_$$SZ(7)_""" maxlength=""9"" value="""_TIP_""" "_$$READONLY_" ></td>")
 .. D W("<td><input type=""text"" id=""tnbres"_I_""" size="""_$$SZ(3)_""" value="""" "_$$READONLY(1)_" ></td>")
 .. D W("<td id=""tnbmsg"_I_""">&nbsp;</td>")
 ..D W("</tr>")
 .D W("</table>")
 .D W("</div>")
 ;
 S TOP=TOP+HG+$$^W4KF(50)
 D W("<div id=""divbut1"" dir=""LTR"" style=""position:absolute;top:"_TOP_"px;height:60px;left:10%;width:80%"">")
 ;;S %ARG("UPDOWN")=1
 D ^W4NUMKB("",19)
 D W("</div>")
 ;
 S TOP=TOP+$$^W4KF(100)
 D W("<div id=""divbut2"" dir="""_$$^%W1DIR_""" style=""position:absolute;top:"_TOP_"px;height:50px;left:35%;width:30%"">")
 D ^W4SBMBCK
 D W("</div>")
 ;
 D W("<div id=""divbut3"" dir="""_$$^%W1DIR_""" style=""visibility:hidden;position:absolute;top:"_TOP_"px;height:50px;left:35%;width:30%"">")
 D ^W4BCK
 D W("</div>")
 Q
 ;
 ;
W(TXT)
 W TXT
 Q
 ;
SPAN(COLOR,FSZ) ;
 I $G(COLOR)="" S COLOR="green"
 I $G(FSZ)="" S FSZ=14
 Q "<span style=""color:"_COLOR_";font-size:"_$$^W3FSZ(FSZ)_""">"
 ;
 ;
TNB(PRMTNB) ;
 N (JB,%ARG,PRMTNB)
 S TNB=$P(PRMTNB,"~")
 S SUM=$P(PRMTNB,"~",2)
 S TIP=$P(PRMTNB,"~",3)
 Q $$PAYTNB
 ;
 ;
PAYTNB(STAM) ;
 S HZM=$$GETP^%W1PRM("HZM")
 I 'HZM Q "NOORD;-1;Order number not defined"
 D PUT^W4TMPPAY(10,"CARDNUMBER",TNB)
 D PUT^W4TMPPAY(10,"SUM",SUM)
 D PUT^W4TMPPAY(10,"TOPAY",SUM-TIP)
 ;
 N RES,RESTB,RES1
 D PAYTB^W4PAYKB(HZM)
 S RESTB=$G(RESTB)
 S RES1="OK;"_$P(RESTB,"*")_";"_$$CLWEB^%L1FRM($$H2U^%L1FRM($P(RESTB,"*",2,200)))
 Q RES1
 ;
 ;
DLM(STAM) ;
 Q ";"
 ;
FOCUS(STAM) ;
 N A S A=" onFocus=""SetFocus(this)"" "
 S A=A_" onBlur=""this.style.backgroundColor='white'"" "
 Q A
 ;
READONLY(CENTER) ;
 N ST S ST=" readonly=""readonly"" style=""background-color:#eaeaea"
 I $G(CENTER) S ST=ST_";text-align:center"
 S ST=ST_""" "
 Q ST
 ;
SZ(SZ) ;
 I $$1024^W4WDSCR Q (SZ-1)
 Q SZ
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
