W4PAYM(ORD,TOPAY,RCVD,COLPAY) ; [ 11.11.25 17:01 ] [ 25.08.25 08:44 ] [ 06.10.24 10:35 ] 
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
  D W($$SPAN("BROWN",18)_$$^%W1DICT("PAID")_" <input id=""paid"" type=""text"" size=""7"" "_$$NOVV_" value="""_$J(PAID,2,2)_""" style=""font-size:"_$$^W3FSZ(16)_"""></span>") 
  I RCVD>TOPAY D
  .D W($$NBSP^%L1FRM(10)) 
  .D W($$SPAN("BROWN",18)_$$^%W1DICT("TIP")_" <input id=""tip"" type=""text"" size=""7"" "_$$NOVV_" value="""_$J(RCVD-TOPAY,2,2)_""" style=""font-size:"_$$^W3FSZ(16)_"""></span>") 
  D W($$NBSP^%L1FRM(10)) 
  D W($$SPAN("BROWN",18)_$$^%W1DICT("ITRA")_" <input id=""itra"" type=""text"" size=""7"" "_$$NOVV_" value="""_$J(ITRA,2,2)_""" style=""font-size:"_$$^W3FSZ(16)_"""></span>") 
  D W($$NBSP^%L1FRM(10)) 
  ;
 D W("<br>")
 ;
 D W("<br><br>")
 S MAX=COLPAY+1
 I MAX>7 S MAX=7
 S TOP=$$^W4KF(120),HG=$$^W4KF(80*MAX)
 I '$$EMV S HG=HG*2
 D
 .D W("<div id=""divca"" dir="""_$$^%W1DIR_""" style=""position:absolute;top:"_TOP_"px;height:"_$$^W4KF(HG)_"px;left:0%;width:100%;overflow:auto"">")
 . D W($$SPAN_$$^%W1DICT("TYPECCPAYMENT")_"</span>") 
 .D W("<table id=""tblca"" width=""100%"" >")
 .D W("<tr>")
 .D W(" <th>"_$$^%W1DICT("NORD")_"</th>")
 .D W(" <th>"_$$^%W1DICT("CREDITCARDNUMBER")_"</th>")
 .I '$$EMV D
 ..D W(" <th>"_$$^%W1DICT("UNTILMMYY")_"</th>")
 ..D W(" <th> CVV </th>")
 .
 .D W(" <th>"_$$^%W1DICT("IDNUMBER")_"</th>")
 .D W(" <th>"_$$^%W1DICT("SUM")_"</th>")
 .D W(" <th>"_$$^%W1DICT("TIP")_"</th>")
 .D W(" <th>"_$$^%W1DICT("AUTHORITY")_"</th>")
 .D W(" <th >"_$$^%W1DICT("RESULTCODE")_"</th>")
 .D W(" <th width=""20%"">"_$$^%W1DICT("RESULTMSG")_"</th>")
 .D W("</tr>")
 .
 .S PAY=0,STIP=0
 .
 .N I F I=1:1:COLPAY D
 ..D W("<tr align=""center"">")
 .. D W("<td style=""background-color:light-grey"">"_I_"</td>")
 .. N VL S VL=""
 ..
 .. I $$EMV S VL="value="""_$$^%W1DICT("ENTERCRCARD2EMV")_""" "_$$NOVV
 .. D W("<td><input type=""text"" id=""caid"_I_""" size="""_$$SZ(25)_""" "_$$FOCUS_" "_VL_" onKeyUp=""OnKeyUp(event,this)"" onChange=""TestCA('"_I_"')""></td>")
 ..
 .. I '$$EMV D
 ... D W("<td dir=""LTR"" >") D SELMMYY(I) D W("</td>")
 ... D W("<td><input type=""text"" style=""text-align:center"" id=""cacvv"_I_""" size="""_$$SZ(3)_""" maxlength=""3"" "_$$FOCUS_"></td>")
 ..
 .. D W("<td><input type=""text"" style=""text-align:center"" id=""catz"_I_""" size="""_$$SZ(8)_""" maxlength=""9"" "_$$FOCUS_" ></td>")
 .. I I<COLPAY D
 ... S SUM=$J(RCVD/COLPAY,2,2)
 ... S TIP=$J(RCVD-TOPAY/COLPAY,2,2)
 ... S PAY=PAY+SUM
 ... S STIP=STIP+TIP
 .. I I=COLPAY D
 ... S SUM=$J(RCVD-PAY,2,2)
 ... S TIP=$J(RCVD-TOPAY-STIP,2,2)
 .. D W("<td><input type=""text"" id=""casum"_I_""" size="""_$$SZ(7)_""" maxlength=""9"" value="""_SUM_""" "_$$READONLY_" ></td>")
 .. D W("<td><input type=""text"" id=""catip"_I_""" size="""_$$SZ(7)_""" maxlength=""9"" value="""_TIP_""" "_$$READONLY_" ></td>")
 .. D W("<td><input type=""text"" id=""asm"_I_""" size="""_$$SZ(6)_""" maxlength=""9"" "_$$READONLY(1)_" ></td>")
 .. D W("<td><input type=""text"" id=""cares"_I_""" size="""_$$SZ(3)_""" value="""" "_$$READONLY(1)_" ></td>")
 .. D W("<td id=""res"_I_""" style=""font-weight:bold"">&nbsp;</td>")
 ..D W("</tr>")
 .D W("</table>")
 .D W("</div>")
 ;
 S TOP=TOP+HG ;;+$$^W4KF(50) ; ***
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
CA(STAM) ;
 I CODTS=3 Q 1
 Q 0
 ;
 ;
SELMMYY(I) ;
 S DLM=$$DLM
 D W("<select id=""mmid"_I_""" ")
 D W(">")
 N K F K=1:1:12 D
 .D W("<option value="""_$TR($J(K,2)," ",0)_""" >"_$TR($J(K,2)," ",0)_"</option>")
 ;
 D W("</select>&nbsp;")
 ;
 N YY S YY=$ZD($H,"YY")
 D W("<select id=""yyid"_I_""" ")
 D W(" >")
 F K=1:1:10 D
 .D W("<option value="""_(2000+YY+K-1)_""" ")
 .I K=2 D W("selected=""selected"" ")
 .D W(">"_(YY+K-1)_"</option>")
 D W("</select>")
 Q
 ;
SPAN(COLOR,FSZ) ;
 I $G(FSZ),$$1024^W4WDSCR S FSZ=FSZ-2
 I $G(COLOR)="" S COLOR="green"
 I $G(FSZ)="" S FSZ=14
 Q "<span style=""color:"_COLOR_";font-size:"_$$^W3FSZ(FSZ)_""">"
 ;
 ;
CAMG(JB,PRMCA) ;
 N (JB,%ARG,PRMCA)
 S I=$P(PRMCA,"~") Q:'I
 D KILL^%W1PRM("RES"_JB_"_"_I)
 S CA=$P(PRMCA,"~",2)
 S TZ=$P(PRMCA,"~",3)
 S SUM=$P(PRMCA,"~",4)
 S TIP=$P(PRMCA,"~",5)
 S ASM=$P(PRMCA,"~",6)
 S A=$$PAYCA
 D PUT^%W1PRM("RES"_JB_"_"_I,A)
 Q
 ;
 ;
CAARM(PRMCA) ;
 N (JB,%ARG,PRMCA)
 S CA=$P(PRMCA,"~")
 S MM=$P(PRMCA,"~",2)
 S YY=$P(PRMCA,"~",3)
 S CVV=$P(PRMCA,"~",4)
 S TZ=$P(PRMCA,"~",5)
 S SUM=$P(PRMCA,"~",6)
 S TIP=$P(PRMCA,"~",7)
 S ASM=$P(PRMCA,"~",8)
 Q $$PAYCA
 ;
 ;
PAYCA(STAM) ;
 S HZM=$$GETP^%W1PRM("HZM")
 I 'HZM Q "NOORD;-1;Order number not defined"
 S:ASM="" ASM="0000000"
 I '$G(CA) S CA=""
 D PUT^W4TMPPAY(3,"CREDITCARDNUMBER",CA)
 I $G(MM) D PUT^W4TMPPAY(3,"MM",MM)
 I $G(YY) D PUT^W4TMPPAY(3,"YY",YY)
 I $G(CVV) D PUT^W4TMPPAY(3,"CVV",CVV)
 D PUT^W4TMPPAY(3,"IDNUMBER",TZ)
 ;
 D PUT^W4TMPPAY(3,"SUM",SUM)
 D PUT^W4TMPPAY(3,"TOPAY",SUM-TIP)
 D PUT^W4TMPPAY(3,"AUTHNO",ASM)
 ;
 S RES=$$^W4PAYCA(HZM)
 S $P(RES,";",3)=$$CLWEB^%L1FRM($$H2U^%L1FRM($P(RES,";",3)))
 Q RES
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
 N ST S ST=$$NOVV ; " readonly=""readonly"" "
 S ST=ST_"style=""background-color:#eaeaea;color:#5a5a5a"
 I $G(CENTER) S ST=ST_";text-align:center"
 S ST=ST_""" "
 Q ST
 ;
SZ(SZ) ;
 I $$1024^W4WDSCR Q (SZ-1)
 Q SZ
 ;
EMV(STAM) ;  
 N DEV S DEV=$$^W4MYDVN
 I $$EMV^W4PRM,$$EMVNUM^W4POSEMV(DEV),'$$EMVARM^W4PAYKB Q 1  ; -- 16/12/21
 Q 0  ; -- 16/12/21
 ;;Q $G(%ARG("EMV")) 
 ;
RESEMV(STAM) ;
 N A,B,STRES,RES,RES1,ASM,VIZ S STRES=""
 N HZM S HZM=$$GETP^%W1PRM("HZM") I 'HZM Q "<PUSTO>"
 N N,N1 S N="" F  S N=$O(@$$^W4ORD@(HZM,"EMV",N)) Q:N=""  I N D 
 .S A=$G(^(N)) 
 .;
 .S RES=$$RKV(A,"Result")
 .S RES1=$$RKV(A,"RESULTMESSAGE")
 .S ASM=$$RKV(A,"issuer_auth_num")
 .S VIZ=""
 .F N1="" F  S N1=$O(@$$^W4ORD@(HZM,"EMV",N,1,N1)) Q:N1=""  I N1 D  Q:VIZ
 ..S B=$G(^(N1))
 ..I $P(B,":",2)="xtqn" S VIZ=$P(B,":")
 ..S VIZ=$E(VIZ,$L(VIZ)-3,$L(VIZ))
 .S STRES=STRES_VIZ_"~"_ASM_"~"_RES_"~"_$$CLWEB^%L1FRM($$H2U^%L1FRM(RES1))_"^"
 ;
 I $E(STRES,$L(STRES))="^" S STRES=$E(STRES,1,$L(STRES)-1)
 Q STRES 
 ;
RKV(A,NM) ; 
 N OU S OU=$P(A,""""_NM_""":",2) 
 S OU=$P(OU,",") 
 S:$E(OU)="""" OU=$E(OU,2,$L(OU)-1)
 Q OU 
 ;
NOVV() ; 
 ;;Q "readonly=""readonly"" " 
 Q "disabled=""disabled"" " 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
