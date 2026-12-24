W3HZPRTN(N) ; [ 29.11.08 10:58 ] [ 14.11.08 14:40 ] [ 28.10.08 18:33 ]
 ; IN: N - COD KVUZA
 ;     ITEMSHOW - SHOW ITEM PICTURE
 ; ---------------------------------------------------------
 N (JB,NMB,N,MLZ,HZM,MLZR,MLZR1,SOAD,LKHN,SRCH,%ARG,ITEMSHOW,SCRY,MENU)
 ;;S GLRY=1
 S SH=0 I $G(%ARG("SHID")) S SH=$$FINDSH^W3HZORD(%ARG("SHID"))
 ;
 I '$G(JB),$D(%ARG("JB")) S JB=%ARG("JB")
 Q:'$G(JB)
 D KILL^%W3DEB("W3HZPRTN")
 S MSD=$$GET^%W1PRM("MSD")
 S GLRY=$$GET^%W1PRM("GLRY")
 ;;I $G(MSD) S $ZGBLDIR=$$^W3UCI(MSD)
 ;;I $L($G(NMB))<4,'$$^W3MENU S NMB=$$NMB^W3HZMST(JB)
 I $L($G(NMB))<4 S NMB=$$NMB^W3HZMST(JB)
 I $G(SCRH)["<UNDEF" S SRCH=""
 D PUT^%W3DEB("W3HZPRTN","NMB=NMB & N=N &SH=SH & MSD=MSD & SRCH=SRCH &ITEMSHOW=ITEMSHOW & ARG=[%ARG")
 D PUT^%W1PRM("NMB",$G(NMB))
 D PUT^%W1PRM("CDKV",$G(N))
 D PUT^%W1PRM("SRCH",$G(SRCH))
 S PR800=$$GET^%W1PRM("PR800")
 ;;I '$G(NMB)!'$G(N) Q
 I '$G(N),'$L($G(SRCH)),$G(ITEMSHOW)="" Q
 ;
 I $G(ITEMSHOW)="" D
 .K ^[$$^W3MAIN]TMPTF($$^%W1JB,2),^[$$^W3MAIN]TMPTF($$^%W1JB,3)
 ;
P D PUT^%W1PRM("SHOWORD",0)
 D INIT^W3HZTFR
 ;
 I $L($G(ITEMSHOW)) G VW
 ;
 D SHOWGR($G(N)) Q
 ;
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
 I $L($G(ITEMSHOW)),$D(N) D ITEMSHOW(ITEMSHOW,NMB,N,$G(%ARG("SHID"))) S ITEMSHOW=""
 Q
 ;
ITEMSHOW(TXT1,NMB,KV,SHID) ;
 N CD,NM,MH S CD=$P(TXT1,"~")
 S NM=$$CNWEB^%L1FRM($P(TXT1,"~",2))
 S MH=$P(TXT1,"~",3)
 N PR800 S PR800=$$GET^%W1PRM("PR800")
 ;
 D PUT^%W3DEB("W3HZPRTN-ITEMSHOW","TXT1=TXT1 & KV=KV &SHID=SHID & NM=NM & MH=MH &PR800=PR800")
 ;
 W "<div align=""center"" >",!
 W "<table width=""100%"" border=""0"" dir="""_$$^%W1DIR_""" id=""ItemShow"" >",!
 W "<tr><td>"
   W "<table width=""100%"" border=""0"" >"
     W "<tr>",!
       W ?5,"<td align='center'><img src='"_$$PIC("pic"_CD)_"' style='border:2px ridge brown' "_$S('PR800:"width='250px' height='160px'",1:" width='200px' height='120px' ")_"/> </td>",!
     W "</tr>",!
   W "</table>"
 W "</td></tr>",!
 ;
 W "<tr height='30pt'>",!
 N TXT
 S TXT=$$H2U^%L1FRM(NM)_"&nbsp;&nbsp;&nbsp;"_$J(MH,2,2)
 W ?5,"<td style='color:darkbrown;font-size:"_$S($L(NM)<21:$$^W3FSZ(14),1:$$^W3FSZ(12))_";text-align:center' >"_TXT_"</td>",!
 W "</tr>",!
 ;
 W "<tr height='65pt'>",!
 W ?5,"<td style=""color:black"" align=""center"" >"
        W "<textarea id=""txtarid"" rows=""3"" cols=""33"" readonly=""readonly"" style=""background-color:white;font-family:arial,helvetica,sans-serif;font-size:"_$$^W3FSZ(11)_""">"
        W $$DESC1(CD)_"</textarea>"
     W "</td>"
 W "</tr>",!
 ;
 W "<tr>",!
    W "<td align=""center"">" W "<br />"
      D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMITANDBACK"),"parent.tsf.Submit()","color:green",",,,180")
    W "</td>",!
 W "</tr>"
 ;
 I $L($G(SHID)) D
 .W "<tr>",!
 .   W "<td align=""center"">" W "<br />"
 .     D ROUNDBUT^%W1JS("DelRow",$$^%W1DICT("DELETEITEMFROMORDER"),"parent.parent.ord.DelRowOrd('TblOrd','"_SHID_"')","color:black","yl20,20,yellow,180")
 .   W " </td>",!
 .W "</tr>"
 ;
 W "<tr>",!
    W "<td align=""center"">" W "<br />"
      D ROUNDBUT^%W1JS("Back2Menu",$$^%W1DICT("BACK2MENUNOCHOICE"),"Back2Menu("_JB_",'','','"_NMB_"','"_KV_"')","color:red",",,,180")
    W " </td>",!
 W "</tr>"
 ;
 W "</table>",!
 Q
 ;
TSF(PAR) ;
 I $D(^[$$^%W1UCI(JB)]P1EZI(PAR))>9!($D(^[$$^%W1UCI(JB)]P1EZKI(+$$SUG^W4P(PAR)))>9)!($D(^[$$^%W1UCI(JB)]P1EZA(PAR))>9)!($D(^[$$^%W1UCI(JB)]P1EZT(PAR))>9)!($D(^[$$^%W1UCI(JB)]P1EZR(PAR))>9) Q 1
 Q 0
 ;
DESC1(CD) ;
 N DESC S DESC=""
 N NODESC S NODESC=$$^%W1DICT("NODESCRIPTION")
 I '$D(^[$$^%W1UCI(JB)]L1TIP("MTK",CD,1)) Q NODESC
 ;
 N I F I=1:1 Q:'$D(^[$$^%W1UCI(JB)]L1TIP("MTK",CD,I))  D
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
 D PUT^%W3DEB("W3HZPRTN-PIC","SH=SH")
 N PIC S PIC=""
 N CD I SH'["log",SH'["min",SH'["pic" S CD=$P($G(^[$$^W3MAIN]TMPTF($$^%W1JB,2,SH)),"~") I CD="" Q PATH_NOPIC
 I SH["log" S CD=SH
 I SH["min" S CD=$P(SH,"min",2)
 I SH["pic" S CD=$P(SH,"pic",2)
 N PICNAME S PICNAME=PRE_CD_"."_TYPE
 N FLPIC S FLPIC=PATH_PICNAME
 N FLPICL S FLPICL=PATHL_PICNAME
 D PUT^%W3DEB("W3HZPRTN-PIC","FLPICL=FLPICL & FLPIC=FLPIC")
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
 W "<table width=""98%"" border=""0"" dir="""_$$^%W1DIR_""" id=""TblPrt"" >",!
 I $G(N) D
 .W "<tr><th class=""hdit"" colspan="""_$S($$PICTURE^W3PRM:"2",1:"1")_""">"_$$H2U^%L1FRM($G(^[$$^%W1UCI(JB)]PARSUG(N)))_"</th>"
 .W "<th dir=""LTR"" ><a href=""http://www.2order.org"" target=""_blank""><img src=""w3comp.jpg"" border=""0""><span style=""color:"_$$BGHD^W3CSS($$COLOR^W3CSS)_""">Lev Online</span></a></th>"
 .W "</tr>",!
 N NP,NM,MH,IHTML,I
 S I=0
 S TF=2
 ;
 I $L($G(SRCH)) D  S TF=2,SRCH="" K N G T
 .I SRCH?1N.N.".".N,$D(^[$$^%W1UCI(JB)]PAR(SRCH)),$$CODE^W3PRM D  Q
 ..N I1 S I1=0 S N2=SRCH D CTF2
 .;;D CRSUG^W3HZTFR
 .N KV,PAR,I1,N2 S I1=0
 .S KV="" F  S KV=$O(^[$$^%W1UCI(JB)]PARCAT($$^%W1JB,KV)) Q:KV=""  D
 ..S PAR="" F  S PAR=$O(^[$$^%W1UCI(JB)]PARCAT($$^%W1JB,KV,PAR)) Q:PAR=""  D
 ...I '$$SRCH(SRCH,$$SHEM^W4P(PAR)) Q
 ...S N2=PAR D CTF2
 ;
 ;
 I $D(^[$$^%W1UCI(JB)]P1PARSID)>9 D  G T
 .N NP,PRT,MMM,I1,N2
 .S NP="",I1=0 F  S NP=$O(^[$$^%W1UCI(JB)]P1PARSID(N,NP)) Q:NP=""  D
 ..S N2=$G(^(NP)) Q:N2=""
 ..I '$D(^[$$^%W1UCI(JB)]PARCAT($$^%W1JB,N,N2)) Q
 ..D CTF2
 ..S MMM(N2)=""
 .S N2="" F  S N2=$O(^[$$^%W1UCI(JB)]PARCAT($$^%W1JB,N,N2)) Q:N2=""  I '$D(MMM(N2)) D CTF2
 ;
 I $G(^[$$^%W1UCI(JB)]P1PRM("HFNUM"))=2 D  G T ; --- SIDUR NUMERY
 .N N1,N2,I1 S N1="",I1=0 F  S N1=$O(@KVZ@(N1)) Q:N1=""  D
 ..S N2=N1 I KVZ["P1TFR" S N2=$P($G(^(N1)),"\")
 ..D CTF2
 ;
 D INV(KVZ,"^[$$^%W1UCI(JB)]PAR") ; ---->  ^TMPTF1($$^%W1JB) ; ----- SIDUR A-B
 N NN,N2,I1 S NN="",I1=0
 F  S NN=$O(^[$$^W3MAIN]TMPTF1($$^%W1JB,NN)) Q:NN=""  S N1=^(NN) D
 .S N2=N1
 .D CTF2
 ;
 ;
T D PUT^%W3DEB("W3HZPRT","TMPTF=^[$$^W3MAIN]TMPTF($$^%W1JB)")
 K ^[$$^W3MAIN]TMPTF1($$^%W1JB)
 ;
 N I F I=1:1 Q:'$D(@$$^W3TMPTF@($$^%W1JB,2,I))  D
 .N TXT S TXT=$G(^(I)),CD=$P(TXT,"~")
 .D VIEWGRP(CD)
 ;
 W "</table>",!
 W "</div>",!
 D SCRY
 Q
VIEWGRP(NP) ;
 Q:$G(NP)=""
 N B S B=$G(@$$^W4GL("PAR")@(NP)) Q:B=""  N NM,MH,IHTML
 I $G(N),$$SUG^W4P(NP)'=N,'$L($G(SRCH)) Q
 ;;I '$$P1HZTF^W4PARUS(NP) Q
 I $G(@$$^W4GL("W3PAR")@(NP))=0 Q
 I $$GET^%W1PRM("TFR"),$G(@$$^W4GL("W3PAR")@(NP))'[$$GET^%W1PRM("TFR") Q
 S NM=$P(B,"**"),MH=$$MH($G(NMB),NP) ;$P(B,"**",2)
 S MH=$J(MH,2,2)
 ;
 N TOSHOW
 S TOSHOW="setCookie('SYIS"_JB_"',GetScrollY(self),1);parent.location.replace('w3mnp.jsp?JB="_JB_"&MSD="_MSD_"&CODE="_$$GET^%W1PRM("CODE")_"&PR800="_$$GET^%W1PRM("PR800")_"&ITEMSHOW="_(NP_"~"_$$CLWEB^%L1FRM(NM)_"~"_MH)_"&CDKV="_$G(N)_"&SH="_I_"')"
 ;
 I '$$TSF(NP) D
 .S TOSHOW="OrdShow("_JB_",'"_NMB_"','0~"_NP_"~"_$$CLWEB^%L1FRM(NM)_"~"_MH_"',"_+$G(I)_",'"_$G(N)_"')"
 ; --------- NAME
 S IHTML="<td width=""80%"" onClick="""_TOSHOW_""" style=""cursor:pointer"">"
 S IHTML=IHTML_"<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""""
 S IHTML=IHTML_" >"_$$H2U^%L1FRM(NM)_"</span><br />"
 ; --------- DESC
 S IHTML=IHTML_"<span style=""color:black; font-size:"_$$^W3FSZ(11)_""">"
 N II,ST,LINE S ST="" F II=1:1 Q:'$D(@$$^W4GL("L1TIP")@("MTK",NP,II))  D
 .S LINE=$G(^(II))
 .I $$^%W1DIR="RTL" S ST=$$SPA^%L1FRM(LINE)_" "_ST Q
 .I $$^%W1DIR="LTR" S ST=ST_$$SPA^%L1FRM(LINE)_" " Q
 S IHTML=IHTML_$$H2U^%L1FRM(ST)
 S IHTML=IHTML_"</span></td>"
 ; ---------- MH
 S IHTML=IHTML_"<td width="""_$S($$PICTURE^W3PRM:"8%",1:"20%")_""">"
 S IHTML=IHTML_"<span style=""color:"_$$BGHD^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" onClick="""_TOSHOW_""" >"
 S IHTML=IHTML_MH_"</span></td>"
 ; --------- PIC
 I $$PICTURE^W3PRM D
 .N PIC S PIC=$$GETPIC^W3ENTER(NP)
 .S IHTML=IHTML_"<td width=""12%""><img src="""_$P(PIC,"~",2)_""" width=""100"" height=""67"" onMouseOver=""openPic1('"_NP_"')"" onMouseOut=""closePic1()"" onClick="""_TOSHOW_""" style=""cursor:pointer""></td>"
 ;
 W "<tr "
 I $$TBWAS[("~"_NP_"~") W " style="""_$$BODYFRAME^W3CSS($$COLOR^W3CSS)_""""
 W " id=""tr"_NP_""""
 W " >"
 W "<a name=""MA"_NP_""">"_IHTML_"</a></tr>",!
 W "<tr><td colspan=""3"" height=""3pt"" ><hr></td></tr>",!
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
 .N SRCW S SRCW=$P(SRCH," ",J)
 .I SRCW["qpceeiu" S SRCW="qpc"
 .I SRCW["qpceiu" S SRCW="qpc"
 .N FND,FND1 S FND=$F(" "_NM," "_SRCW) I FND<1 S OK=0 Q
 .S FND1=FND-$L(SRCW)
 .I $D(MF(FND1)) S FND=$F(" "_NM," "_SRCW,MF(FND1)) I FND<1 S OK=0 Q
 .S MF(FND1)=FND
 Q OK
