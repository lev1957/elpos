W3HZPAR(N) ; [ 11.07.23 12:03 ] [ 17.10.18 12:33 ] [ 16.10.16 12:08 ] 
 ; IN: N - COD KVUZA
 ;     SH + ITEMSHOW - SHOW ITEM PICTURE
 ;     SH - ITEMSHOW - SHOW GROUP AFTER CHOICE
 ;     SH! - ITEMSHOW - SHOW GROUP IF WASN'T CHOICE
 ;     SH=0 - ITEMSHOW -  SHOW GROUP AFTER DELETE LINE IN ORDER
 ;     SH=0 + ITEMSHOW -  SHOW ITEM PICTURE AFTER DELETE LINE IN ORDER
 ; ---------------------------------------------------------
 N (JB,%REM,NMB,N,MLZ,HZM,MLZR,MLZR1,SOAD,LKHN,SRCH,%ARG,ITEMSHOW,SH,SCRY,MENU)
 ;;S GLRY=1
 ;
 I '$G(JB),$D(%ARG("JB")) S JB=%ARG("JB")
 Q:'$G(JB)
 D KILL^%W3DEB("W3HZPAR")
 S MSD=$$GET^%W1PRM("MSD")
 S GLRY=$$GET^%W1PRM("GLRY")
 ;;I $G(MSD) S $ZGBLDIR=$$^W3UCI(MSD)
 I $$^W4MSD($G(NMB)),'$$^W3MENU S NMB=$$NMB^W3HZMST(JB)
 D PUT^%W3DEB("W3HZPAR","NMB=NMB & N=N & MSD=MSD & SRCH=SRCH &ITEMSHOW=ITEMSHOW & ARG=[%ARG")
 D PUT^%W1PRM("NMB",$G(NMB))
 D PUT^%W1PRM("CDKV",$G(N))
 D PUT^%W1PRM("SRCH",$G(SRCH))
 ;;I '$G(NMB)!'$G(N) Q
 I '$G(N),'$L($G(SRCH)),$G(ITEMSHOW)="" Q
 ;
 I $E($G(SH))=0 G P
 I $G(SH)&($G(ITEMSHOW)="") G P
 ;
 K ^[$$^W3MAIN]TMPTF($$^%W1JB,2),^[$$^W3MAIN]TMPTF($$^%W1JB,3)
 ;
P D PUT^%W1PRM("SHOWORD",0)
 D INIT^W3HZTFR
 ;
 I $L($G(ITEMSHOW)) G VW
 ;
 I $$^W3MENU D SHOWGR(N) Q
 ;
 I $L($G(SRCH)) D  S TF=2,SRCH="" K N G T
 .I SRCH?1N.N,$D(@$$^W4GL("PAR")@(SRCH)),$$CODE^W3PRM D  Q
 ..N I1 S I1=0 S N2=SRCH D CTF2
 .I $E(SRCH,1,2)="&#" D
 ..S SRCH=$$U2H^%L1FRM(SRCH)
 .I $$^%W1DIR="LTR" S SRCH=$$FUNC^%LCASE(SRCH)
 .I '$D(@$$^W4PARCAT) D CRSUG^W3HZTFR
 .N KV,PAR,I1,N2 S I1=0
 .S KV="" F  S KV=$O(@$$^W4PARCAT@(KV)) Q:KV=""  D
 ..S PAR="" F  S PAR=$O(@$$^W4PARCAT@(KV,PAR)) Q:PAR=""  D
 ...N NM
 ...I $$^%W1DIR="RTL" S NM=$$INV^%L1FRM($$SHEM^W4P(PAR))
 ...I $$^%W1DIR="LTR" S NM=$$FUNC^%LCASE($$SHEM^W4P(PAR))
 ...I $E(NM,1,$L(SRCH))=SRCH D  Q
 ....S N2=PAR D CTF2
 ...I (" "_NM_" ")[(" "_SRCH_" ") D  Q
 ....S N2=PAR D CTF2
 ...N J,OK,MF S OK=1 F J=1:1:$L(SRCH," ") D  Q:'OK
 ....N FND,FND1 S FND=$F(" "_NM," "_$P(SRCH," ",J)) I FND<1 S OK=0 Q
 ....S FND1=FND-$L($P(SRCH," ",J))
 ....I $D(MF(FND1)) S FND=$F(" "_NM," "_$P(SRCH," ",J),MF(FND1)) I FND<1 S OK=0 Q
 ....S MF(FND1)=FND
 ...Q:'OK
 ...S N2=PAR D CTF2
 ;
 S TF=2
 ;
 I $D(@$$^W4GL("P1PARSID"))>9 D  G T
 .N NP,PRT,MMM,I1,N2
 .S NP="",I1=0 F  S NP=$O(@$$^W4GL("P1PARSID")@(N,NP)) Q:NP=""  D
 ..S N2=$G(^(NP)) Q:N2=""
 ..I '$D(@$$^W4PARCAT@(N,N2)) Q
 ..D CTF2
 ..S MMM(N2)=""
 .S N2="" F  S N2=$O(@$$^W4PARCAT@(N,N2)) Q:N2=""  I '$D(MMM(N2)) D CTF2
 ;
 I $G(@$$^W4PRM@("HFNUM"))=2 D  G T ; --- SIDUR NUMERY
 .N N1,N2,I1 S N1="",I1=0 F  S N1=$O(@KVZ@(N1)) Q:N1=""  D
 ..S N2=N1 I KVZ["P1TFR" S N2=$P($G(^(N1)),"\")
 ..D CTF2
 ;
 D INV(KVZ,$$^W4GL("PAR")) ; ---->  ^[$$^W3MAIN]TMPTF1($$^%W1JB) ; --------- SIDUR A-B
 ;
 N NN,N2,I1 S NN="",I1=0
 F  S NN=$O(^[$$^W3MAIN]TMPTF1($$^%W1JB,NN)) Q:NN=""  S N1=^(NN) D
 .S N2=N1
 .D CTF2
 ;
T D PUT^%W3DEB("W3HZPAR","TMPTF=^[$$^W3MAIN]TMPTF($$^%W1JB)")
 K ^[$$^W3MAIN]TMPTF1($$^%W1JB)
 ;
 S PRDEL=0
 I $E($G(SH))=0 D
 .N OK S OK=0
 .N I F I=1:1 Q:'$D(^[$$^W3MAIN]TMPTF($$^%W1JB,2,I))  D  Q:OK
 ..N TXT S TXT=$G(^(I))
 ..I $P(TXT,"~")=$P(SH,"~",2) S OK=1
 .I OK S SH=I,PRDEL=1
VW ;
 D VIEW
 Q
 ;
CTF2 S I1=I1+1
 S ZMANK=$$ZMANK
 N MH
 S MH=$$MH($G(NMB),N2)
 S ^[$$^W3MAIN]TMPTF($$^%W1JB,2,I1)=N2_"~"_$$HBR^%L1FRM($$SPA^%L1FRM($$SHEM^W4P(N2)),24)_"~"_$J(MH,2,2)
 Q
 ;
INV(KVZ,GL) ;
 D INV^W3SIDKVZ(KVZ,GL)
 Q
 ;
MH(NMB,COD) ;
 N PRMHNMB,ZMANK
 I $L($G(HZM)) S ZMANK=$$ZMANK I ZMANK="" K ZMANK
 S PRMHNMB=NMB S MH=$J($$MH^W4P(COD),2,2)
 Q MH
 ;
ZMANK(STAM) ;
 Q $ZD($H,"24:60")
 ;
VIEW ;
 I $L($G(ITEMSHOW)),$D(N),$D(SH) D ITEMSHOW(ITEMSHOW,NMB,N,SH) S ITEMSHOW="" Q
 ;
 I $D(N) D
 .W "<script>",!
 .W "  if (parent.hd !== null && parent.hd !== undefined) parent.hd.ShowSrc('1')",!
 .W "</script>",!
 ;
 W !
 W "<div align=""center"" >",!
 W "<table width="""_$S($$CODE^W3PRM=1:"100%",1:"90%")_""" border=""0"" dir="""_$$^%W1DIR_""" id=""TblPrt"" >",!
 ;
 I $G(N)'="" D
 .W "<tr>"
 .I $$CODE^W3PRM=1 W "<th>&nbsp;</th>"
 .W "<th colspan=3 class=""hdit"">"_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(N)))_"</th>"
 .W "<th>&nbsp;</th>"
 .;;W "<th>&nbsp;</th>"
 .;;W "<th>&nbsp;</th>"
 .W "</tr>",!
 ;
 N I F I=1:1 Q:'$D(^[$$^W3MAIN]TMPTF($$^%W1JB,2,I))  D
 .N VALUE,TXT S TXT=$G(^(I))
 .S VALUE="&nbsp;"
 .W "<tr>",!
 .I $$CODE^W3PRM=1 W "<td>"_$P(TXT,"~")_"</td>",!
 .N TXT1 S TXT1="0~"_$$CLWEB^%L1FRM(TXT)
 .
 .W "<td>"
 .;N TOSHOW S TOSHOW="w3hzprtn.jsp?JB="_JB_"&NMB="_NMB_"&SH="_I_"&CDKV="_N_"&ITEMSHOW="_$P(TXT1,"~",2,20)_""""
 .S TOSHOW="ItemShow("_JB_",'"_NMB_"',"_I_",'"_+$G(N)_"','"_$P(TXT1,"~",2,20)_"')"
 .I '$$^W3MENU!$$TSF($P(TXT,"~")) D
 ..W "<a href=""javascript:Stam()"" id=""atp"_I_""""
 ..W " onClick="""_TOSHOW_""""
 ..W " onMouseOver=""PrtOver('"_I_"')"""
 ..W " onMouseOut=""PrtOut('"_I_"')"""
 ..I $G(SH),I=+SH W "  style=""background-color:brown;color:white"""
 ..I $$TBWAS[("~"_$P(TXT,"~")_"~") W "  style=""color:brown"""
 ..W ">"
 .I $$TSF($P(TXT,"~")),$$PLUS^W3PRM W "+"
 .W $$H2U^%L1FRM($P(TXT,"~",2))
 .I $G(GLRY) W "<br><img src='"_$$PIC(I)_"' width='150px' height='100px' />",!
 .I '$$^W3MENU!$$TSF($P(TXT,"~")) W "</a>"
 .W "</td>",!
 .
 .W "<td><span>"_$P(TXT,"~",3)_"</span></td>",! ; -- MAHIR
 .
 .W "<td",! ;-------- DESCRIPTION
 .W " onMouseOver=""openDesc('"_I_"')"" "
 .I '$$^W3MENU!$$TSF($P(TXT,"~")) D
 ..;;W " onClick=""OrdShow('"_TXT1_"','"_I_"')"""
 ..W " onClick="""_TOSHOW_""""
 .W " onMouseOut=""closeDesc('"_I_"')"" ><img src=""w3shef1.gif"" >"
 .W "</td>",!
 .
 .I $$PICTURE^W3PRM,'$G(GLRY) D
 ..W "<td name=""pic"_$P(TXT,"~")_"""  id=pic"_$P(TXT,"~")_"""",!
 ..W "onMouseOver=""openPic('"_I_"')"" "
 ..I '$$^W3MENU!$$TSF($P(TXT,"~")) D
 ...W " onClick="""_TOSHOW_""""
 ..W " onMouseOut=""closePic('"_I_"')"" >"
 ..W "<img src=""w3eye2.gif"" >"
 ..;;W "<img src="""_$$PIC("min"_$P(TXT,"~"))_""" >",!
 ..W "</td>",!
 .
 .W "</tr>"
 ;
 ;;N J F J=1:1:6 W "<tr><td>&nbsp;</td></tr>",!
 W "</table>",!
 W "<br/>",!
 W "</div>",!
 D SCRY
 Q
 ;
ITEMSHOW(TXT1,NMB,KV,SH) ;
 N CD,NM,MH S CD=$P(TXT1,"~")
 S NM=$$CNWEB^%L1FRM($P(TXT1,"~",2))
 S MH=$P(TXT1,"~",3)
 W "<div align=""center"" >",!
 W "<table width=""100%"" border=""0"" dir="""_$$^%W1DIR_""" id=""ItemShow"" >",!
 W "<tr><td>"
 W "<table width=""100%"" border=""0"" >"
 W "<tr>",!
 W ?5,"<td align='center'><img src='"_$$PIC("pic"_CD)_"' style='border:2px ridge brown' width='250px' height='160px'/> </td></tr>",!
 W "</table></tr></td>",!
 ;
 W "<tr height='30pt'>",!
 N TXT
 S TXT=$$H2U^%L1FRM(NM)_"&nbsp;&nbsp;&nbsp;"_$J(MH,2,2)
 W ?5,"<td style='color:darkbrown;font-size:"_$S($L(NM)<21:$$^W3FSZ(14),1:$$^W3FSZ(12))_";text-align:center' >"_TXT_"</td>",!
 ;
 W "<tr height='65pt'>",!
 W ?5,"<td style=""color:black"" align=""center"" >"
 W "<textarea id=""txtarid"" rows=""3"" cols=""33"" readonly=""readonly"" style=""font-family:arial,helvetica,sans-serif;font-size:"_$$^W3FSZ(11)_""">"
 W $$DESC1(CD)_"</textarea></td></tr>",!
 W "<td>" I $$^%W1LNG="H" W "<br />"
 W "<div align=""center"" >",!
 W "<table dir='"_$$^%W1DIR_"' width='70%' border=0><tr>",!
 W " <td align='"_$S($$^%W1DIR="LTR":"left",1:"right")_"' id='BtnBack' >"
  ;;W "<td align='center' >"
  W "<input type='button' value='"_$$^%W1DICT("BACK2MENU")_"' id=""Back2Menu"""
  W " style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_""""
  W " onClick=""ShowGr("_JB_",'0~"_$$CLWEB^%L1FRM(TXT1)_"','"_SH_"','"_NMB_"','"_KV_"')"""
  W " /></td>",!
  I $G(SH) D
  .W "<td id='BtnChoiceTd' align='"_$S($$^%W1DIR="LTR":"right",1:"left")_"' >"
  .;;W "<td id=""BtnChoice"" align='center' >"
  .W "<input type='button' id='BtnChoice' value='"_$$^%W1DICT("CHOICE")_"'"
  .W " style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_""""
  .W " onClick=""OrdShow("_JB_",'"_NMB_"','0~"_$$CLWEB^%L1FRM(TXT1)_"',"_+$G(SH)_",'"_$G(KV)_"')"
  .W """"
  .W "/></td>",!
  W "</tr></table></div>",!
 W "</td></tr>",!
 W "</table>",!
 Q
 ;
TSF(PAR) ;
 I $D(@$$^W4GL("P1EZI")@(PAR))!$D(@$$^W4GL("P1EZKI")@(+$$SUG^W4P(PAR)))!$D(@$$^W4GL("P1EZA")@(PAR))!$D(@$$^W4GL("P1EZT")@(PAR)) Q 1
 Q 0
 ;
DESC(SH) ;
 N NODESC S NODESC=$$^%W1DICT("NODESCRIPTION")
 N CD S CD=$P($G(^[$$^W3MAIN]TMPTF($$^%W1JB,2,SH)),"~") I CD="" Q NODESC
 Q $$DESC1(CD)
 ;
DESC1(CD) ;
 N DESC S DESC=""
 N NODESC S NODESC=$$^%W1DICT("NODESCRIPTION")
 I '$D(@$$^W4GL("L1TIP")@("MTK",CD,1)) Q NODESC
 ;
 N I F I=1:1 Q:'$D(@$$^W4GL("L1TIP")@("MTK",CD,I))  D
 .N A S A=$G(^(I))
 .S DESC=DESC_$$H2U^%L1FRM($$SPA^%L1FRM(A))_" " ;"<br>"
 ;
 Q DESC
 ;
PIC(SH) ;
 N PATH,PATHL ;;S PATH="./"_$$GET^%W1PRM("MSD")_"/itp/"
 S PATH=$$WEB^W3MAIN
 S PATH=PATH_$$GET^%W1PRM("MSD")_"/itp/"
 S PATHL=$$WEBL^W3MAIN
 S PATHL=PATHL_$$GET^%W1PRM("MSD")_"/itp/"
 N TYPE S TYPE="jpg"
 N PRE S PRE="pic"
 I $E(SH,1,3)="min" S PRE="min"
 N NOPIC S NOPIC=PRE_"logo."_TYPE
 ;
 D PUT^%W3DEB("W3HZPAR-PIC","SH=SH")
 N PIC S PIC=""
 N CD I SH'["log",SH'["min",SH'["pic" S CD=$P($G(^[$$^W3MAIN]TMPTF($$^%W1JB,2,SH)),"~") I CD="" Q PATH_NOPIC
 I SH["log" S CD=SH
 I SH["min" S CD=$P(SH,"min",2)
 I SH["pic" S CD=$P(SH,"pic",2)
 N PICNAME S PICNAME=PRE_CD_"."_TYPE
 N FLPIC S FLPIC=PATH_PICNAME
 N FLPICL S FLPICL=PATHL_PICNAME
 D PUT^%W3DEB("W3HZPAR-PIC","FLPICL=FLPICL & FLPIC=FLPIC")
 I $$^%L1ZOS(10,FLPICL)<0 Q PATH_NOPIC
 ;
 Q FLPIC
 ;
 ;
TBWAS(STAM) ;
 N I,ST,TBW
 S TBW="~"
 F I=1:1 Q:'$D(^[$$^W3MAIN]TMPORD(JB,I))  D
 .S ST=$G(^(I)) Q:$P(ST,"~")'=0  Q:'$P(ST,"~",2)
 .S TBW=TBW_$P(ST,"~",2)_"~"
 Q TBW
 ;
SHOWGR(N)
 I $L($G(SRCH)) D
 .I $E(SRCH,1,2)="&#" D
 ..S SRCH=$$U2H^%L1FRM(SRCH)
 .I $$^%W1DIR="LTR" S SRCH=$$FUNC^%LCASE(SRCH)
 ;
 W "<div align=""center"">",!
 W "<table width=""90%"" border=""0"" dir="""_$$^%W1DIR_""" id=""TblPrt"" >",!
 I $G(N) W "<tr><th class=""hdit"">"_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(N)))_"</th></tr>"
 N NP,NM,MH,IHTML,I
 S I=0
 S NP="" F  S NP=$O(@$$^W3GL("PAR")@(NP)) Q:NP=""  D
 .N B S B=$G(^(NP)) Q:B=""  N NM,MH,IHTML
 .I $$SUG^W4P(NP)'=N,'$L($G(SRCH)) Q
 .I '$$P1HZTF^W4PARUS(NP) Q
 .I $$NOPAR^W4PRTVW(NP) Q
 .S NM=$P(B,"**"),MH=$P(B,"**",2) S I=I+1
 .S MH=$J(MH,2,2)
 .I $L($G(SRCH)) Q:'$$SRCH(SRCH,NM)
 .N TOSHOW
 .S TOSHOW="setCookie('SYIS"_JB_"',GetScrollY(self),1);parent.location.replace('w3menu.jsp?JB="_JB_"&MSD="_MSD_"&ITEMSHOW="_(NP_"~"_$$CLWEB^%L1FRM(NM)_"~"_MH)_"&CDKV="_N_"&SH="_I_"')"
 .S IHTML="<td width=""80%"">"
 .S IHTML=IHTML_"<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ(14)_";cursor:pointer"""
 .S IHTML=IHTML_" onClick="""_TOSHOW_""""
 .S IHTML=IHTML_" >"_$$H2U^%L1FRM(NM)_"</span><br />"
 .S IHTML=IHTML_"<span style=""color:black; font-size:"_$$^W3FSZ(11)_";"
 .S IHTML=IHTML_"cursor:pointer"" onClick="""_TOSHOW_""">"
 .N I,ST,LINE S ST="" F I=1:1 Q:'$D(@$$^W3GL("L1TIP")@("MTK",NP,I))  D
 ..S LINE=$G(^(I))
 ..S ST=ST_$$SPA^%L1FRM(LINE)_" "
 .S IHTML=IHTML_$$H2U^%L1FRM(ST)
 .S IHTML=IHTML_"</span></td>"
 .S IHTML=IHTML_"<td width=""8%"">"
 .S IHTML=IHTML_"<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ(14)_""">"
 .S IHTML=IHTML_MH_"</span></td>"
 .N PIC S PIC=$$GETPIC^W3ENTER(NP)
 .S IHTML=IHTML_"<td width=""12%""><img src="""_$P(PIC,"~",2)_""" width=""100"" height=""67"" onMouseOver=""openPic1('"_NP_"')"" onMouseOut=""closePic1()"" onClick="""_TOSHOW_""" style=""curdor:pointer""></td>"
 .;;S IHTML=IHTML_"<td width=""10%""><input type=""button"" class=""btn"" value="""_$$^%W1DICT("TOORDER")_"""  onClick=""OrderItem('"_NP_"')"" /></td>"
 .W "<tr "
 .I $$TBWAS[("~"_NP_"~") W " style="""_$$BODYFRAME^W3CSS($$COLOR^W3CSS)_""""
 .W " >"
 .W "<a name=""MA"_NP_""">"_IHTML_"</a></tr>",!
 .W "<tr><td colspan=""3"" height=""3pt"" ><hr></td></tr>",!
 W "</table>",!
 W "</div>",!
 D SCRY
 Q
SCRY ;
 I $G(SCRY) D
 .W "<script>",!
 .W " scrollTo(1,"_SCRY_")",!
 .W "</script>",!
 Q
SRCH(SRCH,NM)
 I $$^%W1DIR="RTL" S NM=$$INV^%L1FRM(NM)
 I $$^%W1DIR="LTR" S NM=$$FUNC^%LCASE(NM)
 I $E(NM,1,$L(SRCH))=SRCH Q 1
 I (" "_NM_" ")[(" "_SRCH_" ") Q 1
 N J,OK,MF S OK=1 F J=1:1:$L(SRCH," ") D  Q:'OK
 .N FND,FND1 S FND=$F(" "_NM," "_$P(SRCH," ",J)) I FND<1 S OK=0 Q
 .S FND1=FND-$L($P(SRCH," ",J))
 .I $D(MF(FND1)) S FND=$F(" "_NM," "_$P(SRCH," ",J),MF(FND1)) I FND<1 S OK=0 Q
 .S MF(FND1)=FND
 Q OK
 
 
 
