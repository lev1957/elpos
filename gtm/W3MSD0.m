W3MSD(GR) ; [ 07.06.11 13:01 ] [ 04.06.11 15:41 ] [ 03.06.11 20:47 ]
 N STARG
 Q:$G(%ARG("SHOW"))=0
 N OKSALE S OKSALE=0
 ;
 D
 .Q:'$G(GR)
 .N MSD S MSD="" F  S MSD=$O(^[$$^W3MAIN]W3MSDR(GR,MSD))  Q:MSD=""  D  Q:OKSALE
 ..I $D(^[$$^W3MAIN]W3SALEMSG(MSD)) S OKSALE=1
 ;
 I OKSALE,'$$^W4SMALL D
 .W "<span dir="""_$$^%W1DIR_"""><marquee scrolldelay=""120"" direction="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" style=""background-color:yellow;color:black;font-size:"_$$^W3FSZ(12)_";width:100%;"_$$FONTFM^W3CSS_";font-weight:bold;border:solid 1px brown"" >"
 .N MSD S MSD="" F  S MSD=$O(^[$$^W3MAIN]W3MSDR(GR,MSD))  Q:MSD=""  D
 ..I $D(^[$$^W3MAIN]W3SALEMSG(MSD)) D
 ...W "  ***  "_$$H2U^%L1FRM($$MSD^W3R(MSD))_" : "
 ...D SALEMSG1^W3HZPRTN(MSD) Q
 ...N MSG S MSG="" F  S MSG=$O(^[$$^W3MAIN]W3SALEMSG(MSD,MSG)) Q:MSG=""  D
 ....N A S A=$G(^(MSG))
 ....W $$H2U^%L1FRM(A)_" * "
 .W "</marquee></span><br />",!
 ;
 I $D(^[$$^W3MAIN]TMPPRM(JB,"MARG")) D  K ^[$$^W3MAIN]TMPPRM(JB,"MARG") ; -- HIPUS MITKADEM
 .M %ARG=^("MARG")
 ;
 D PUT^%W3DEB("W3MSD","GR=GR & %ARG=[%ARG")
 S PR800=$$GET^%W1PRM("PR800")
 S WD=$S(PR800=1:650,1:760)
 I $$^W4SMALL S WD="90%"
 N %W1LNG
 S %W1LNG=$$DEFLNG(GR)
 W "<br>",!
 ;
 S FC=$$FC(+$G(GR))
 W "<div align=""center"">",!
 ;
 I $$^W4SMALL D  ;---------  BUTTONS
 .I $G(%ARG("SRCH")) D
 ..W "<br />",!
 ..W "<table dir="""_$$^%W1DIR_""">",!
 ..W " <tr>",!
 ..;
 ..W "  <td>"
 ..W "   <input type=""button"" class=""btnsmall"" "
 ..W "    value="""_$$^%W1DICT("SHOWALLREST")_""" "
 ..W "    onClick=""ShowAllRest()"" /> "
 ..W "  </td>",!
 ..W "  <td width=""10%"">&nbsp;</td>",!
 ..D SRCHBUT
 ..W " </tr>",!
 ..W "</table>",!
 .
 .I +$G(%ARG("SRCH"))=0 D
 ..W "<br />",!
 ..W "<table dir="""_$$^%W1DIR_""">",!
 ..W " <tr>",!
 .. D SRCHBUT
 ..W " </tr>",!
 ..W "</table>",!
 .W "<br>",!
 ;
 I $$COLOR^W3MSDR(+$G(GR))'="OG",'$$^W4SMALL D
 .S UPIMG="w3verx1.png"
 .W "<img style=""position:relative;top:5px"" src="""_UPIMG_""" width="""_(WD-2)_""" />",!
 ;
 S FSZ=$$^W3FSZ(11)
 I $$^W4SMALL S FSZ=$$^W3FSZ($S($$^W4SIMUL:12,1:16))
 ;
 ;
 W "<table width="""_WD_""" style="""_$$FONTFM^W3CSS_";font-size:"_FSZ_""" "
 W " id=""TblMsd"" "
 W " cellpadding=""2"" cellspacing=""1"" border=0 dir="""_$$^%W1DIR_""">",!
 W "<tr valign=""top"" style="""_$$BGTBHD(+$G(GR))_""">",!
 W " <th "
 I '$$^W4SMALL W "width=""35%"" valign=""top"" "
 I $$^W4SMALL D
 .W " colspan=""2"" style="""_$$BGTH_";padding:5px"" "
 ;;W ">"_$$^%W1DICT("RSTRNNAME")
 W ">"_$$^%W1DICT("CHOICEREST")
 W "</th>"
 ;
 I '$$^W4SMALL D
 .W " <th width=""30%"">"_$$^%W1DICT("WORKTIME")_"</th>"
 .W " <th width=""20%"">"_$$^%W1DICT("KITCHENKIND")_"</th>"
 .W " <th width=""10%"">"_$$^%W1DICT("ABOUTUS")_"</th>"
 .W " <th width=""10%"">"_$$^%W1DICT("MENU")_"</th>"
 W "</tr>",!
 ;
 D SEDER
 ;
 S N="" F NS=1:1 S N=$O(^[$$^W3MAIN]TMP(JB,N)) Q:N=""  D SHOWREST($G(^(N)))
 W "</table>",!
 W "</div>",!
 ;
 K ^[$$^W3MAIN]TMP(JB)
 Q
 ;
TOMSD(MSD) ;
 N MSD1 S MSD1=MSD
 I $$^W4SMALL Q "ToSmallMenu('"_MSD1_"','"_$$COLOR(+$G(GR))_"')"
 ;
 I $G(GR) D
 .N SHLUHA S SHLUHA=$$SHLUHA^W3MSDR(+GR,MSD) Q:'SHLUHA
 .S MSD1=MSD_":"_SHLUHA
 Q "ToMenu('"_MSD1_"','"_$$COLOR(+$G(GR))_"')"
 ;
SHOWREST(MSD) ;
 Q:'$G(MSD)
 D GL Q:'$D(@GL@(MSD))
 I '$$USL(MSD) Q
 N %W1LNG
 I $G(GR) S %W1LNG=$$DEFLNG(GR)
 I '$G(GR) S %W1LNG=$$LNG^W3R(MSD)
 I $G(%W1LNG)="" S %W1LNG="H"
 ;
 W "<tr style=""background-color:"
  I '$$^W4SMALL D
  .W $S($G(NS)#2:"white",1:$$BGTBBD(+$G(GR)))
  I $$^W4SMALL D
  .W $S($G(NS)#2:"white",1:"lightgrey")
  W """>",!
  I $$^W4SMALL D
  .W "<td width=""30%"" valign=""center"" "_$$CLICKMSD_" class=""tdmsd1"">"
  . W "<img src="""_$$PICTURE(MSD)_""" style=""width:100%;height:"_$$KF^W3CSM(240)_";border-width:1px"" />",!
  .W "</td>",!
  ;
  I $D(^[$$^W3MAIN]UCI(MSD)) D
  .W "<td "_$$CLICKMSD_" class=""tdmsd2"">"
  I '$D(^[$$^W3MAIN]UCI(MSD)) W "<td class=""tdmsd2"" >"
  ;
  N FSZ S FSZ=$$^W3FSZ($S($G(PR800)=1:12,1:14))
  I $$^W4SMALL,'$$^W4SIMUL S FSZ=$$^W3FSZ(24)
  I $$^W4SMALL,$$^W4SIMUL S FSZ=$$^W3FSZ(14)
  ;
  W "<b style=""font-size:"_FSZ_";color:"_FC_""" >&nbsp;&nbsp;"_$$NAME(MSD)_"</b>&nbsp;&nbsp;<br>"
  W "<b style=""color:black"">&nbsp;&nbsp;"_$$ADDR(MSD)_"&nbsp;&nbsp;</b><br>"
  W "<b style=""color:black"">&nbsp;&nbsp;"_$$^%W1DICT("TEL")_" : "_$$TEL(MSD)_"&nbsp;&nbsp;"
  I $$FAX^W3R(MSD) W "<br/>&nbsp;&nbsp;"_$$^%W1DICT("FAX")_" : "_$$FAX^W3R(MSD)
 W "</b>"
 W "</td>",!
 Q:$$^W4SMALL
 ;
 W "<td>",!
 D RUNTIME(MSD)
 W "</td>",!
 ;
 W "<td style=""color:black"">&nbsp;&nbsp;"_$$KKIND(MSD)_"<br />"
 W "<b style=""color:"_FC_""">&nbsp;&nbsp;"_$$KASHER(MSD)_"</b>"
 W "</td>",!
 ;
 W "<td><a href="""_$$SITE(MSD,GR)_""" target=""_blank""><img src="""_$$PICTURE(MSD)_""" style=""width:100;height:60;border-width:1px"" alt=""about us"" /></a></td>",!
 ;
 I $D(^[$$^W3MAIN]UCI(MSD)) W "<td align=""center""><a href=""#"" onClick="""_$$TOMSD(MSD)_""" ><img src=""w3order.gif"" style=""width:50;height:60;border-width:1px"" alt=""order on-line""/></a></td>",!
 ;
 I '$D(^[$$^W3MAIN]UCI(MSD)) W "<td align=""center""><img src=""w3order.gif"" style=""width:50;height:60;border-width:1px"" alt=""order on-line""/></td>",!
 Q
 ;
USL(MSD) ;
 ;;W !,MSD," "
 I '$$USLRKV("MSDN","MSD") Q 0
 I '$$USLRKV("REGION","AZOR") Q 0
 I '$$USLRKV("CITY","IR") Q 0
 I '$$USLRKV("STREET","STREET") Q 0
 I '$$USLRKV("KKIND","KKIND",1) Q 0
 I '$$USLRKV("KASHER","KASHER") Q 0
 I $G(%ARG("PRICE"))'?.P,$G(%ARG("PRICE"))'="ALL",$G(%ARG("PRICE"))'=$$PRICE^W3R(MSD) Q 0
 N OK S OK=1
 I $L($G(%ARG("COND"))) D
 .N AC,UCOND S AC=%ARG("COND")
 .N I F I=1:1:$L(AC,";")-1 D  Q:'OK
 ..S UCOND=$$INVH^%L1FRM($P(AC,";",I))
 ..IF (";"_$$COND^W3R(MSD)_";")'[(";"_UCOND_";") S OK=0
 I 'OK Q 0
 Q 1
USLRKV(RKV,LB,SOD)
 S ARG=$$SPA^%L1FRM($G(%ARG(RKV)))
 I '$G(SOD),ARG'?.P,ARG'="ALL",@("$$INVH^%L1FRM(ARG)'=$$"_LB_"^W3R(MSD)") Q 0
 I $G(SOD),ARG'?.P,ARG'="ALL",@("$$"_LB_"^W3R(MSD)'[$$INVH^%L1FRM(ARG)") Q 0
 Q 1
NAME(MSD) ;
 I $G(MSD)="" Q ""
 N NAME S NAME=$$MSD^W3R(MSD)
 Q $$H2U^%L1FRM(NAME)
 ;
ADDR(MSD,WEB) ;
 I '$D(WEB) S WEB=1
 I $G(MSD)="" Q "&nbsp;"
 N STREET S STREET=$$STREET^W3R(MSD) I STREET="" Q "&nbsp;"
 N HOME S HOME=$$BAIT^W3R(MSD)
 N IR S IR=$$IR^W3R(MSD)
 N ADDR
 S ADDR=STREET_" "_HOME I $L(IR) S ADDR=ADDR_" "_IR
 I $$^%W1LNG="H" S ADDR=IR_" , "_HOME_" "_STREET
 Q $$H2U^%L1FRM(ADDR)
 ;
RUNTIME(MSD) ;
 N I,M,A,A1
 S I0=1
 I '$D(RT("WD")) S RT("WD")="95%"
RT S @("DP"_I0_"=$$DP"_I0_"^W3R(MSD)")
 F I=I0+1:1:8 Q:I=8  S @("A=$$DP"_I_"^W3R(MSD)") S @("A1=DP"_I0) Q:A'=A1
 I I>(I0+1) S M(I0)=$$^%W1DICT("DAY"_I0,"",%W1LNG)_" - "_$$^%W1DICT("DAY"_(I-1),"",$$^%W1LNG)
 I I=(I0+1) S M(I0)=$$^%W1DICT("DAY"_I0,"",%W1LNG)
 S M(I0,"DP")=@("DP"_I0)
 I I<8 S I0=I G RT
 N N S N="" F I=1:1  S N=$O(M(N)) Q:N=""  I $G(M(N,"DP"))="" K M(N)
 ;
 W "<div align=""center"">",!
 W " <table width="""_RT("WD")_""" dir="""_$$DIR_""" border=0 "
  I $D(RT("FSZ")) D
  .W "style=""font-size:"_$$^W3FSZ(RT("FSZ"))_""""
  I '$D(RT("FSZ")) D
  .I '$D(W3MSDDSC) D
  ..I +$$GET^%W1PRM("PR800")=1 W "style=""font-size:10pt"""
  ..I +$$GET^%W1PRM("PR800")=0 W "style=""font-size:11pt"""
  .I $D(W3MSDDSC) W "style=""font-size:"_$$^W3FSZ(12)_""""
  W " >",!
 ;
  I %W1LNG="H" F I=1:1:7 I $D(M(I)) D SHOWDP
  I %W1LNG'="H" F I=2:1:7,1 I $D(M(I)) D SHOWDP
 W "</table>",!
 W "</div>",!
 Q
 ;
SHOWDP W "<tr>"
 N DP
 W "<td style=""width:"_$S($G(%W1LNG)="H":"25%",1:"35%")_";color:#267f00;font-weight:bold"">"_M(I)_"</td>"
 S DP=$$RPL^%L1FRM($TR(M(I,"DP")," ",""),"-"," - ")
 I $P(DP," -")["SHBT1" D
 .S DP=$$^%W1DICT("SHABAT1")_" - "_$P($P(DP," - ",2),":",1,2)
 I $P(DP," -")["SHBT2" D
 .S DP=$$^%W1DICT("SHABAT2")_" - "_$P($P(DP," - ",2),":",1,2)
 I $P(DP," - ",2)["LAST" D
 .S DP=$P($P(DP," -"),":",1,2)_" - "_$$^%W1DICT("LASTCLIENT")
 I DP["24HR" D
 .S DP=$$^%W1DICT("24HR")
 ;
 S DP=$P($P(DP," - "),":",1,2)_" - "_$P($P(DP," - ",2),":",1,2)
 I DP="00:00 - 00:00" S DP=$$^%W1DICT("CLOSED")
 W "<td style=""color:black"">"_DP_"</td></tr>",!
 Q
 ;
 ;
TEL(MSD) ;
 I $G(MSD)="" Q ""
 Q $$TEL^W3R(MSD)
 ;
PICTURE(MSD) ;
 I $G(MSD)="" Q ""
 Q $$PIC^W3R(MSD)
 ;
SITE(MSD,MSDR)
 I $G(MSD)="" Q ""
 N SITE S SITE=$$SITE^W3R(MSD)
 S SITE=$$FUNC^%LCASE(SITE)
 I SITE?.P S SITE="w3msddsc.jsp?MSD="_MSD_"&MSDR="_MSDR Q SITE
 I SITE'["http://",SITE'["www." S SITE="http://www."_SITE Q SITE
 I SITE'["http://" S SITE="http://"_SITE Q SITE
 S SITE="w3msddsc.jsp?MSD="_MSD_"&MSDR="_MSDR Q SITE
 ;
KKIND(MSD) ;
 N KK S KK=$$KKIND^W3R(MSD)
 I KK="" Q "&nbsp;"
 S KK=$$RPL^%L1FRM(KK,";",", ")
 Q $$H2U^%L1FRM(KK)
 ;
KASHER(MSD) ;
 N KS S KS=$$KASHER^W3R(MSD)
 I KS="" Q "&nbsp;"
 Q $$H2U^%L1FRM(KS)
 ;
DIR(STAM) ;
 I %W1LNG="H" Q "RTL"
 Q "LTR"
 ;
GL S GL="^[$$^W3MAIN]W3MSD"
 Q
SELNAME(GR) ;
 K ^[$$^W3MAIN]TMP(JB)
 ;
 D SEDER
 ;
 W "<select id=""nmid"" "_$$FONTSIZE^W3MSDRG_" >",!
 W "<option value=""ALL"" "_$S('$G(%MSD("MSD")):"selected=""selected""",1:"")_" >"_$$^%W1DICT("ALL")_"</option>",!
 S N="" F  S N=$O(^[$$^W3MAIN]TMP(JB,N)) Q:N=""  D
 .N REST S REST=$G(^(N))
 .D SELNAME1(N)
 W "</select>",!
 K ^[$$^W3MAIN]TMP(JB)
 Q
CRTMP(MSD) ;
 N INV,NM
 S NM=$G(^[$$^W3MAIN]W3MSD(MSD))
 S INV=$$INV^%L1FRM(NM) Q:INV=""
 S ^[$$^W3MAIN]TMP(JB,INV)=MSD
 Q
SELNAME1(INVMSD) ;
 Q:$G(INVMSD)=""
 N VL S VL=$$H2U^%L1FRM($$INV^%L1FRM(INVMSD))
 W "<option value="""_VL_""""
 I $G(%ARG("MSD")),$G(REST),REST=%ARG("MSD") W " selected=""selected"""
 W """>"
 W VL
 W "</option>",!
 Q
SETCOND(TO) ;
 N STARG S STARG=$P(TO,"&",2,255)
 D PUT^%W1PRM("STARG",STARG)
 Q
SEDER ;
 K ^[$$^W3MAIN]TMP(JB)
 N N,NS I $G(GR) D
 .S N="" F NS=1:1 S N=$O(^[$$^W3MAIN]W3MSDR(GR,N)) Q:N=""  I $P($G(^(N)),"\")'=0 D CRTMP(N)
 I '$G(GR) D
 .S N="" F NS=1:1 S N=$O(^[$$^W3MAIN]W3MSD(N)) Q:N=""  D CRTMP(N)
 Q
DEFLNG(GR) ;
 Q $$LNG^W3MSDR(GR)
 ;
BGHD(GR) ;
 ;;I GR=1 Q "background-color:#eb6a83"
 N COLOR S COLOR=$$COLOR(GR)
 I COLOR="RW" Q "background-color:#d27e7e"
 I COLOR="OG" Q "background-color:#ff7c11"
 I COLOR="BL" Q "background-color:#7474bb"
 Q "background-color:#d27e7e"
 ;
BGBODY(GR) ;
 ;;I GR=1 Q "background-color:#de012d"
 I $$^W4SMALL Q "background-image:url(w3restbg3.jpg)"  ;Q "background:#ebebeb"
 N COLOR S COLOR=$$COLOR(GR)
 I COLOR="RW" Q "background-image:url(w3bgred.png)"
 I COLOR="OG" Q "background-color:#eaeaea"
 I COLOR="BL" Q "background-image:url(w3bgblue.png)"
 Q "background-image:url(w3bgred.png)"
 ;
BGTH(STAM) ;
 N A D  Q A
 .S A="-webkit-box-shadow: 0 1px 3px rgba(0, 0, 0, .4);"
 .S A=A_"-moz-box-shadow: 0 1px 3px rgba(0, 0, 0, .4);"
 .S A=A_"background: #8b8b8b;"
 .S A=A_"filter:  progid:DXImageTransform.Microsoft.gradient(startColorstr='#a9a9a9', endColorstr='#7a7a7a');"
 .S A=A_"background: -webkit-gradient(linear, left top, left bottom, from(#a9a9a9), to(#7a7a7a));"
 .S A=A_"background: -moz-linear-gradient(top,  #a9a9a9,  #7a7a7a);"
 .S A=A_"background: -o-linear-gradient( #a9a9a9,  #7a7a7a);"
 .S A=A_"border: solid 1px #6d6d6d;"
 .S A=A_"-moz-border-radius-topleft: 15px;"
 .S A=A_"border-top-left-radius: 15px;"
 .S A=A_"-moz-border-radius-topright: 15px;"
 .S A=A_"border-top-right-radius: 15px;"
 ;
BGTBHD(GR) ;
 I $$^W4SMALL Q "background-color:#ebebeb"
 N COLOR S COLOR=$$COLOR(GR)
 I COLOR="RW" Q "background-color:#fecccc"
 I COLOR="OG" Q "background-color:#ff7c11;color:white"
 I COLOR="BL" Q "background-color:#aaaad6"  ;#7474bb"
 Q "background-color:#fecccc"
 ;
BGTBBD(GR) ;
 ;;I GR=1 Q "#f9d5dc"
 N COLOR S COLOR=$$COLOR(GR)
 I COLOR="RW" Q "#feecec"
 I COLOR="OG" Q "#ffde96"
 I COLOR="BL" Q "eaeaf2"  ;Q "#aaaad6"
 Q "#feecec"
 ;
FC(GR) ;
 N COLOR S COLOR=$$COLOR(GR)
 I COLOR="RW" Q "#d90300"
 I COLOR="DRW" Q "#990000"
 I COLOR="REST" Q "#991A1D"
 I COLOR="OG" Q "#ff7c11"
 I COLOR="BL" Q "#060686"
 Q "#d90300"
 ;
COLOR(GR) ;
 Q $$COLOR^W3MSDR(GR)
 ;
COUNTRY(GR) ;
 Q $$COUNTRY^W3MSDR(GR)
 ;
FAX(MSD,PRM) ;
 Q $$FAX^W3R(MSD)
 ;
MSDR(MSD) ;
 N OK S OK=0
 N MSDR S MSDR=0
 F  S MSDR=$O(^[$$^W3MAIN]W3MSDR(MSDR))  Q:MSDR=""  I $D(^[$$^W3MAIN]W3MSDR(MSDR,MSD)) S OK=1 Q
 Q MSDR
 ;
SRCHBUT ;
 W "  <td>"
 W "   <input type=""button"" class=""btnsmall"""
 W "    value="""_$$^%W1DICT("SEARCH")_""" "
 W "    onClick=""ShowSearchPage()"" /> "
 W "  </td>",!
 W "  <td width=""10%"">&nbsp;</td>",!
 W "  <td>"
 W "   <input type=""button"" class=""btnsmall"" "
 W "    value="""_$$^%W1DICT("CLOSE")_""" "
 W "    style=""color:red"" "
 W "    onClick=""Close()"" /> "
 W "  </td>",!
 Q
 ;
CLICKMSD(STAM) ;
 Q "style=""cursor:pointer"" onClick="""_$$TOMSD(MSD)_""""
