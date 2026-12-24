W3MENUBT ; [ 10.04.22 09:10 ] [ 03.04.22 12:30 ] [ 01.04.22 12:04 ] 
 N (JB,%ARG)
 I '$D(JB) S JB=$G(%ARG("JB"))
 S PR800=$$GET^%W1PRM("PR800")
 N LEFT S LEFT=0
 I $$^%W1DIR="RTL" S LEFT=870
 W "<div style=""position:absolute;top:0;left:0;width:100%;height:100%"
 I $$SFC^W3CSS W ";align:left"
 W """ >",!
 ;
 W "<table id=""TblBot"" width=""100%"" height=""100%"" dir="""_$$^%W1DIR_""" cellspacing=""0"" cellpadding=""0"" >",!
 W "<tr class=""fgbothd"""
 W " >",!
 ;
 W "<!-- ------------------------- I ( BACK HOME ) ------------------------- -->",!
 ;
 I $G(%ARG("SOPT"))="POP3" D  S WD=60 G TOT
 .W "<td valign=""center"" "
 .W " >"
 . D ^W4BUTTON("back","&nbsp;"_$$^%W1DICT("BACK")_"&nbsp;","Back()","background-color:red;color:white;font-weight:bold")
 .W "</td>",!
 ;
 W "<td valign=""center"" "
  D
  .N WD S WD="15%"
  .I $$DLVWEB^W4DLVCSR S WD="30%"
  .W " width="""_WD_""" "
 W " >"
  D BACK2ENTER
 W "</td>",!
 ;
 I $$DLVWEB^W4DLVCSR,$$USPRT D
 .W "<td valign=""center"" >"
 . D ^W4BUTTON("misc","&nbsp;"_$$^%W1DICT("MISC")_"&nbsp;","Misc()","background-color:orange;color:black;font-weight:bold;visibility:hidden")
 .W "</td>"
 ;
 W "<!-- --------------------------- II ------------------------------- -->",!
 S WD=45
 I $$DLVWEB^W4DLVCSR S WD=35
TOT ;
 W "<td valign=""center"""
  W " width="""_WD_"%"""
 W ">&nbsp;</td>",!
 ;
 W "<td valign=""center"""
 W ">"
  ;
  S TOTORD=$$TOTORD^W3HZMST(JB)
  D DLVTOT
 W "</td>"
 ;
 ;
 W "<!-- ---------------------- III  -------------------- -->",!
 ;
 W "<td width=""5%"">&nbsp;</td>",!
 ;
 W "<td id=""tddmsh"" >"
  D DLVPAY
 W "</td>"
 ;
 W "<td "
  W " width=""17%"" align=""center"" "
 W ">"
  D DISC
 W "</td>",!
 ;
 ;
 I $$COLOR^W3CSS="OG" D  ; ----------------- MSL - PEREHOD ------------
 .W " <td align=""left"" ><img src='w3perex1.jpg' /></td>",!
 ;
 ;
 W "<!-- ------------------ IV  ----------------- -->",!
 W "<td width=""33%"" align=""left"""
   I $$COLOR^W3CSS="OG" W " style=""background-color:#ff7c11"""
 W " >",!;
  W " <table dir="""_$$^%W1DIR_""""
   W " cellscpacing=""0"""
   W " cellpadding=""0"""
   W " width=""100%"" height=""100%"""
   W ">",!
   ;
   W "<tr>"
    W " <td align=""center"" class=""bottopay"" "
    W " >"
     D TOPAY
    W "</td>",!
    ;
    W "<td>&nbsp;</td>"
    ;
    W "<td align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""""
    W " >"
      D
      .I $G(%ARG("SOPT"))="POP3" W "&nbsp;" Q
      .D TERMORD
    W " </td>",!
    ;
    W "<td>"
    W "&nbsp;"
    W "</td>",!
   W "</tr>",!
  W "</table>"
 W "</td>",!
 ;
ENDBT ;
 W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
MTB(STAM) ;
 S MSD=$$GETP^%W1PRM("MSD") I 'MSD Q " "
 N N,OK S N="",OK=0
 F  S N=$O(^[$$^W3MAIN]W3MSDR(N)) Q:N=""  D  Q:OK
 .I $G(^(N,MSD)) S OK=N
 I 'OK Q " "
 Q $$MTB^W3MSDR(OK)
 ;
AHUZ(STAM) ;
 I $$ONLINE^W4DLVCSR!($$AHUZ^W3HZMST(JB)="") Q $$AHUZ^W3HZTFR
 Q $$AHUZ^W3HZMST(JB)
 ;
 ;
BACK2ENTER ;
 N MSD S MSD=+$$GET^%W1PRM("MSD")
 N IMG S IMG=$$^W3IMG("BACK2ENT","Back2Enter('"_MSD_"')") I IMG'="" W IMG Q
 ;
 I $$DLVWEB^W4DLVCSR D
 .W $$NBSP^%L1FRM(3)
 .D ROUNDBUT^%W1JS("cncex","&nbsp;"_$$^%W1DICT("EXIT")_"&nbsp;","Exit()","color:red;font-weight:bold")
 .W $$NBSP^%L1FRM(5)
 ;
 D ROUNDBUT^%W1JS("cncid","&nbsp;"_$$^%W1DICT("BACK2ENTER")_"&nbsp;","Back2Enter("_MSD_")","color:brown;font-weight:bold")
 Q
 ;
 ;
DLVTOT
 W $$^%W1DICT("TOTALINORDER")_"<br />"
 W "<input type=""text"" name=""totord"" id=""idtotord"" "
 W " value="""_$J(TOTORD,2,2)_""" ",!
 W "size=7 class=""botinp"" />",!
 Q
 ;
DLVPAY ;
  D
  .N IMG S IMG=$$^W3IMG("FGDLVPAY") I IMG'="" W IMG_" <br>" Q
  .
  .N FGC S FGC="" ;;S FGC=$$PRM^W3IMG("FGDLVPAY")
  .I FGC'="" W "<span style=""color:"_FGC_""">"
  .W $$^%W1DICT("DLVPAY")_"<br />"
  .I FGC'="" W "</span>"
  ;
  W " <input type=""text"" name=""dmsh"" id=""iddmsh"" size=7 "
  W " class=""botinp"" style=""color:darkblue"" "
  W " value="""_$S(TOTORD:$$DMSH^W3HZMST(JB),1:"")_""" />",!
 Q
 ;
 ;
DISC ;
 N HNH S HNH=$$HNH^W3HZMST(JB)
 N AH S AH=$$AHUZ
 I AH!HNH D
 .D
 ..N IMG S IMG=$$^W3IMG("FGDISC") I IMG'="" W IMG_" <br>" Q
 ..
 ..N FGC S FGC=$$PRM^W3IMG("FGDISC")
 ..I FGC'="" W "<span style=""color:"_FGC_""">"
 ..N DSC S DSC="DISCOUNTNET"
 ..I $$DLVWEB^W4DLVCSR D
 ...S DSC="DISCOUNT"
 ...N TOT S TOT=$$TSHL^W3HZMST(JB)-$$DMSH^W3HZMST(JB)+HNH 
 ...I HNH,$J(TOT*AH*.01,1,1)'=$J(HNH,1,1) S DSC="DISCONT"
 ..W $$^%W1DICT(DSC,AH)_"<br />"
 ..I FGC'="" W "</span>"
 .
 .W "<input type=""text"" name=""discont"" id=""iddiscont"" "
 .W "size=7 class=""botinp"" style=""color:red""/>",!
 Q
 ;
 ;
TOPAY ;
 I $$SFC^W3CSS D  G TOPAYIN
 .W "<img src=""w3sftot.jpg"" /><br />"
 ;
 N IMG S IMG=$$^W3IMG("FG2PAY") I IMG'="" W IMG_" <br>" G TOPAYIN
 ;
 N FGC S FGC=$$PRM^W3IMG("FG2PAY")
 I FGC'="" W "<span style=""color:"_FGC_""">"
 W $$^%W1DICT("TOPAYMENT")_"<br />"
 I FGC'="" W "</span>"
 ;
TOPAYIN W "<input type=""text"" name=""sum"" id=""idsum"" "
 W "size=7 class=""botinp"" />",!
 Q
 ;
 ;
TERMORD ;
 I $$SFC^W3CSS D  Q
 .W "<img id=""termid"" src=""w3sfend.jpg"""
 .W " style=""position:absolute;left:0;top:0;height:60px;cursor:pointer"""
 .W " onClick=""TermOrd('"_+$G(JB)_"')"""
 .W " />",!
 ;
 N IMG S IMG=$$^W3IMG("TERMORD","TermOrd('"_+$G(JB)_"')") I IMG'="" W IMG Q
 ;
 W "<br />",!
 D ROUNDBUT^%W1JS("termid","&nbsp;"_$$^%W1DICT("TERMORD")_"&nbsp;","TermOrd("_+$G(JB)_")","color:green;font-weight:bold","yl24,24")
 Q
 ;
USPRT(STAM) ; 
 I $$GETP^%W1PRM("STPAR")="" Q 1 
 Q 0 
 ;
TERMORDDLVWEB(STAM) ;
 N MRKTO S MRKTO=$$GETP^%W1PRM("MRKTO")
 I MRKTO'["!" D
 .S MRKTO=$$MSDPRT^W3ORDVW(JB,$$^W3TMPORD)
 .I MRKTO D PUT^%W1PRM("MRKTO",MRKTO_"!")
 ;
 D SETMKR
 Q 1
 ;
SETMKR ;
 N MKR S MKR=99
 I $$MMCC^W4PRM S MKR=98
 D PUT^W3HZMST(JB,"MKR",MKR)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
