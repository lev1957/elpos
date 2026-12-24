W3HZPRTN(N) ; [ 11.10.26 02:29 ] [ 19.05.26 15:52 ] [ 07.04.26 04:32 ] 
 ; IN: N - COD KVUZA
 ;     SHID - EDIT LINE SHID
 ;     ITEMSHOW - SHOW ITEM PICTURE
 ; ---------------------------------------------------------
 N (JB,NMB,N,MLZ,HZM,MLZR,MLZR1,SOAD,LKHN,SRCH,%ARG,ITEMSHOW,SCRY,MENU)
 I '$G(N) S N=$$GET^%W1PRM("CDKV")
 I 'N S N=$$FIRSTGR^W3HZTFR
 ;
 I $L($G(%ARG("SRCH"))) D PUT^%W1PRM("SRCH",%ARG("SRCH"))
 ;
 I $G(%ARG("SHOW"))=0 Q
 ;
 S SRCH=""
 I $L($G(%ARG("SRCH")))=0,$L($$GETP^%W1PRM("SRCH")) D
 .S SRCH=$$GETP^%W1PRM("SRCH")
 ;
 D KILL^%W1PRM("SRCH")
 ;
 S SH=0 I $G(%ARG("SHID")) S SH=$$FINDSH^W3HZORD(%ARG("SHID"))
 ;
 I '$G(JB),$D(%ARG("JB")) S JB=%ARG("JB")
 Q:'$G(JB)
 ;
 D TMPTF,TMPORD
 D KILL^%W3DEB("W3HZPRTN")
 S MSD=$$GET^%W1PRM("MSD")
 S GLRY=$$GET^%W1PRM("GLRY")
 ;
 I $$^W3CLOSEM(MSD) D  S OK=0 Q
 . W "<script>",!
 . W "MsgA(""DELIVERYNOTWORK"")",!
 . ;;W "Msg(""DELIVERYNOTWORK"","""",""font-size:"_$$^W3FSZ(20)_";background-color:red;color:white"","""","""",72,72)",!
 . W "</script>",!
 ;
 I $$^W4MSD($G(NMB)) S NMB=$$NMB^W3HZMST(JB)
 I $G(SCRH)["<UNDEF" S SRCH=""
 D PUT^%W3DEB("W3HZPRTN","NMB=NMB & N=N &SH=SH & MSD=MSD & SRCH=SRCH &ITEMSHOW=ITEMSHOW & ARG=[%ARG")
 D PUT^%W1PRM("NMB",$G(NMB))
 I $G(N) D PUT^%W1PRM("CDKV",$G(N))
 ;
 ;;D PUT^%W1PRM("SRCH",$G(SRCH)) ; --- 24/01/17
 ;
 S PR800=$$GET^%W1PRM("PR800")
 ;;I '$G(NMB)!'$G(N) Q
 I '$G(N),'$L($G(SRCH)),$G(ITEMSHOW)="" D  Q:'$G(N)
 .N NN,KV S NN="",KV=""
 .F  S NN=$O(@$$^W4MAIN("TMPTF")@(1,NN)) Q:NN=""  S KV=$G(^(NN,"KV")) Q:KV
 .I KV S N=KV
 ;
 I $G(ITEMSHOW)="" D
 .K @TMPTF@(2),@TMPTF@(3)
 ;
P D PUT^%W1PRM("SHOWORD",0)
 D INIT^W3HZTFR
 ;
 I $G(SRCH)=0,$G(ITEMSHOW)="" S ITEMSHOW="0"
 ;
 I $L($G(ITEMSHOW)) D VIEW G END ; ---- PROCESSING CHOICED ITEM
 ;
 D SHOWGR($G(N))
 ;
END Q
 ;
TMPORD S TMPORD="^[$$^W3MAIN]TMPORD(JB)"
 Q
 ;
TMPTF S TMPTF="^[$$^W3MAIN]TMPTF($$^%W1JB)"
 Q
 ;
CTF2 S I1=I1+1
 S ZMANK=$$ZMANK
 N MH D TMPTF
 S MH=$$MH($G(NMB),N2)
 S @TMPTF@(2,I1)=N2_"~"_$$HBR^%L1FRM($$SPA^%L1FRM($$SHEM^W4P(N2)),24)_"~"_$J(MH,2,2)
 Q
 ;
INV(KVZ,GL,KV) ;
 D INV^W3SIDKVZ(KVZ,GL,KV)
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
 ;
VIEW ;
 I $L($G(ITEMSHOW)),$D(N) D
 .D ITEMSHOW(ITEMSHOW,NMB,N,$G(%ARG("SHID")))
 .S ITEMSHOW="",SRCH=""
 Q
 ;
 ;
ITEMSHOW(TXT1,NMB,KV,SHID) ;
 N CD,NM,MH,TXT
 S CD=$P(TXT1,"~")
 S NM=$$CNWEB^%L1FRM($P(TXT1,"~",2))
 S NM=$$RPL^%L1FRM(NM,"()","")
 S NM=$$RPL^%L1FRM(NM,"[]","")
 S MH=$P(TXT1,"~",3)
 N PR800 S PR800=$$GET^%W1PRM("PR800")
 ;
 D PUT^%W3DEB("W3HZPRTN-ITEMSHOW","TXT1=TXT1 & KV=KV &SHID=SHID & NM=NM & MH=MH &PR800=PR800")
 ;
 ;;W "<div align=""center"" style=""position:absolute;top:0px;width:95%"
 W "<div align=""center"" style=""top:0px;width:95%"
 W """ >",!
 N WDT S WDT=98 I CD=0 S WDT=55
 W "<table width="""_WDT_"%"" border=""0"" dir="""_$$^%W1DIR_""" id=""ItemShow"" >",!
 ;
 I CD'=0 D
 .W "<tr>"
 .W " <td>"
 .  W "<table width=""98%"" border=""0"" dir="""_$$^%W1DIR_""" >"
 .    W "<tr class=""hditemshow"" >",!
 .     S TXT=$$H2U^%L1FRM(NM)_"&nbsp;&nbsp;&nbsp;"
 .     N MH1 S MH1=MH
 .     I $$GETP^%W1PRM("LMAM") D
 .     .S MH1=$J(MH1*100/(100+$$GETP^%W1PRM("AHMAM")),2,2)
 .     S TXT=TXT_$J(MH1,2,2)
 .     W ?5,"<td style=""text-align:center"" "
 .           W "dir='"_$$^%W1DIR_"'"
 .       W " >"_TXT_"</td>",!
 .     ;
 .     W ?5,"<td align=""center"">"
 .     D
 .     .N PIC S PIC=$$PICTURE(CD,"pic")
 .     .I $$SHOWPIC,$L(PIC) W $$IMG(CD,"")
 .     .I '$$SHOWPIC!'$L(PIC) W "&nbsp;"
 .     W "</td>",!
 .     ;
 .    W "</tr>",!
 .  W "</table>"
 .W " </td>",!
 .W "</tr>",!
 .;
 .W "<tr>",!
 .N CLDETITS S CLDETITS=$$PRM^W3IMG("FGDETITS")
 .I CLDETITS?.P S CLDETITS="black"
 .W ?5,"<td class=""desc"" align=""center"" style=""padding:20px;color:"_CLDETITS_""" >"
 .       W $$DESC1(CD)
 .    W "</td>",!
 .W "</tr>",!
 ;
 I CD=0 D
 .W "<tr>",!
 . W "<td align=""center"" >",!
 .  W " <span class=""hditemshow"">"_$$^%W1DICT("ITEMNAME")_"</span><br>",!
 .  W "  <input type=""text"" id=""itemid"" size=""18"" maxlength=""18"""
 .  W "   style=""font-size:"_$$^W3FSZ(11)_""""
 .  W "   value="""_$$ITEMNAME(SHID)_""" "
 .  W "  />"
 . W "</td>",!
 .W "</tr>",!
 .
 .W "<tr>",!
 . W "<td align=""center"" >",!
 .  W " <span class=""hditemshow"">"_$$^%W1DICT("PRICE")_"</span><br>",!
 .  W "  <input type=""text"" id=""priceid"" size=""5"" maxlength=""6"""
 .  W "   style=""font-size:"_$$^W3FSZ(11)_""""
 .  W "   onClick=""this.select()"" "
 .  W "   value="""_$$PRICE(SHID)_""" "
 .  W "  />"
 . W "</td>",!
 .W "</tr>",!
 ;
 I $D(@$$^W4GL("P1EZH")@(CD))>9 D
 .W "<tr><td align=""center"">"
 .W "<select id=""ezh"" style=""font-size:"_$$^W3FSZ(16)_""" >",!
 .W "<option value=""0"">"_$$^%W1DICT("CHOICECMNT")_"</option>",!
 .N N,CMNT S N="" F  S N=$O(@$$^W4GL("P1EZH")@(CD,N)) Q:N=""  D
 ..S CMNT=$G(@$$^W4GL("P1CODH")@(N))
 ..W "<option value="""_N_""">"_$$H2U^%L1FRM(CMNT)_"</option>",!
 .W "</select>",!
 .W "</td></tr>",!
 ;
 W "<tr>",!
  W "<td align=""center"" >",!
   W "<span class=""hditemshow"">"_$$^%W1DICT("COMMENT2KITCHEN")_"</span><br>",!
   W "<textarea id=""cmntid"" cols=""25"" rows=""4"" " 
   W " onClick=""ClickCmnt(this)"" "
   W " style=""font-size:"_$$^W3FSZ(11)_""">"
   W $$COMMENT(SHID)
   W "</textarea>"
  W "</td>",!
 W "</tr>",!
 ;
 W "<tr>",!
   W "<td align=""center"">"
    W "<span class=""hditemshow"">"_$$^%W1DICT("QUANTITY"),"</span><br />",!
    W "<select id=""qnid"""
     I $$MVC2^W3HZMST(JB,+$E(SHID,4,10)) W " disabled=""disabled"" "
    W " >",!
    N MXQN S MXQN=$G(@$$^W4PRM@("KOLMAX"))
    I MXQN<99 S MXQN=99
    ;
    F I=1:1:MXQN D
    .W "<option value="""_I_""""
    .I +I=+$P(TXT1,"~",4) W " selected=""selected"""
    .W " >"_I_"</option>",!
    W "</select>",!
   W "</td>",!
 W "</tr>",!
 W "</table>",! 
 W "</div>",!
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" id=""DivBtn"" >",!
 W "<table width="""_WDT_"%"" border=""0"" dir="""_$$^%W1DIR_""" align=""center"" id=""ItemBtn"" >",!
 W "<tr>",!
    W "<td align=""center"" id=""btn"" >" W "<br />"
      N SUBMIT S SUBMIT="parent.tsf.Submit()"
      I CD=0 S SUBMIT="Submit0()"
      D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMITANDBACK"),SUBMIT,"color:green;font-weight:bold",",,,200")
    W "</td>",!
 W "</tr>"
 ;
 I '$L($G(SHID)),$$SET2ORD^W4PRM D
 .W "<tr>",!
 .   W "<td align=""center"">" W "<br />"
 .     N SUBMIT S SUBMIT="parent.tsf.Submit('1')"
 .     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMITITEMSET"),SUBMIT,"color:darkgreen;font-weight:bold",",,,200")
 .   W "</td>",!
 .W "</tr>"
 ;
 I $L($G(SHID)) D  ; -- EDIT
 .W "<tr>",!
 .   W "<td align=""center"">" W "<br />"
 .     D ROUNDBUT^%W1JS("DelRow",$$^%W1DICT("DELETEITEMFROMORDER"),"parent.parent.ord.DelRowOrd('TblOrd','"_SHID_"')","color:black;font-weight:bold","yl20,20,yellow,200")
 .   W " </td>",!
 .W "</tr>"
 ;
 W "<tr>",!
    W "<td align=""center"">" W "<br />"
      D ROUNDBUT^%W1JS("Back2Menu",$$^%W1DICT("BACK2MENUNOCHOICE"),"Back2Menu("_JB_",'','','"_NMB_"','"_KV_"')","color:red;font-weight:bold",",,,200")
    W " </td>",!
 W "</tr>"
 ;
 ;;I $G(@$$^W4PRM@("INPCODE")) D
 .W "<tr>"
 .  W "<td align=""center"">" 
 .   W "<br>"
 .   D ROUNDBUT^%W1JS("virtkbtn",$$^%W1DICT("SHOWVIRTKB"),"VirtKB()","color:blue;font-weight:bold",",,,200")
 .   W "<br><span id=""virtmsg"" style=""color:brown;"_$$FONTFM^W3CSS_"""></span>"
 .  W "</td>"
 . W "</tr>",!
 ;
 ;;I '$G(@$$^W4PRM@("INPCODE")) D PUT^%W1PRM("VIRTKB",1)
 W "<tr><td style=""text-align:center;color:red;font-weight:bold"" >"
  W $$^%W1DICT("TOVIEWVIRTKBPRESSONFIELD")
 W "</td></tr>",!
 ;
 D PUT^%W1PRM("VIRTKB",1)
 W "</table>",!
 ;
 W "</div>",!
 Q
 ;
 ;
TSF(PAR) ;
 N SUG S SUG=+$$SUG^W4P(PAR)
 I $D(@$$^W4GL("P1EZI")@(PAR))>9!($D(@$$^W4GL("P1EZKI")@(SUG))>9) Q 1
 I $D(@$$^W4GL("P1EZA")@(PAR))>9!($D(@$$^W4GL("P1EZT")@(PAR))>9) Q 1
 I $D(@$$^W4GL("P1EZR")@(PAR))>9 Q 1
 Q 0
 ;
DESC1(CD,NOSHOW,ENG) ;
 N DESC S DESC=""
 N NODESC S NODESC=$$^%W1DICT("NODESCRIPTION")
 I $G(NOSHOW) S NODESC="&nbsp;"
 ;
 N OK S OK=0
 N I F I=1:1 Q:'$D(@$$^W4GL("L1TIP")@("MTK",CD,I))  D
 .N A S A=$G(^(I)) I A'?.P S OK=1
 .S DESC=DESC_$$SPA^%L1FRM(A)_" "
 ;
 I DESC[" == " D
 .I '$G(ENG) S DESC=$P(DESC," == ") Q
 .S DESC=$P(DESC," ==")
 ; 
 S DESC=$$H2U^%L1FRM(DESC)
 ;
 N HRA S HRA=$$SPA^%L1FRM($$HRA^W4P(CD))
 I $L(HRA) S DESC="["_$$H2U^%L1FRM(HRA)_"] "_DESC
 I 'OK Q NODESC
 Q $$RPL^%L1FRM(DESC,"_","<BR>")
 ;
 ;
PIC(SH) ;
 D TMPTF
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
 N CD I SH'["log",SH'["min",SH'["pic" S CD=$P($G(@TMPTF@(2,SH)),"~") I CD="" Q PATH_NOPIC
 I SH["log" S CD=SH
 I SH["min" S CD=$P(SH,"min",2)
 I SH["pic" S CD=$P(SH,"pic",2)
 N PICNAME S PICNAME=PRE_CD_"."_TYPE
 N FLPIC S FLPIC=PATH_PICNAME
 N FLPICL S FLPICL=PATHL_PICNAME
 D PUT^%W3DEB("W3HZPRTN-PIC","FLPICL=FLPICL & FLPIC=FLPIC")
 ;;I $$^%L1ZOS(10,FLPICL)<0 Q PATH_NOPIC
 I '$$EXIST^%L1ZOS(FLPICL) Q PATH_NOPIC
 ;
 Q FLPIC
 ;
 ;
ITEMNAME(SHID)
 D TMPORD
 I $G(SHID)="" Q "&nbsp;"
 N SH S SH=$$FINDSH^W3HZORD(SHID) Q:'SH "&nbsp;"
 Q $$H2U^%L1FRM($P($G(@TMPORD@(SH)),"~",3))
 ;
PRICE(SHID)
 D TMPORD
 I $G(SHID)="" Q "&nbsp;"
 N SH S SH=$$FINDSH^W3HZORD(SHID) Q:'SH "&nbsp;"
 Q $$H2U^%L1FRM($P($G(@TMPORD@(SH)),"~",4))
 ;
COMMENT(SHID)
 D TMPORD
 I $G(SHID)="" Q "&nbsp;"
 N SH S SH=$$FINDSH^W3HZORD(SHID) Q:'SH "&nbsp;"
 ;;Q $$H2U^%L1FRM($P($G(@TMPORD@(SH)),"~",7))
 Q $$H2U^%L1FRM($$CMST^W3HZMST(JB,SH))
 ;
 ;
TBWAS(STAM) ;
 N I,ST,TBW D TMPORD
 S TBW="~"
 F I=1:1 Q:'$D(@TMPORD@(I))  D
 .S ST=$G(^(I)) Q:$P(ST,"~")'=0  Q:'$P(ST,"~",2)
 .S TBW=TBW_$P(ST,"~",2)_"~"
 Q TBW
 ;
 ;
SHOWGR(N) ;--------- SHOW GROUP OF ITEMS ( N - GROUP CODE )
 I $L($G(SRCH)) D
 .I $E(SRCH,1,2)="&#" D
 ..S SRCH=$$U2H^%L1FRM(SRCH)
 .I $$^%W1DIR="LTR" S SRCH=$$FUNC^%LCASE(SRCH)
 ;
 W "<div align=""center"" "
 W ">",!
 W "<table width=""98%"" border=""0"" dir="""_$$^%W1DIR_""" id=""TblPrt"" >",!
 ;
 I $G(N) D
 .D KOTGR(N) ; --- IMG
 .
 .I '$D(MSD) S MSD=$$GET^%W1PRM("MSD")
 .
 .I $D(^[$$^W3MAIN]W3SALEMSG(MSD)) D  ; --- MARQUEE
 ..N SPAN S SPAN=4 I $$CODE^W3PRM'=2 S SPAN=SPAN-1
 ..I '$$SHOWPIC S SPAN=SPAN-1
 ..W "<tr><td colspan="""_SPAN_""">" D SALEMSG W "</td></tr>",!
 .
 .I $$SPA^%L1FRM($$CMNT^W3PARSUG(N))'="" D  ; --- COMMENT TO GROUP
 ..N SPAN S SPAN=3 I $$CODE^W3PRM'=2 S SPAN=SPAN-1
 ..I '$$SHOWPIC S SPAN=SPAN-1
 ..W "<tr><td colspan="""_SPAN_""" "
 ..W "style=""color:red;font-size:"_$$^W3FSZ(12)_";"_$$FONTFM^W3CSS
 ..W ";text-align:center;font-weight:bold"
 ..W """ >"
 .. W $$H2U^%L1FRM($$CMNT^W3PARSUG(N))
 ..W "</td></tr>"
 .
 .I $$HKBEEF^W3PRM D
 ..N SPAN S SPAN=4 I $$CODE^W3PRM'=2 S SPAN=SPAN-1
 ..I '$$SHOWPIC S SPAN=SPAN-1
 ..W "<tr><td colspan="""_SPAN_""" "
 ..W "style=""color:red;font-size:"_$$^W3FSZ(12)_";"_$$FONTFM^W3CSS
 ..W """ >"
 .. W $$^%W1DICT("ALLSUMSAPPROXIMATE")
 ..W "</td></tr>"
 .
 .W "<tr>"
 .I $$CODE^W3PRM=2 W "<td></td>"
 .W " <td class=""hdpress"">"_$$^%W1DICT("PRESSONITEMNAME")_"</td>"
 .W " <td></td>",!
 .I '$$SHOWPICGR W "<td></td>"
 .W "</tr>",!
 ;
 N NP,NM,MH,IHTML,I
 S I=0
 S TF=2
 ;
 D SEDERGR
 ;
T D PUT^%W3DEB("W3HZPRT","TMPTF=^[$$^W3MAIN]TMPTF($$^%W1JB)")
 ;
 N I F I=1:1 Q:'$D(@TMPTF@(2,I))  D
 .N TXT S TXT=$G(^(I)),CD=$P(TXT,"~")
 .D VIEWGRP(CD)
 ;
 W "</table>",!
 W "</div>",!
 ;
 N BDKTIME
 S BDKTIME=$$^W3VLDTM($ZD($H,"DDMMYY"),$$T^%L1TIME($P($H,",",2)+1000))
 D PUT^%W3DEB("W3HZPRTN","BDKTIME=BDKTIME")
 ;
 I $$GET^%W1PRM("NEWPAGE") D  ; --- FIRST TIME
 .D PUT^%W1PRM("NEWPAGE",0)
 .
 .I $$^W3HZMH(JB) D  Q  ; -- PRICE OFFER MESSAGE
 ..W "<script>",!
 .. W "Msg(""PRCOFR"","""",""font-size:"_$$^W3FSZ(20)_";background-color:yellow"","""",""200"",72,72)",!
 ..W "</script>",!
 .
 .I BDKTIME=-3 D  ; -- MESSAGE "RESTAURANT CLOSED "
 ..W "<script>",!
 .. W "Msg(""FUTDAT"","""",""font-size:"_$$^W3FSZ(20)_";background-color:red;color:white"","""","""",72,72)",!
 ..W "</script>",!
 ;
 Q  ; --------------- END BODY
 ;
 ;
KOTGR(N) ;
 W "<tr class=""tdth"">",!
 ;
 W " <td class=""hdgrit"" "
   W "colspan="""_$S($$CODE^W3PRM=2&$$SHOWPIC:3,$$CODE^W3PRM=2!$$SHOWPIC:"2",1:"1")
 W " "">"
 ;
 I $$^W3HZMH(JB) D
 .W "<span style=""color:red;width=12%;font-size:"_$$^W3FSZ(14)_";"
 .   W $$FONTFM^W3CSS_""" >"_$$^%W1DICT("PRICEOFFER")
 .W "</span>&nbsp;&nbsp;&nbsp;&nbsp;"
 ;
 W $$H2U^%L1FRM($$SUGN^W3SIDKVZ(N))
 W " </td>",!
 ;
 I $$SHOWPICGR D  ; -- SHOW PIC FOR GROUP
 .W "<td align=""center"" ><img src="""_$$PICTURE(N,"gr")_""" border=""0""></td>"
 ;
 I '$$SHOWPICGR D
 .W "<td dir=""LTR"" align=""left"" >"
 .W " <a href="""_$$SITE^W3MAIN_"/mumps-examples/jsp/w3site.jsp?MAIN=1"" target=""_blank"">"
 .W "  <span style=""color:"_$$FGLEV^W3CSS($$COLOR^W3CSS)_""">"
 .       W "Lev Online</span>"
 .W " </a>"
 .W "</td>"
 W "</tr>",!
 Q
 ;
 ;
SEDERGR ; --> ^TMPTF
 N NP,NM,MH,IHTML,I
 S I=0
 S TF=2
 ;
 S SRCH=$$SPA^%L1FRM($G(SRCH))
 I $L($G(SRCH)),SRCH'=0 D  S TF=2,SRCH="" K N G ESDR ; -- SEARCH
 .I $$ISNUM^%L1FRM(SRCH),$D(@$$^W4GL("PAR")@(SRCH)) D  Q
 ..N I1 S I1=0 S N2=SRCH D CTF2
 .N KV,PAR,I1,N2 S I1=0
 .S KV="" F  S KV=$O(@$$^W4PARCAT@(KV)) Q:KV=""  D
 ..S PAR="" F  S PAR=$O(@$$^W4PARCAT@(KV,PAR)) Q:PAR=""  D
 ...I '$$SRCH(SRCH,$$SHEM^W4P(PAR)) Q
 ...S N2=PAR D CTF2
 ;
 ;
 I $D(@$$^W4GL("P1PARSID"))>9 D  G ESDR ;--- LESADER LEFI P1PARSID
 .N NP,PRT,MMM,I1,N2
 .
 .S NP="",I1=0 F  S NP=$O(@$$^W4GL("P1PARSID")@(N,NP)) Q:NP=""  D
 ..S N2=$G(^(NP)) Q:N2=""
 ..I '$D(@$$^W4PARCAT@(N,N2)) Q
 ..D CTF2
 ..S MMM(N2)=""
 .
 .S N2="" F  S N2=$O(@$$^W4PARCAT@(N,N2)) Q:N2=""  D
 ..I '$D(MMM(N2)) D CTF2
 ;
 ;
 I $G(@$$^W4GL("P1PRM")@("HFNUM"))=2 D  G ESDR ; --- SIDUR NUMERY
 .N N1,N2,I1 S N1="",I1=0 F  S N1=$O(@KVZ@(N,N1)) Q:N1=""  D
 ..S N2=N1 I KVZ["P1TFR" S N2=$P($G(^(N1)),"\")
 ..D CTF2
 ;
 D INV(KVZ,$$^W4GL("PAR"),N) ; ---->  ^TMPTF1($$^%W1JB) ; ----- SIDUR A-B
 N NN,N2,I1 S NN="",I1=0
 F  S NN=$O(^[$$^W3MAIN]TMPTF1($$^%W1JB,NN)) Q:NN=""  S N1=^(NN) D
 .S N2=N1
 .D CTF2
 ;
ESDR K @$$^W4MAIN("TMPTF1")
 Q
 ;
 ;
VIEWGRP(NP) ;---- SHOW ITEM (NP) FROM GROUP
 Q:$G(NP)=""
 N A
 I $G(N),$$SUG^W4P(NP)'=N,'$L($G(SRCH)) Q
 ;
 I $$NOPAR^W4PRTVW(NP) Q
 I $$GET^%W1PRM("TFR"),(","_$G(@$$^W4GL("W3PAR")@(NP,"TFR"))_",")'[(","_$$GET^%W1PRM("TFR")_",") Q
 I $D(@$$^W4GL("W3PAR")@(NP,"SHAA")) Q:$$NOSHAA1^W3HZTFR(^("SHAA"))
 I $G(@$$^W4GL("W3PAR")@(NP,"DAYS")),'$E(^("DAYS"),$$^%L1DC($H,8)) Q
 N STR S STR=$$SPA^%L1FRM($$STREET^W3HZMST(JB))
 N MSDPRT S MSDPRT=$G(@$$^W4GL("W4MSDPRT")@(NP))
 I STR,STR?1N.N,MSDPRT,MSDPRT'=STR Q
 ;
 W "<tr "
 I $$TBWAS[("~"_NP_"~") W " style="""_$$BGCHOOS^W3CSS_""""
 W " id=""tr"_NP_""""
 W " >"
 ;;W " <a name=""MA"_NP_""">"_$$IHTML(NP)_"</a>"
 W $$IHTML(NP)
 W "</tr>",!
 ;
 ;----- LINE ---
 W "<tr><td colspan=""3"" height=""3pt"" >"
  W "<hr style=""border-style:dotted;color:"_$$FGLINE^W3CSS_""">"
 W "</td></tr>",!
 Q
 ;
IHTML(NP)
 N B S B=$G(@$$^W4GL("PAR")@(NP)) Q:B="" ""  N NM,MH,IHTML
 S NM=$P(B,"**"),MH=$$MH($G(NMB),NP) ;$P(B,"**",2)
 S MH=$J(MH,2,2)
 ;
 N TOSHOW
 I '$$FAST^W3PRM!$$TSF(NP) D
 .;;S TOSHOW="setCookie('SYIS"_JB_"',GetScrollY(self),1);parent.location.replace('w3mnp.jsp?JB="_JB_"&MSD="_MSD_"&CODE="_$$GET^%W1PRM("CODE")_"&PR800="_$$GET^%W1PRM("PR800")_"&ITEMSHOW="_(NP_"~"_$$CLWEB^%L1FRM(NM)_"~"_MH)_"&CDKV="_$G(N)_"&SH="_I_"')"
 .S TOSHOW="ToItemShow('"_$$GETP^%W1PRM("CODE")_"','"_(NP_"~"_$$CLWEB^%L1FRM(NM)_"~"_MH)_"','"_$G(N)_"','"_I_"')"
 ;
 I $$FAST^W3PRM,'$$TSF(NP) D
 .N TXT1 S TXT1="0~"_NP_"~"_NM_"~"_MH_"~1"
 .S TOSHOW="setCookie('SYIS"_JB_"',GetScrollY(self),1);OrdShow('"_$$CLWEB^%L1FRM(TXT1)_"')"
 ;
 S IHTML=""
 ;
 ; ------ CODE ------
 I $$CODE^W3PRM=2 D
 .S IHTML=IHTML_"<td width=""10%"" onClick="""_TOSHOW_""" style=""cursor:pointer"">"
 .S IHTML=IHTML_" <span style=""color:"_$$FGCD^W3CSS_";font-size:"_$$FONTCD^W3CSS_";"
 .;;I $$FONTCD^W3CSS<14 S IHTML=IHTML_";font-weight:bold"
 .S IHTML=IHTML_""" >"_NP_"</span><br />"
 ;
 N WD S WD=80
 I $$CODE^W3PRM=2 S WD=WD-10
 I $$SHOWPIC S WD=WD-10
 ;
 ; ---- NAME ---
 N NM1 S NM1=NM S NM1=$$RPL^%L1FRM(NM1,"()","") S NM1=$$RPL^%L1FRM(NM1,"[]","")
 S IHTML=IHTML_"<td width="""_WD_"%"" onClick="""_TOSHOW_""" "
 S IHTML=IHTML_" style=""cursor:pointer"">"
 S IHTML=IHTML_"  <span class=""items"""
 S IHTML=IHTML_"  >"_$$H2U^%L1FRM(NM1)_"</span>"
 ;
 ; --------- DESC
 N DESC S DESC=$$DESC1(NP,1)
 ;
 I DESC'="",DESC'="&nbsp;" D
 .S IHTML=IHTML_"<br><span class=""desc"">"
 .S IHTML=IHTML_DESC
 .S IHTML=IHTML_"</span>"
 ;
 S IHTML=IHTML_"</td>"
 ;
 ; ---------- MH
 S IHTML=IHTML_"<td width="""_$S($$SHOWPIC:"6%",1:"20%")_""">"
 S IHTML=IHTML_"<span class=""itemh"" "
 S IHTML=IHTML_" onClick="""_TOSHOW_""" >"
 N MH1 S MH1=MH
 I $$GETP^%W1PRM("LMAM") S MH1=MH*100/(100+$$GETP^%W1PRM("AHMAM"))
 S IHTML=IHTML_$J(MH1,2,2)_"</span></td>"
 ;
 ; --------- PIC
 I $$SHOWPIC D
 .S IHTML=IHTML_"<td width=""20%"">"_$$IMG(NP,TOSHOW)_"</td>"
 ;
 Q IHTML
 ;
 ;
IMG(NP,TOSHOW) ;
 N IMG,PIC
 S PIC=$$PICTURE(NP,"pic")
 I PIC?.P Q "&nbsp;"
 ;
 S IMG=" <img src="""_PIC_""" width=""100"" height=""67"" "
 S IMG=IMG_"  onMouseOver=""openPic1('"_NP_"')"" "
 S IMG=IMG_"  onMouseOut=""closePic1()"" "
 ;
 I $L($G(TOSHOW)) D
 .S IMG=IMG_"onClick="""_TOSHOW_""" "
 .S IMG=IMG_"  style=""cursor:pointer"" "
 ;
 S IMG=IMG_" />"
 Q IMG
 ;
PICTURE(N,PRE)
 Q $P($$GETPIC^W3ENTER(N),"~",2)
 ;
SCRY ;
 I $G(SCRY) D
 .W "<script>",!
 .W " scrollTo(1,"_SCRY_")",!
 .W "</script>",!
 Q
 ;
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
 ;
SALEMSG ;
 W "<marquee scrolldelay=""120"" direction="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" style=""background-color:yellow;color:black;font-size:"_$$^W3FSZ(12)_";width:100%;"_$$FONTFM^W3CSS_";font-weight:bold;border:solid 1px brown"" >"
 D SALEMSG1(MSD)
 W "</marquee><br />",!
 Q
SALEMSG1(MSD) ;
 N MSG S MSG="" F  S MSG=$O(^[$$^W3MAIN]W3SALEMSG(MSD,MSG)) Q:MSG=""  D
 .N A S A=$G(^(MSG))
 .N DT S DT=$G(^(MSG,"DT"))
 .I DT?5N,DT<$H Q
 .W $$H2U^%L1FRM(A)_"  ***  "
 Q
 ;
CHKTIME(STAM) ;
 N A
 S A=$$^W3VLDTM($ZD($H,"DDMMYY"),$$T^%L1TIME($P($H,",",2)+1800))
 I A'=1 Q 0
 Q 1
 ;
SHOWPIC(STAM) ;
 I $$^W4DLVCSR=2 Q 0
 I $$PICTURE^W3PRM=1 Q 1
 Q 0
 ;
SHOWPICGR(STAM) ;
 I $$PICTURE^W3PRM=2 Q 1
 Q 0
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
