W4ZICM(ORD) ; [ 16.12.26 14:35 ] [ 02.09.26 17:03 ] [ 29.07.26 13:01 ] 
 N (JB,%ARG,ORD)
 D KILL^%W1PRM("BITZICRES")
 S DLM=$$DLM
  I $G(ORD)="" S ORD=$$GETP^%W1PRM("HZM")
  D W($$SPAN("BROWN",18)_$$^%W1DICT("ORDER")_" "_ORD_"</span>")
  D W($$NBSP^%L1FRM(5))
  I $$HZM^W4MSD(ORD) D W($$SPAN("BLACK",12)_$$^%W1DICT("SHULHAN")_" "_$$NMB^W4HZMST(ORD)_"</span>")
  I $$HZM^W4MSL(ORD) D W($$SPAN("BLACK",12)_$$^%W1DICT("CUSTOMER")_" "_$$NMB^W4HZMST(ORD)_"</span>")
 D W("<br><br>")
  ;
 S TOP=$$^W4KF(50),HG=$$^W4KF(80*6)
 ;
 D
 .D W("<div id=""divca"" dir="""_$$^%W1DIR_""" style=""position:absolute;top:"_TOP_"px;height:"_$$^W4KF(HG)_"px;left:0%;width:100%;overflow:auto"">")
 .D W("<table>")
 . D W("<tr>")
 .  D W("<td>"_$$^%W1DICT("WHOZICNMB")_"</td>")
 .  N ST S ST="<input type=""text"" id=""whozic"" size=5 value="""" "
 .  N WHO S WHO="whozic"
 .  S ST=ST_" onFocus=""this.select();DigitElTo('"_WHO_"')"" onBlur=""ShowName('"_WHO_"')"" />"
 .  S ST=ST_"<span id=""name"">"_$$NBSP^%L1FRM(20)_"</span>"
 .  D W("<td>"_ST_"</td>")
 .  D W("<td width=""10%"">&nbsp;</td>")
 .  D W("<td>"_$$^%W1DICT("CAUSEZIC")_"</td>")
 .  D W("<td> <input type=""text"" id=""siba"" size=60 value="""" onFocus=""ShowVirtKB(this,'','H','50')"" /></td>")
 . D W("</tr>") 
 .
 .D  ;I $$MZM^W4HZMST(ORD) D
 ..D W("<tr>")
 .. D W("<td>"_$$^%W1DICT("CASHPAYMENT")_"</td>")
 .. D W("<td id=""tsmzm"">"_$J($$MZM^W4HZMST(ORD),2,2)_"</td>")
 .. D W("<td width=""10%"">&nbsp;</td>")
 .. D W("<td>"_$$^%W1DICT("CASHZIC")_"</td>")
 .. S ST="<input type=""text"" id=""zicmzm"" size=6 value="""""
 .. S ST=ST_" onFocus=""this.select();DigitElTo('zicmzm')"" />"
 .. D W("<td>"_ST_"</td>")
 ..D W("</tr>") 
 ..
 ..D W("<tr>")
 .. D W("<td>"_$$^%W1DICT("RESULTMZZIC")_"</td>")
 .. D W("<td id=""rezsmzm""></td>")
 ..D W("</tr>") 
 .D W("</table>")
 .
 .D W("<table id=""tblca"" width=""100%"" >")
 .D W("<tr>")
 .D W(" <th>"_$$^%W1DICT("NORD")_"</th>")
 .D W(" <th>"_$$^%W1DICT("CREDITCARDNUMBER")_"</th>")
 .D W(" <th>"_$$^%W1DICT("TR.ID")_"</th>")
 .D W(" <th>"_$$^%W1DICT("SUM")_"</th>")
 .D W(" <th>"_$$^%W1DICT("TIP")_"</th>")
 .D W(" <th>"_$$^%W1DICT("DEBET")_"</th>")
 .D W(" <th>"_$$^%W1DICT("ZICUYTIP")_"</th>")
 .D W(" <th >"_$$^%W1DICT("SUCCESS")_"</th>")
 .D W(" <th width=""20%"">"_$$^%W1DICT("ZICUYRESULT")_"</th>")
 .D W("</tr>")
 .
 .S PAY=0,STIP=0
 .S I=0
 .S N="" F  S N=$O(@$$^W4ORD@(ORD,"CB","V",N)) Q:N=""  I N D
 ..S A=$G(^(N))
 ..S NCA=$P(A,"*",2)
 ..S TRID=$P(A,"*",31) Q:'$L(TRID)
 ..S SUM=$P(A,"*",7)
 ..S TIP=$P(A,"*",27)
 ..S I=I+1
 ..D W("<tr align=""center"">")
 .. D W("<td id=""nom"_I_""" style=""background-color:light-grey"">"_N_"</td>")
 .. D W("<td>"_$$H2U^%L1FRM(NCA)_"</td>")
 .. D W("<td id=""trid"_I_""">"_TRID_"</td>")
 .. D W("<td id=""cats"_I_""">"_$J(SUM,2,2)_"</td>")
 .. D W("<td id=""tipts"_I_""">"_$J(TIP,2,2)_"</td>")
 .. D W("<td><input type=""text"" id=""zicsum"_I_""" onFocus=""this.select();DigitElTo('zicsum"_I_"')"" size="""_$$SZ(7)_""" value=""""></td>")
 .. D W("<td><input type=""text"" id=""zictip"_I_""" onFocus=""this.select();DigitElTo('zictip"_I_"')"" size="""_$$SZ(7)_""" value=""""></td>")
 .. D W("<td><input type=""text"" id=""zicres"_I_""" size="""_$$SZ(4)_""" value="""" "_$$READONLY(1)_"></td>")
 .. D W("<td id=""resmsg"_I_""" style=""font-weight:bold"">&nbsp;</td>")
 ..D W("</tr>")
 .D W("</table>")
 .D W("</div>")
 ;
 S TOP=TOP+HG ;;+$$^W4KF(50) ; ***
 D W("<div id=""divbut1"" dir=""LTR"" style=""position:absolute;top:"_TOP_"px;height:60px;left:10%;width:80%"">")
 D ^W4NUMKB("",19)
 D W("</div>")
 ;
 S TOP=TOP+$$^W4KF(100)
 D W("<div id=""divbut2"" dir="""_$$^%W1DIR_""" style=""position:absolute;top:"_TOP_"px;height:50px;left:35%;width:30%"">")
 D ^W4SBMBCK
 D W("</div>")
 ;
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
SPAN(COLOR,FSZ) ;
 I $G(FSZ),$$1024^W4WDSCR S FSZ=FSZ-2
 I $G(COLOR)="" S COLOR="green"
 I $G(FSZ)="" S FSZ=14
 Q "<span style=""color:"_COLOR_";font-size:"_$$^W3FSZ(FSZ)_""">"
 ;
 ;
DLM(STAM) ;
 Q ";"
 ;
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
RKV(A,NM) ; 
 N OU S OU=$P(A,""""_NM_""":",2) 
 S OU=$P(OU,",") 
 S:$E(OU)="""" OU=$E(OU,2,$L(OU)-1)
 Q OU 
 ;
NOVV() ; 
 Q "disabled=""disabled"" " 
 ;
 ;
CAZIC(PRM) ; 
 N HZM,SUGT,NOM,TRID,ZICSUM,ZICTIP,DLM
 S DLM="~"
 S HZM=$P(PRM,DLM)
 S SUGT="V"
 S NOM=$P(PRM,DLM,2)
 S TRID=$P(PRM,DLM,3) 
 S ZICSUM=$P(PRM,DLM,4) 
 S ZICTIP=$P(PRM,DLM,5) 
 S MNL=$P(PRM,DLM,6) 
 S SIBA=$P(PRM,DLM,7)
 I $L(SIBA) S SIBA=$$INVH^%L1FRM(SIBA)
 ;
 N BIT S BIT=0
 S RES=$$ZIC2SITE^W4PAYCA(HZM,HZM,SUGT,NOM,TRID,ZICSUM,SIBA,MNL)
 Q RES
 ;
 ; 
MZZIC(PRM) ; 
 N HZM,SUGT,TRID,ZICSUM,ZICTIP,DLM
 S DLM="~"
 S HZM=$P(PRM,DLM)
 S SUGT="MZ"
 S ZICSUM=$P(PRM,DLM,2) 
 S MNL=$P(PRM,DLM,3) 
 S SIBA=$P(PRM,DLM,4)
 I $L(SIBA) S SIBA=$$INVH^%L1FRM(SIBA)
 ;
 Q $$^W4MZZIC(HZM,0,ZICSUM,SIBA,MNL)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
