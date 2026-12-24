W3SUBMIT ; [ 02.12.07 20:35 ] [ 13.11.07 07:15 ] [ 11.11.07 08:26 ]
 N (JB,%ARG)
 S MSD=$$GET^%W1PRM("MSD") I MSD="" D BACK2PSW("NORESTN") Q
 I '$D(%ARG("PRM")) D BACK2PSW("NOARG") Q
 S PRM=%ARG("PRM")
 S USER=$P(PRM,"~")
 S PSW=$P(PRM,"~",2)
 S PSW=$$DESCR(PSW)
 S PRM=USER_"~"_PSW
 I '$$TEST^W3ORDLK(PRM) D BACK2PSW("USERPSWINVALID") Q
 D PUT^%W1PRM("CODE",USER)
 D PUT^%W1PRM("PRM",%ARG("PRM"))
 D VIEW
 Q
 ;
BACK2PSW(MSG) ;
 W "<script>",!
 W " window.location.replace('w3psw.jsp?MSD="_MSD_"&MSG="_MSG_"&FULLWIN="_$G(%ARG("FULLWIN"))_"')",!
 W "</script>",!
 Q
DESCR(PSW) ;
 N A,J S A=""
 F J=1:1:$L(PSW) D
 .;;S A=A_$C($A(PSW,J)-J-16)
 .S A=A_$C(170-$A(PSW,J))
 Q A
 ;
VIEW ;
 W "<div align=""center"" >",!
 D HDMSD^W3ORDVW(MSD)
 N WD S WD=$S($$^%W1LNG="H":"57%",1:"70%")
 W "<table class=""hdvw"" width=""100%"" border=""1"" dir="""_$$^%W1DIR_""">",!
 W "<tr><td dir="""_$$^%W1DIR_""">"_$$^%W1DICT("HI")_", "_$$H2U^%L1FRM($$LKH^W3L(USER))_" </td></tr>",!
 W "</table>",!
 W !
 W "<br><br><br>",!
 W "<table width=""90%"" dir="""_$$^%W1DIR_""" border=""0"">",!
 W "<tr>",!
 W "<td align=""center"">",!
  W "<table dir='"_$$^%W1DIR_"' border='0' cellpadding='5'>",!
  W "<caption style='color:red; font-size:20pt; weight:900'>"_$$^%W1DICT("WHATTODO")_"</caption>",!
  W " <tr>",!
  W "  <td width=""40%"" align=""center""><input type='button' name='neword' id='newordid'"
        W " class='btnmenu' style='width:"_WD_"'"
        W " value='"_$$^%W1DICT("NEWORD")_"'"
        W " onClick=""NewOrd('"_$G(JB)_"','"_USER_"')"" />",!
  W "  </td>",!
  W " </tr>",!
  W " <tr>",!
  W "  <td align=""center"">",!
     W "<input type='button' name='oldord' id='oldordid'"
     W " class='btnmenu' style='width:"_WD_"'"
     W " value=' "_$$^%W1DICT("OLDORDCOPY")_" ' "
     W " onClick=""ListOrd('"_$G(JB)_"','"_USER_"')"" />"
  W "  </td>",!
  W " </tr>",!
  W !
  W " <tr>",!
  W "  <td align=""center"">",!
     W "<input type='button' name='ordstat' id='ordstatid'"
     W " class='btnmenu' style='width:"_WD_"'"
     W " value=' "_$$^%W1DICT("ORDERLIST")_" ' "
     W " onClick=""ListOrdRep('"_$G(JB)_"','"_USER_"')"" />"
  W "  </td>",!
  W " </tr>",!
  W !
  W " <tr>",!
  W "  <td align=""center"">",!
     W "<input type='button' name='prof' id='profid'"
     W " class='btnmenu' style='width:"_WD_"'"
     W " value='"_$$^%W1DICT("EDITPROFILE")_"' "
     W " onClick=""ToProfile('"_USER_"','"_JB_"')"" />"
  W "  </td>",!
  W " </tr>",!
  W " <tr>",!
  W "  <td align=""center"">",!
     W "<input type='button' name='back' id='backid'"
     ;;W " style='width:70%;font-size:14pt;color:red'"
     W " class='btnmenu' style='width:"_WD_"'"
     W " value='"_$$^%W1DICT("BACK2MAIN")_"' "
     W " onClick=""Back2Main()"" />"
  W "  </td>",!
  W " </tr>",!
  W "</table>",!
 W "</td>",!
 W "<td width=""20%"" >&nbsp;</td>",!
 W "<td width=""30%"" rowspan=""5""><a href=""#"" onClick=""NewOrd('"_$G(JB)_"','"_USER_"')"" ><img src="""_$$PIC^W3HZPRT("log2")_""" /></a></td>",!
 W "</tr>",!
 W "<tr><td>&nbsp;</td></tr>",!
 W "<tr><td>&nbsp;</td></tr>",!
 W "<tr><td style='font-size:18pt'>"_$$^%W1DICT("LEVMAIN")_"</td></tr>",!
 W "<tr><td style='font-size:18pt'>WWW.2ORDER.ORG</td></tr>",!
 W "</table>",!
 W "</div>",!
 Q
