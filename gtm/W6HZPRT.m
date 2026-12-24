W6HZPRT ; [ 25.10.23 05:24 ] [ 07.10.23 11:34 ] [ 31.01.23 11:57 ] 
 ;     SHID - EDIT LINE SHID
 ;     ITEMSHOW - SHOW ITEM PICTURE
 ; ---------------------------------------------------------
 N (JB,NMB,N,MLZ,HZM,MLZR,MLZR1,SOAD,LKHN,SRCH,%ARG,ITEMSHOW,SCRY,MENU)
 I '$G(N) S N=$$GETP^%W1PRM("CDKV")
 I 'N S N=$$FIRSTGR^W3HZTFR
 ;
 S SH=0 I $G(%ARG("SHID"))'="" D
 .S SH=$$FINDSH^W3HZORD(%ARG("SHID"))
 .D PUT^%W1PRM("SHID",%ARG("SHID"))
 ;
 I '$G(JB),$D(%ARG("JB")) S JB=%ARG("JB")
 Q:'$G(JB)
 ;
 D TMPTF,TMPORD
 I $$^W6,'$G(NMB) S NMB=$$GETP^%W1PRM("NMB") S:'NMB NMB=1
 D PUT^%W1PRM("NMB",$G(NMB))
 I $G(N) D PUT^%W1PRM("CDKV",$G(N))
 ;
 D ITEMSHOW(ITEMSHOW,$G(%ARG("SHID")))
 ;
END Q
 ;
 ;
TMPORD S TMPORD="^[$$^W3MAIN]TMPORD(JB)"
 Q
 ;
TMPTF S TMPTF="^[$$^W3MAIN]TMPTF($$^%W1JB)"
 Q
 ;
MH(NMB,COD) ;
 N PRMHNMB,ZMANK
 I $L($G(HZM)) S ZMANK=$$ZMANK I ZMANK="" K ZMANK
 S PRMHNMB=NMB S MH=$J($$MH^W4P(COD),2,2)
 Q MH
 ;
 ;
ZMANK(STAM) ;
 Q $ZD($H,"24:60")
 ;
ITEMSHOW(TXT1,SHID) ;
 N CD,NM,MH,TXT,KV
 S KV=$$GETP^%W1PRM("CDKV")
 S CD=$P(TXT1,"~")
 S NM=$$CNWEB^%L1FRM($P(TXT1,"~",2))
 S NM=$$RPL^%L1FRM(NM,"()","")
 S NM=$$RPL^%L1FRM(NM,"[]","")
 I $$^%W1LNG="E" S NM=$$VWENG^%L1FRM(NM)
 S MH=$P(TXT1,"~",3)
 ;
 W "<div align=""center"" style=""position:absolute;top:0px;width:95%"
 W """ >",!
 ;
 N WDT S WDT=98 I CD=0 S WDT=55
 W "<table width="""_WDT_"%"" border=""0"" dir="""_$$^%W1DIR_""" id=""ItemShow"" >",!
 ;
 W "<tr>"
 W " <td>"
   W "<table width=""98%"" border=""0"" dir="""_$$^%W1DIR_""" align=""center"" >"
     W "<tr class=""hditemshow"" align=""center"" "
      W " style=""font-size:"_$$^W3FSZ(22)_""" "
     W ">"
      D TDNMMH
     ;
    W "</tr>"
    D TRSP
    W "<tr>" 
      D TDPIC
     W "</tr>",!
   W "</table>"
 W " </td>",!
 W "</tr>",!
 ;
 ;
 N DESC S DESC=$$DESC1(CD,1)
 I DESC'="",DESC'="&nbsp;" D TRDESC
 ;
 I $$SCRHIGHT D TRSP
 ;
 D TRQN
 D TRSP
 ;
 D TRKITCH
 ;
 I $$SCRHIGHT D TRSP
 ;
 I $G(%ARG("SHID"))="" D
 .D TRSBM
 I $G(%ARG("SHID"))'="" D
 .D TRBCO
 ;
 D TRSBMO
 ;
 I $G(%ARG("SHID"))="" D
 .D TRBACK
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
TRSP ;
 W "<tr><td>&nbsp;</td></tr>",!
 Q
 ;
TRDESC ;
 W "<tr>"
   D TDDESC
 W "</tr>",! 
 Q
 ;
TDDESC ;
 W " <td class=""desc"" style=""text-align:center;padding:20px;color:black;font-weight:bold"" >"
      W DESC
 W " </td>",!
 Q
 ;
DESC1(CD,NOSHOW) ;
 N DESC S DESC=""
 N NODESC S NODESC=$$^%W1DICT("NODESCRIPTION")
 I $G(NOSHOW) S NODESC="&nbsp;"
 ;;I '$D(@$$^W4GL("L1TIP")@("MTK",CD,1)) Q NODESC
 ;
 N OK S OK=0
 N I F I=1:1 Q:'$D(@$$^W4GL("L1TIP")@("MTK",CD,I))  D
 .N A S A=$G(^(I)) I A'?.P S OK=1
 .;;S DESC=DESC_$$H2U^%L1FRM($$SPA^%L1FRM(A))_" "
 .S DESC=DESC_$$SPA^%L1FRM(A)_" "
 I DESC[" == " S DESC=$P(DESC," == ",2)
 S DESC=$$H2U^%L1FRM(DESC)
 ;
 N HRA S HRA=$$SPA^%L1FRM($$HRA^W4P(CD))
 I $L(HRA) S DESC="["_$$H2U^%L1FRM(HRA)_"] "_DESC
 I 'OK Q NODESC
 Q $$RPL^%L1FRM(DESC,"_","<BR>")
 ;
 ;
TDNMMH ;
  S TXT=$$H2U^%L1FRM(NM)_"&nbsp;&nbsp;&nbsp;"
  N MH1 S MH1=MH
  S TXT=TXT_$J(MH1,2,2)
  W "<td style=""text-align:center"" "
        W "dir='"_$$^%W1DIR_"'"
  W " >"_TXT_"</td>",!
 Q
 ;
TDPIC ;
  W "<td align=""center"" >"
   D
   .N PIC S PIC=$$PICTURE(CD,"pic")
   .I $L(PIC) W $$IMG(CD)
   W "</td>",!
 Q
 ;
TDQN ;
  N FSZ S FSZ=18
  W "<td align=""center"">"
   W "<span class=""hditemshow"" style=""font-size:"_$$^W3FSZ(FSZ)_""">"_$$^%W1DICT("QUANTITY"),"</span>",!
   W $$NBSP^%L1FRM(3)
   W "<select id=""qnid"""
    W "style=""font-size:"_$$^W3FSZ(FSZ)_""" "
   W " >",!
   F I=1:1:99 D
   .W "<option value="""_I_""""
   .I +I=+$P(TXT1,"~",4) W " selected=""selected"""
   .W " >"_I_"</option>",!
   W "</select>",!
  W "</td>",!
 Q
 ;
 ;
PIC(SH) ;
 D TMPTF
 N MSD S MSD=$$GETP^%W1PRM("MSD")
 N PATH,PATHL ;;S PATH="./"_MSD_"/itp/"
 S PATH=$$WEB^W3MAIN
 S PATH=PATH_MSD_"/itp/"
 S PATHL=$$WEBL^W3MAIN
 S PATHL=PATHL_MSD_"/itp/"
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
 N CMNT S CMNT=$$CMST^W3HZMST(JB,SH)
 Q CMNT
 ;;Q $$H2U^%L1FRM(CMNT)
 ;
 ;
IMG(NP) ;
 N IMG,PIC
 S PIC=$$PICTURE(NP,"pic")
 I PIC?.P Q "&nbsp;"
 ;
 S IMG=" <img src="""_PIC_""" "
 N WD,HG S WD=300,HG=220
 I '$$SCRHIGHT S WD=250,HG=180
 S IMG=IMG_" style=""width:"_$$^W4KF(WD)_"px;height:"_$$^W4KF(HG)_"px;"
 S IMG=IMG_"border:grey 2px solid;"
 S IMG=IMG_""" "
 ;
 S IMG=IMG_" />"
 Q IMG
 ;
 ;
PICTURE(N,PRE)
 Q $P($$GETPIC^W3ENTER(N),"~",2)
 ;
TRQN ;
 W "<tr>",!
  D TDQN
 W "</tr>",!
 Q
 ;
TRKITCH ;
 I $E(SHID,1,3)="LV0" D
 .N CMNT S CMNT=""
 .S CMNT=$$COMMENT(SHID)
 .W "<tr>",!
 . W "<td align=""center"" >",!
 .   D ^W4BTN("COMMENT2KITCHEN","Comment2Kitchen('"_CD_"','"_SHID_"','"_CMNT_"')","blue","",18,5,$$WDBTN)
 . W "</td>",!
 .W "</tr>",!
 Q
 ;
TRSBM ; 
 W "<tr>",!
    W "<td align=""center"">" W "<br />"
      N SUBMIT S SUBMIT="Submit()"
      D ^W4BTN("SUBMITANDBACK",SUBMIT,"green","",18,5,$$WDBTN)
    W "</td>",!
 W "</tr>"
 Q
 ;
TRSBMO ; 
 W "<tr>",!
    W "<td align=""center"">" W "<br />"
      N SUBMIT S SUBMIT="Submit('O')"
      D ^W4BTN("SUBMITANDSHOWORD",SUBMIT,"green","",18,5,$$WDBTN)
    W "</td>",!
 W "</tr>"
 Q
 ;
TRBACK ; 
 I '$G(NMB) S NMB=$$GETP^%W1PRM("NMB")
 W "<tr>",!
    W "<td align=""center"">" W "<br />"
      D ^W4BTN("BACK2MENUNOCHOICE","Back2Menu("_JB_",'','','"_NMB_"','"_KV_"')","red","",18,5,$$WDBTN)
    W " </td>",!
 W "</tr>"
 Q
 ;
TRBCO ; 
 I '$G(NMB) S NMB=$$GETP^%W1PRM("NMB")
 W "<tr>",!
    W "<td align=""center"">" W "<br />"
      D
      .N BACK S BACK="BACK2ORDNOCHOICE" 
      .I $G(%ARG("SHID"))'="" S BACK="BACK2ORDNOCHANGE" 
      .D ^W4BTN(BACK,"Back2Ord()","red","",18,5,$$WDBTN)
    W " </td>",!
 W "</tr>"
 Q
WDBTN(STAM)  
 Q 260 
 ;
ESC(ST) ;
 Q $P(ST,"~")_"~"_$$CLWEB^%L1FRM($P(ST,"~",2))_"~"_$P(ST,"~",3,100)
 ;
ITSHOW(TX) ;
 S TX=$$CNWEB^%L1FRM(TX)
 S TX=$P(TX,"~",2,20)
 Q $P(TX,"~")_"~"_$$CLWEB^%L1FRM($P(TX,"~",2))_"~"_$P(TX,"~",3,20)
 ;
SCRHIGHT() ; 
 I $$HIGHT^W4WDSCR Q 1 
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
