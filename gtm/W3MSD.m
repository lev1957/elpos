W3MSD(GR) ; [ 19.05.26 15:52 ] [ 29.03.22 18:56 ] [ 17.03.22 14:03 ] 
 N STARG
 Q:$G(%ARG("SHOW"))=0
 ;
 N OKSALE S OKSALE=0
 ;
 D
 .Q:'$G(GR)
 .N MSD S MSD="" F  S MSD=$O(^[$$^W3MAIN]W3MSDR(GR,MSD))  Q:MSD=""  D:$G(^(MSD))  Q:OKSALE
 ..I $D(^[$$^W3MAIN]W3SALEMSG(MSD)) S OKSALE=1
 ;
 I $$CALLCENTER=1 D HDCC
 ;
 I OKSALE,'$$^W4SMALL D MRQ
 ;
 I $D(^[$$^W3MAIN]TMPPRM(JB,"MARG")) D  K ^[$$^W3MAIN]TMPPRM(JB,"MARG") ; -- HIPUS MITKADEM
 .M %ARG=^("MARG")
 ;
 D INIT
 W "<br>",!
 ;
 S FC=$$FC(+$G(GR))
 W "<div align=""center"">",!
 ;
 I $$CALLCENTER=1 D BACKBUT W "<br><br>",!
 ;
 I $$^W4SMALL D SMALLBUT ;---------  BUTTONS
 ;
 I $$COLOR^W3MSDR(+$G(GR))'="OG",'$$^W4SMALL,'$$CALLCENTER D
 .S UPIMG="w3verx1.png"
 .W "<img style=""position:relative;top:5px"" src="""_UPIMG_""" width="""_(WD-2)_""" />",!
 ;
 S FSZ=$$^W3FSZ(11)
 I $$^W4SMALL S FSZ=$$^W3FSZ($S($$^W4SIMUL:12,1:16))
 ;
 I '$$^W4SMALL D HDTBLMSD ; --- TABLE HEADER
 ;
 D SEDER ; ------ ^W3MSD --> ^TMP
 ;
 S N="" F NS=1:1 S N=$O(^[$$^W3MAIN]TMP(JB,N)) Q:N=""  D SHOWREST($G(^(N)))
 ;
 I '$$^W4SMALL W "</table>",!
 W "<br>",!
 ;
 I $$CALLCENTER=1 D BACKBUT W "<br>",!
 W "</div>",!
 ;
 K ^[$$^W3MAIN]TMP(JB)
 Q
 ;
 ;
TOMSD(MSD) ;
 N MSD1 S MSD1=MSD
 I $$^W4SMALL!($$CALLCENTER>.9) Q "ToSmallMenu('"_MSD1_"','"_$$COLOR(+$G(GR))_"')"
 ;
 I $G(GR) D
 .N SHLUHA S SHLUHA=$$SHLUHA^W3MSDR(+GR,MSD) Q:'SHLUHA
 .S MSD1=MSD_":"_SHLUHA
 ;
 Q "ToMenu('"_MSD1_"','"_$$COLOR(+$G(GR))_"')"
 ;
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
 I '$$^W4SMALL D
 .W "<tr style=""background-color:"
 . W $S($G(NS)#2:"white",1:$$BGTBBD(+$G(GR)))
 . W """>",!
 ;
 I $$^W4SMALL D
 .W "<a name=""L"_MSD_"""></a>"
 .W "<table id=""TbMsd"_MSD_""" class=""tbmsdround"" dir="""_$$^%W1DIR_""" "
 .W " style=""width:96%"">",!
 .
 .W " <tr><td></td><td></td></tr>",!
 .W " <tr class=""trmsd"">"
 .W "  <td>&nbsp;</td>",!
 .W "  <td width=""30%"" valign=""center"" "
 .     W $$CLICKMSD(MSD)_" class=""tdmsd1"" "
 .W "  >"
 . W "  <img src="""_$$PICTURE(MSD)_""" "
 . W "   style=""width:"_$$KF^W3CSM(300)_";height:"_$$KF^W3CSM(240)
 . W "   ;border-width:1px;border-style:solid;"
 . ;;W $$RAD^W3CSM("1em")
 . W """"
 . W "  />",!
 .W "  </td>",!
  ;
 W "<td "_$$CLICKMSD(MSD)_" class=""tdmsd2"">"
 ;
 N FSZ S FSZ=$$^W3FSZ($S($G(PR800)=1:12,1:14))
 I $$^W4SMALL,'$$^W4SIMUL S FSZ=$$^W3FSZ(24)
 I $$^W4SMALL,$$^W4SIMUL S FSZ=$$^W3FSZ(14)
 ;
 W " <b style=""font-size:"_FSZ_";color:"_FC_""" >"
    W "&nbsp;&nbsp;"_$$NAME(MSD)_"</b>&nbsp;&nbsp;<br>"
 W " <b style=""color:black"">&nbsp;&nbsp;"_$$ADDR(MSD)_"&nbsp;&nbsp;</b>"
 W "<br>",!
 ;
 W "  <b style=""color:black"">"
  W "&nbsp;&nbsp;"_$$^%W1DICT("TEL")_" : "_$$TEL(MSD)_"&nbsp;&nbsp;"
 I $$FAX^W3R(MSD) D
 .W "<br/>&nbsp;&nbsp;"_$$^%W1DICT("FAX")_" : "_$$FAX^W3R(MSD)
 W "  </b>"
 W "</td>",!
 ;
 I $$^W4SMALL D  Q
 .W "</tr>",!
 .W "<tr><td></td><td></td></tr>",!
 .W "</table><br>",!
 ;
 W "<td>",!
  D RUNTIME(MSD)
 W "</td>",!
 ;
 I $$CALLCENTER!$$MM^W4PRM W "</tr>",! Q
 ;
 I $$^W4SMALL D  Q
 .W "</tr>",!
 .W "<tr><td></td><td></td></tr>",!
 .W "</table><br>",!
 ;
 W "<td style=""color:black"">&nbsp;&nbsp;"_$$KKIND(MSD)_"<br />"
 W "<b style=""color:"_FC_""">&nbsp;&nbsp;"_$$KASHER(MSD)_"</b>"
 W "</td>",!
 ;
 W "<td><a href="""_$$SITE(MSD,GR)_""" target=""_blank"">"
  W "<img src="""_$$PICTURE(MSD)_""" "
  W " style=""width:100;height:60;border-width:1px"" alt=""about us"" />"
 W "</a></td>",!
 ;
 I $$^W3UCI(MSD)'="" D
 .W "<td align=""center"">"
 .W "<a href=""#"" onClick="""_$$TOMSD(MSD)_""" >"
 .W " <img src=""w3order.gif"" style=""width:50;height:60;border-width:1px"" "
 .W "  alt=""order on-line""/>"
 .W "</a></td>",!
 ;
 I $$^W3UCI(MSD)="" D
 .W "<td align=""center"">"
 . W "<img src=""w3order.gif"" style=""width:50;height:60;border-width:1px"" "
 . W " alt=""order on-line""/>"
 .W "</td>",!
 ;
 W "</tr>",!
 Q
 ;
SHOWSMALL(MSD)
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
 ;
USLRKV(RKV,LB,SOD)
 S ARG=$$SPA^%L1FRM($G(%ARG(RKV)))
 I '$G(SOD),ARG'?.P,ARG'="ALL",@("$$INVH^%L1FRM(ARG)'=$$"_LB_"^W3R(MSD)") Q 0
 I $G(SOD),ARG'?.P,ARG'="ALL",@("$$"_LB_"^W3R(MSD)'[$$INVH^%L1FRM(ARG)") Q 0
 Q 1
 ;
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
 I SITE'["http",SITE'["www." S SITE="https://www."_SITE Q SITE
 I SITE'["http" S SITE="https://"_SITE Q SITE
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
 ;
 ;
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
 ;
CRTMP(MSD) ;
 I $$^W4MM,$$^W3UCI(MSD)="" Q
 N INV,NM
 S NM=$G(^[$$^W3MAIN]W3MSD(MSD))
 S INV=$$INV^%L1FRM(NM) Q:INV=""
 S ^[$$^W3MAIN]TMP(JB,INV)=MSD
 Q
 ;
SELNAME1(INVMSD) ;
 Q:$G(INVMSD)=""
 N VL S VL=$$H2U^%L1FRM($$INV^%L1FRM(INVMSD))
 W "<option value="""_VL_""""
 I $G(%ARG("MSD")),$G(REST),REST=%ARG("MSD") W " selected=""selected"""
 W """>"
 W VL
 W "</option>",!
 Q
 ;
SETCOND(TO) ;
 N STARG S STARG=$P(TO,"&",2,255)
 D PUT^%W1PRM("STARG",STARG)
 Q
 ;
SEDER ;
 K ^[$$^W3MAIN]TMP(JB)
 N N,NS I $G(GR) D
 .S N="" F NS=1:1 S N=$O(^[$$^W3MAIN]W3MSDR(GR,N)) Q:N=""  D
 ..N A S A=$G(^(N))
 ..I '$$^W4SMALL,A D CRTMP(N)
 ..I $$^W4SMALL,A,$P(A,"\",2)'=0 D CRTMP(N)
 ;
 I '$G(GR) D
 .S N="" F NS=1:1 S N=$O(^[$$^W3MAIN]W3MSD(N)) Q:N=""  D CRTMP(N)
 Q
 ;
 ;
DEFLNG(GR) ;
 Q $$LNG^W3MSDR(GR)
 ;
BGHD(GR) ;
 ;;I GR=1 Q "background-color:#eb6a83"
 I $$MM^W4PRM Q "background-color:#E0CFB5"
 ;
 N COLOR S COLOR=$$COLOR(GR)
 I COLOR="RW" Q "background-color:#d27e7e"
 I COLOR="OG" Q "background-color:#ff7c11"
 I COLOR="BL" Q "background-color:#7474bb"
 Q "background-color:#d27e7e"
 ;
 ;
BGBODY(GR) ;
 ;;I GR=1 Q "background-color:#de012d"
 I $$MM^W4PRM Q "background-color:#E0CFB5"
 I $$^W4SMALL Q "background-image:url(w3restbg3.jpg)"  ;Q "background:#ebebeb"
 N COLOR S COLOR=$$COLOR(GR)
 I COLOR="RW" Q "background-image:url(w3bgred.png)"
 ;;I COLOR="OG" Q "background-color:#eaeaea"
 I COLOR="OG" Q $$GRAD^W3CSM("#E0CFB5","#FFFFFF")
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
 I $$CALLCENTER=1 Q "background-color:brown;color:white"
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
 F  S MSDR=$O(^[$$^W3MAIN]W3MSDR(MSDR))  Q:MSDR=""  I $G(^[$$^W3MAIN]W3MSDR(MSDR,MSD)) S OK=1 Q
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
CLICKMSD(MSD) ;
 I $$CALLCENTER^W4PRM'=1,$$^W3UCI(MSD)="" Q ""
 Q "style=""cursor:pointer"" onClick="""_$$TOMSD(MSD)_""""
 ;
BACKBUT ;
 W "<input type=""button"" value="""_$$^%W1DICT("BACK")_""" "
 W " onClick=""Back()"" "
 W " style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(12)_""" "
 W " />"
 Q
 ;
CALLCENTER(STAM) ;
 Q $$CALLCENTER^W5MSD
 ;
HDCC ;
  N MKBL S MKBL=$$MKBL
  W "<table class=""hdvw"" style=""font-size:"_$$^W3FSZ(16)_""" "
  W " width=""100%"" border=""1"" rules=""rows"" "
  W " dir="""_$$^%W1DIR_""" "
  W ">",!
  W "<tr>",!
  W " <td width=""30%"" style=""color:yellow;font-size:"_$$^W3FSZ(12)_";font-weight:bold"" >"
   W $$^%W1DICT("RECEIVER")_" : "_$$H2U^%L1FRM($$^W4NAME(MKBL))
  W " </td>"
  W " <td dir="""_$$^%W1DIR_""" >"
   W $$^%W1DICT("CALLCENTER")
  W " </td>"
  W " <td width=""20%"">&nbsp;</td>"
  W " <td width=""10%"" id=""curtime"" "
  W "  style=""color:yellow;font-size:"_$$^W3FSZ(12)_";font-weight:bold"" >"
   W "&nbsp;"
  W " </td>"
  W "</tr> ",!
  W "</table>",!
 Q
 ;
MKBL(STAM) ;
 I $G(%ARG("MKBL")) Q %ARG("MKBL")
 Q $$GETP^%W1PRM("MLZR")
 ;
MRQ ;
 W "<span dir="""_$$^%W1DIR_""">"
 W " <marquee scrolldelay=""120"" "
 W "  direction="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" "
 W "  style=""background-color:yellow;color:black;font-size:"_$$^W3FSZ(12)
 W "   ;width:100%;"_$$FONTFM^W3CSS_";font-weight:bold;border:solid 1px brown"
 W "  "" />"
 ;
 N MSD S MSD="" F  S MSD=$O(^[$$^W3MAIN]W3MSDR(GR,MSD))  Q:MSD=""  I $G(^(MSD)) D
 .I $D(^[$$^W3MAIN]W3SALEMSG(MSD)) D
 ..W "  ***  "_$$H2U^%L1FRM($$MSD^W3R(MSD))_" : "
 ..D SALEMSG1^W3HZPRTN(MSD) Q
 ..N MSG S MSG="" F  S MSG=$O(^[$$^W3MAIN]W3SALEMSG(MSD,MSG)) Q:MSG=""  D
 ...N A S A=$G(^(MSG))
 ...W $$H2U^%L1FRM(A)_" * "
 W "</marquee></span><br />",!
 Q  ;
 ;
INIT ;
 D PUT^%W3DEB("W3MSD","GR=GR & %ARG=[%ARG")
 S PR800=$$GET^%W1PRM("PR800")
 S WD=$S(PR800=1:650,1:760)
 I $$^W4SMALL S WD="90%"
 N %W1LNG
 S %W1LNG=$$DEFLNG(GR)
 Q
 ;
SMALLBUT ;
 I $G(%ARG("SRCH")) D
 .W "<br />",!
 .W "<table dir="""_$$^%W1DIR_""">",!
 .W " <tr>",!
 .;
 .W "  <td>"
 .W "   <input type=""button"" class=""btnsmall"" "
 .W "    value="""_$$^%W1DICT("SHOWALLREST")_""" "
 .W "    onClick=""ShowAllRest()"" /> "
 .W "  </td>",!
 .W "  <td width=""10%"">&nbsp;</td>",!
 .D SRCHBUT
 .W " </tr>",!
 .W "</table>",!
 ;
 I +$G(%ARG("SRCH"))=0 D
 .W "<br />",!
 .W "<table dir="""_$$^%W1DIR_""" >",!
 .W " <tr>",!
 . D SRCHBUT
 .W " </tr>",!
 .W "</table>",!
 W "<br>",!
 Q
 ;
HDTBLMSD ;
 W "<table width="""_WD_""" style="""_$$FONTFM^W3CSS_";font-size:"_FSZ_""" "
 W " id=""TblMsd"" "
 W " cellpadding=""0"" cellspacing=""0"" border=1 dir="""_$$^%W1DIR_""">",!
 W " <tr valign=""top"" style="""_$$BGTBHD(+$G(GR))_""">",!
 W "  <th "
 W "   width=""35%"" valign=""top"" "
 W "  >"_$$^%W1DICT("CHOICEREST")
 W "  </th>"
 W "  <th width=""30%"">"_$$^%W1DICT("WORKTIME")_"</th>"
 I $$CALLCENTER!$$MM^W4PRM W "</tr>" Q
 W "  <th width=""20%"">"_$$^%W1DICT("KITCHENKIND")_"</th>"
 W "  <th width=""10%"">"_$$^%W1DICT("ABOUTUS")_"</th>"
 W "  <th width=""10%"">"_$$^%W1DICT("MENU")_"</th>"
 W " </tr>",!
 Q
 ;
IN ; 
 I '$G(JB) S JB=$$^%W1SsID("W3MSD")
 D ^%W1ARG D KILL^%W1PRM("CURREST")
 D:$G(%ARG("CALLCENTER"))'="" PUT^%W1PRM("CALLCENTER",%ARG("CALLCENTER"))
 D KILL^%W1PRM("MMCC")
 ;
 I +$G(%ARG("CALLCENTER"))=.5 D PUT^%W1PRM("MMCC",1)
 ;
 I $G(%ARG("MKBL")) D
 .D PUT^%W1PRM("MLZR",%ARG("MKBL"))
 .D PUT^%W1PRM("MKBL",%ARG("MKBL"))
 ;
 I $D(%ARG("COND")) D
 .K ^[$$^W3MAIN]TMPPRM(JB,"MARG") M ^[$$^W3MAIN]TMPPRM(JB,"MARG")=%ARG
 ;
 I $G(%ARG("MSDR")) D PUT^%W1PRM("MSDR",%ARG("MSDR"))
 I $$CCWEBR^W4PRM D KILL^%W1PRM("DLVCSR")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
