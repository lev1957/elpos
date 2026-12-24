W4BONHD ; [ 15.05.25 14:33 ] [ 12.05.25 12:31 ] [ 19.04.23 13:15 ] 
 I $G(%ARG("READY")) S %ARG("NORDYIT")=0,%ARG("FIRE")=0
 ;
 W "<div dir="""_$$^%W1DIR_""" style=""background-color:white;width:100%"">",!
  I $G(%ARG("SHORT")) D  Q
  .W "<table style=""position:absolute;top:0;width:100%;height:20px"" >",!
  .W "<tr>",!
  . W "<td width=""6%"" "_$$^W4TOUCH_"=""Close()"" ><img src=""w4close.png"" />",!
  . W "<td width=""3%"" "_$$^W4TOUCH_"=""Max()"" ><img src=""w4vn.png"" />",!
  . W "<td width=""3%"">&nbsp;</td>",! 
  .  W "<td id=""tdnotready"">" D KINDSHOW("notready") W "</td>",!
  .  W "<td class=""txthdnorm"" "
  .   I $$1024^W4WDSCR W "style=""width:100px"" "
  .   I '$$1024^W4WDSCR W "style=""width:120px"" "
  .  W ">"_$$^%W1DICT("INWAITING")_"</td>",!
  .  W "<td id=""tdready"">" D KINDSHOW("ready") W "</td>",!
  .  W "<td class=""txthdnorm"">"_$$NMREADY_"</td>",!
  .  W "<td width=""4%"">&nbsp;</td>",! 
  .  W "<td id=""imgithide"">" D KINDSHOW("nordyit") W "</td>",!
  .  W "<td class=""txthdnorm"">"_$$^%W1DICT("HIDEREADYITEMS")_"</td>",!
  .  W "<td id=""tdfire"">" D KINDSHOW("fire") W "</td>",!
  .  W "<td class=""txthdnorm"">Fire</td>",!
  .  W "<td width=""3%"">&nbsp; </td>",!
  .  W "<td class=""txthdnorm"">"_$$^%W1DICT("MENU")_"</td>",!
  .  W "<td id=""tdmenu"">" D KINDSHOW("menu") W "</td>",!
  .  W "<td width=""3%"">&nbsp; </td>",!
  .  W "<td id=""hist""  onClick=""ShowDop('1')"" >"_$$^%W1DICT("ORDHISTORY")_"&nbsp;<img src=""w4vn.png"" /></td>",!
  .  W "<td id=""shaon"" style=""color:grey;font-weight:bold;font-size:"_$$^W3FSZ(14)_""" width=""6%"">&nbsp;</td>"
  .  W "<td width=""1%"">&nbsp;</td>",!
  . W "</tr>",! 
  .W "</table>",!,"</div>",!
  ;
 W "<table class=""tblbon"" height=""90px"" border=""0"" width=""100%"">",!
  W "<tr>"
   W "<td width=""3%"" "_$$^W4TOUCH_"=""Min()""><img src=""w4vv.png"" /></td>"
   W "</td>"
   I '$$1024^W4WDSCR D
   .W "<td width="""_$$WD2_""">"
   . D LOGO
   .W "</td>"
   .W "<td width="""_$$WD3_""">&nbsp;</td>"
   ;
   W "<td width="""_$$WD4_""">",!
    D SHOWOPTIONS
   W "</td>"
   ;
   D
   .W "<td width="""_$$WD5_""">"
   .W "</td>"
   ;
   W "<td width="""_$$WD7_""">",!
    W "<table class=""tblbon"" height=""100%"" cellspacing=""0px"" cellpadding=""4px"" dir=""LTR"" >",!
     W "<tr>",!
       D KEYBOARD
     W "</tr>",!
    W "</table>",!
   W "</td>"
   ;
   I '$$1024^W4WDSCR W "<td width=""1%""></td>"
   ;
   W "<td width="""_$$WD6_""" align=""center"">",!
    W "<table class=""tblbon1"" dir="""_$$^%W1DIR_""" >",!
     W "<tr>"
      W "<td width=""55%"" id=""tdobjnum"" class=""tdobjnum"" >"
       I $G(%ARG("ORD"))'="" D
       .I $E(%ARG("ORD"))="T" D  Q 
       ..D PUT^%W1PRM("OBJ",0)
       ..W $E(%ARG("ORD"),2,20)
       .W %ARG("ORD")
      W "</td>"
      W "<td id=""tdselobj"" >",! D SELOBJ W "</td>",!
     W "</tr>",!
    W "</table>",!
   W "</td>"
   ;
   W "<td width=""3px""></td>"
   ;
   W "<td width="""_$$WD8_""" "_$$^W4TOUCH_"=""ShowDefOrder()"" >"
    W "<div class=""kbshow"" "
    W ">",! 
     D
     .N MRG S MRG=4 I $$OPENHEBREW S MRG=6 
     .W "<img src=""w4fndwhite.png"" style=""margin:"_MRG_"px"" "
     .I $$1024^W4WDSCR W "width=""30px"" height=""30px"" "
     .W ">"
    W "</div>",!
   W "</td>"
   ;
   W "<td width="""_$$WD14_"""></td>"
   W "<td width="""_$$WD9_""">"
    D DOP
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 ;
 W "<div id=""divobjlist"">",!
  W $$SHOWOBJLIST
 W "</div>",!
 Q
 ;
 ;
IMGRND ;
 W "<img src=""w4bonrnd.png"" class=""roundsize"">",!
 Q
 ;
IMGRNDFULL ;
 W "<img src=""w4bonrndfull.png"" >",!
 Q
 ;
IMGNOTREADY ;
 W "<img id=""imgnotready""  src=""w4bonrndfull.png"" >",!
 Q
 ;
IMGREADY ; 
 W "<img id=""imgready"" src=""w4bonrnd.png"" class=""roundsize"">",!
 Q
 ;
IMGITHIDE ;
 ;;W "<div id=""imgithide"" class=""Rectange-28"" >",!
 W "<img id=""imgithide"" src=""w4bonrnd.png"" class=""roundsize"">",!
 Q
 ;
IMGFIRE ;
 W "<img id=""imgfire"" src=""w4bonrnd.png"" class=""roundsize"">",!
 Q
 ;
LOGO ;
  W "<img src=""w4bonlogo.png"" "
   I $$1024^W4WDSCR W "width=""100%"" height=""50%"" ",!
  W ">"
 Q  ;
 ;
SELOBJ ;
 W "<table class=""tblbon"" dir="""_$$^%W1DIR_""">",! 
  W "<tr onClick=""ClickObj('tdobjname')"" >"
   W "<td class=""txtobj"" id=""tdobjname"" >"
     W $$OBJNAME
   W "</td>"
   W "<td width="""_$$WD11_""">"
    W $$IMGV,!
   W "</td>"
  W "</tr>",! 
 W "</table>",! 
 Q
 ;
SHOWOBJLIST() ;
 N ST
 S ST="<table id=""tblselobj"" class=""tblselobj"" >"
 S ST=ST_"<tr "_$$CLICKOBJ(0)_" >"
 S ST=ST_"<td >"_$$^%W1DICT("ORDER")_"</td>"
 S ST=ST_"<td width="""_$$WD13_""" align=""center"">"
 S ST=ST_$S($$OBJ=0:$$IMGV,1:"&nbsp;")_"</td>"
 S ST=ST_"</tr>"
 S ST=ST_"<tr "_$$CLICKOBJ(1)_" >"
 S ST=ST_"<td >"_$$^%W1DICT("TABLE")_"</td>"
 S ST=ST_"<td >"_$S($$OBJ=1:$$IMGV,1:"&nbsp;")_"</td>"
 S ST=ST_"</tr>"
 S ST=ST_"</table>"
 Q ST
 ;
IMGV() ;
 Q "<img src=""w4boncmbdown.png"">"
 ;
CLICKOBJ(OBJ) ;
 N ST S ST=" onClick=""ClickObjStr('"_OBJ_"')"" "
 Q ST
 ;
KEYBOARD ;
   N I 
   F I=1:1:9 D
   .W "<td class=""tdkbnum"" "_$$CLICKNUM(I)_" >" W I W "</td>"
   .D TDKBSP
  ;
   W "<td class=""tdkbnum"" "_$$CLICKNUM(0)_" >" W "0" W "</td>"
   D TDKBSP
   W "<td class=""tdkbdel"" width="""_$$WD10_""" padding=""2px"" "_$$CLICKDEL_">" D KBDEL W "</td>"
   D TDKBSP
   W "<td class=""tdkbc"" width="""_$$WD10_""" "_$$CLICKC_" "
    I $$1024^W4WDSCR W "style=""font-weight:bold"" "
   W ">"
    W "C" W "</td>"
   W "</td>"
 Q
 ;
TDKBSP ;
 W "<td width="""_$$WD12_"""></td>"
 Q
 ;
WD1(STAM) ;
 I $$1024^W4WDSCR Q "1%"
 Q "2%"
 ;
WD2(STAM) ;
 I $$1024^W4WDSCR Q "15%"
 Q "12%"
 ;
WD3(STAM) ;
 I $$1024^W4WDSCR Q "2%"
 Q "1%"
 ;
WD4(STAM) ;
 I $$1024^W4WDSCR Q "23%"
 Q "17%"
 ;
WD5(STAM) ;
 I $$1024^W4WDSCR Q "2px"
 Q "2%"
 ;
WD6(STAM) ;
 I $$1024^W4WDSCR Q "160px"
 Q "192px"
 ;
WD7(STAM) ;
 I $$1024^W4WDSCR Q "48%"
 Q "42%"
 ;
WD8(STAM) ;
 I $$1024^W4WDSCR Q "50px"
 Q "54px"
 ;
WD9(STAM) ;
 I $$1024^W4WDSCR Q "30px"
 Q "40px"
 ;
WD10(STAM) ;
 I $$1024^W4WDSCR Q "8%"
 Q "8%"
 ;
WD11(STAM) ;
 I $$1024^W4WDSCR Q "25%"
 Q "30%"
 ;
WD12(STAM) ;
 I $$1024^W4WDSCR Q "1px"
 Q "2px"
 ;
WD13(STAM) ;
 I $$1024^W4WDSCR Q "20%"
 Q "25%"
 ;
WD14(STAM) ;
 Q "1%"
 ;
WDOBJ() ;
 I $$1024^W4WDSCR Q "170px"
 Q "180px"
 ;
KBDEL ;
 W "<img src=""w4bonkbdel.png"" "
 I $$1024^W4WDSCR W "width=""26px"" height=""16px"" "
 I '$$1024^W4WDSCR W "width=""34px"" height=""20px"" "
 W ">"
 Q
 ;
DOP ;
 W "<div id=""divdop"" "_$$^W4TOUCH_"=""ShowDop()"" >",!
   W "<div class=""divdop""></div>",!
   W "<div class=""divdop""></div>",!
   W "<div class=""divdop""></div>",!
 W "</div>",!
 Q
 ;
 ;
KINDSHOW(PRM) ;
 W "<input id=""chk"_PRM_""" type=""checkbox"" "
  W " style=""display:none;"" "
  I $$CHECKED(PRM) W "  checked=""checked"" "
  W "  onClick=""ClickKindShow(this)"" />"
 ;
 W "<label id =""lb"_PRM_""" for=""chk"_PRM_""">"
  D
  .I PRM="ready",$$SHOWREADY D  Q
  ..D IMGRNDFULL
  .
  .I PRM="notready",'$$SHOWREADY!$$SHOWALL D  Q
  ..D IMGRNDFULL
  .
  .I $$CHECKED(PRM) D  Q
  ..D IMGRNDFULL
  .
  .D IMGRND
 Q
 ;
 ;
SHOWOPTIONS ;
  W "<table class=""tblbon"" border=""0"">",!
   W "<tr>"
    W "<td id=""tdnotready"">" D KINDSHOW("notready") W "</td>"
    W "<td class=""txthdnorm"" "
     I $$1024^W4WDSCR W "style=""width:100px"" "
     I '$$1024^W4WDSCR W "style=""width:120px"" "
    W ">"_$$^%W1DICT("INWAITING")_"</td>"
    W "<td id=""tdready"">" D KINDSHOW("ready") W "</td>"
    W "<td class=""txthdnorm"">"_$$NMREADY_"</td>"
   W "</tr>",! 
   ;
   W "<tr>"
    W "<td id=""imgithide"">" D KINDSHOW("nordyit") W "</td>"
    W "<td class=""txthdnorm"">"_$$^%W1DICT("HIDEREADYITEMS")_"</td>"
    W "<td id=""tdfire"">" D KINDSHOW("fire") W "</td>"
    W "<td class=""txthdnorm"">Fire</td>"
   W "</tr>",! 
  W "</table>",!
 Q  ; 
 ;
 ;
SHOWREADY(STAM) ;
 Q $G(%ARG("READY"))
 ;
RDALL()
 I $G(@$$^W4PRM@("BONSCR","RDALL"))!$$PAPJ^W4PRM Q 1
 Q 0
 ;
NMREADY()
 ;;I $$RDALL Q $$^%W1DICT("ALL")
 Q $$^%W1DICT("READY")
 ;
SHOWALL(STAM) ;
 Q ($G(%ARG("READY"))=2)
 ;
OPENALL(STAM) ;
 Q $G(%ARG("OPENALL"))
 ;
SHOWFIRE(STAM) ;
 Q $G(%ARG("FIRE"))
 ;
SHOWNORDYIT(STAM) ;
 Q $G(%ARG("NORDYIT"))
 ;
CHECKED(PRM) ;
 I $$SHOWREADY,PRM="ready" Q 1
 I '$$SHOWREADY!$$SHOWALL,PRM="notready" Q 1
 I $$OPENALL,PRM="openall" Q 1
 I $$SHOWFIRE,PRM="fire" Q 1
 I $$SHOWNORDYIT,PRM="nordyit" Q 1
 Q 0
 ;
CLICKNUM(I) ;
 N ST S ST="onClick=""ClickNum('"_I_"','tdobjnum')"""
 Q ST
 ;
CLICKDEL() ;
 Q "onClick=""ClickDel('tdobjnum')"" "
 ;
CLICKC() ;
 Q "onClick=""ClickC('tdobjnum')"" "
 ;
OBJ() ;
 Q +$$GETP^%W1PRM("OBJ")
 ;
OBJNAME() ;
 N OBJ S OBJ=$$OBJ
 I OBJ=0 Q $$^%W1DICT("ORDER")
 Q $$^%W1DICT("TABLE")
 ;
LEFTOBJLIST() ;
 I $$OPENHEBREW Q 140
 I $$1024^W4WDSCR Q 118
 Q 155 
 ;
OPENHEBREW() ; 
 Q $$OPENHEBREW^W4BONCSS 
 ;
 ;
HDMENU ; 
 N GLOB S GLOB=$$^W4GL("W4FASTGR")
 N I,CDKV,MSUGS,SUG1,MFUNC
 ;
 W "<table width=""100%"" dir="""_$$^%W1DIR_""" >",!
  W "<tr>",! 
   W "<td width=""60%"">"
    W "<table width=""100%"" border=""0"">"
     W "<tr>"
     S CDKV="" F  S CDKV=$O(@GLOB@(CDKV)) Q:CDKV=""  D
     .S SUG1=$G(@$$^W4GL("PARSUG")@(CDKV))
     .W "<td align=""center"">"
     . D ^W4BUTTON("",$$H2U^%L1FRM(SUG1),"ToItem('"_CDKV_"')","font-size:"_$$^W3FSZ(14))
     .W "</td>"
     W "</tr>",!
    W "</table>",!
   W "</td>" 
  ; 
   W "<td>"
    W " <button style=""width:"_$$^W4KF(80,1)_";font-size:"_$$^W3FSZ(14)_";color:red"" "_$$^W4TOUCH_"=""CloseMenu()"" >"_$$^%W1DICT("CLOSE")_"</button>",!
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 ; 
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
