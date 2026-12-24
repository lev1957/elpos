W3HZMENU ; [ 21.10.18 08:56 ] [ 17.10.18 12:26 ] [ 16.10.16 12:07 ] 
 ; IN: N - COD KVUZA
 ;     SH + ITEMSHOW - SHOW ITEM PICTURE
 ;     SH - ITEMSHOW - SHOW GROUP AFTER CHOICE
 ;     SH! - ITEMSHOW - SHOW GROUP IF WASN'T CHOICE
 ;     SH=0 - ITEMSHOW -  SHOW GROUP AFTER DELETE LINE IN ORDER
 ;     SH=0 + ITEMSHOW -  SHOW ITEM PICTURE AFTER DELETE LINE IN ORDER
 ; ---------------------------------------------------------
 N (JB,N,%ARG)
 ;
 I '$G(JB),$D(%ARG("JB")) S JB=%ARG("JB")
 Q:'$G(JB)
 S GL="^[$$^W3MAIN]TMPTF($$^%W1JB,TF)"
 S KVZ=$$^W4PARCAT K MTXT
 I $D(@$$^W4GL("P1TFR"))=11,$G(@$$^W4GL("P1TFR")) S KVZ=$$^W4GL("P1TFR") ;--- TAFRIT JOMI
 S MSD=$$GET^%W1PRM("MSD")
 K ^[$$^W3MAIN]TMPTF($$^%W1JB,2),^[$$^W3MAIN]TMPTF($$^%W1JB,3)
 D CRSUG^W3HZTFR
 S LCOD=6 D ^W3SIDKVZ
 S N="" F  S N=$O(^[$$^W3MAIN]TMPTF($$^%W1JB,1,N)) Q:N=""  D SHOWGR(N)
 Q
 .
 ;
MH(NMB,COD) ;
 N PRMHNMB,ZMANK
 S PRMHNMB=NMB S MH=$J($$MH^W4P(COD),2,2)
 Q MH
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
 D PUT^%W3DEB("W3HZMENU-PIC","SH=SH")
 N PIC S PIC=""
 N CD I SH'["log",SH'["min",SH'["pic" S CD=$P($G(^[$$^W3MAIN]TMPTF($$^%W1JB,2,SH)),"~") I CD="" Q PATH_NOPIC
 I SH["log" S CD=SH
 I SH["min" S CD=$P(SH,"min",2)
 I SH["pic" S CD=$P(SH,"pic",2)
 N PICNAME S PICNAME=PRE_CD_"."_TYPE
 N FLPIC S FLPIC=PATH_PICNAME
 N FLPICL S FLPICL=PATHL_PICNAME
 D PUT^%W3DEB("W3HZMENU-PIC","FLPICL=FLPICL & FLPIC=FLPIC")
 I $$^%L1ZOS(10,FLPICL)<0 Q PATH_NOPIC
 ;
 Q FLPIC
 ;
 ;
SHOWGR(N)
 W "<div align=""center"">",!
 W "<a name=""KV"_N_"""></a>",!
 W "<br />",!
 W "<table style=""background-color:white;color:black"" width=""660px"" border=""0"" dir="""_$$^%W1DIR_""" id=""TblPrt"_N_""" >",!
 I $G(N) W "<tr><th class=""hdit"" colspan=""3"" style=""cursor:pointer"" onClick=""ShowGr1('"_N_"')"">"_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(N)))_"</th></tr>"
 I N'=$G(%ARG("KV")) G ESGR
 N NP,NM,MH,IHTML,I
 S I=0
 S NP="" F  S NP=$O(@$$^W4GL("PAR")@(NP)) Q:NP=""  D
 .I $$SUG^W4P(NP)'=N Q
 .W $$NP(NP)
ESGR W "</table>",!
 W "</div>",!
 W "<br />",!
 Q
NP(NP) ;
 N B S B=$G(@$$^W4GL("PAR")@(NP)) Q:B="" ""   N NM,MH,IHTML
 S NM=$P(B,"**"),MH=$P(B,"**",2)
 S MH=$J(MH,2,2)
 ;
 S IHTML="<td width=""80%"">"
 S IHTML=IHTML_$$NPNAME(NP)
 S IHTML=IHTML_$$NPDESC(NP)
 S IHTML=IHTML_"</td><td width=""8%"">"
 S IHTML=IHTML_$$NPMH(NP)
 S IHTTML=IHTML_"</td>"
 I $$PICTURE^W3PRM S IHTML=IHTML_"<td width=""12%"">"_$$NPPIC(NP)_"</td>"
 S IHTML="<tr id=""tr"_NP_""">"_IHTML_"</tr>"
 S IHTML=IHTML_"<tr><td colspan=""3"" height=""3pt"" ><hr></td></tr>"
 Q IHTML
 ;
NPNAME(NP) ;
 N IHTML
 N B S B=$G(@$$^W4GL("PAR")@(NP)) Q:B="" ""
 S NM=$P(B,"**")
 S IHTML="<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""""
 S IHTML=IHTML_" >"_$$H2U^%L1FRM(NM)_"</span><br />"
 Q IHTML
NPDESC(NP) ;
 N IHTML
 S IHTML="<span style=""color:black; font-size:"_$$^W3FSZ(11)_";"">"
 N I,ST,LINE S ST="" F I=1:1 Q:'$D(@$$^W4GL("L1TIP")@("MTK",NP,I))  D
 .S LINE=$G(^(I))
 .I $$^%W1DIR="RTL" S ST=$$SPA^%L1FRM(LINE)_" "_ST Q
 .I $$^%W1DIR="LTR" S ST=ST_$$SPA^%L1FRM(LINE)_" " Q
 S IHTML=IHTML_$$H2U^%L1FRM(ST)
 S IHTML=IHTML_"</span>"
 Q IHTML
NPMH(NP) ;
 N B S B=$G(@$$^W4GL("PAR")@(NP)) Q:B="" ""   N MH
 S MH=$J($P(B,"**",2),2,2)
 N IHTML
 S IHTML="<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"
 S IHTML=IHTML_MH_"</span>"
 Q IHTML
NPPIC(NP) ;
 N PIC,IHTML S PIC=$$GETPIC^W3ENTER(NP)
 S IHTML="<img src="""_$P(PIC,"~",2)_""" width=""100"" height=""67"" onMouseOver=""openPic1('"_NP_"')"" onMouseOut=""closePic1()"" >"
 Q IHTML
GETKV(KV) ;
 N A,B S A=""
 N NP S NP="" F  S NP=$O(@$$^W4GL("PAR")@(NP)) Q:NP=""  D
 .I $$SUG^W4P(NP)'=KV Q
 .I '$$P1HZTF^W4PARUS(NP) Q
 .I $$NOPAR^W4PRTVW(NP)) Q
 .S B=$G(@$$^W4GL("PAR")@(NP)) Q:B=""
 .S A=A_NP_";"
 Q A
 
 
 
 
 
