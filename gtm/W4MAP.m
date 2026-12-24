W4MAP ; [ 24.04.24 14:09 ] [ 27.07.22 12:08 ] [ 20.05.20 08:51 ] 
 Q
 ;
DIVBUT ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" "
  W "style=""position:absolute;top:"_$$^W4KF(670)_"px;left:0;width:100%"" >",!
 ;
 W "<table id=""tblbut"" border=""0"" cellspacing=""10px"" "
  W " style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(12)_""" "
 W ">"
 ;
 N WDBT S WDBT=15
 W " <tr style=""height:"_$$^W4KF(40)_"px"" >",!
  I $G(%ARG("FUNC1"))="DEL" D  G ENDTR
  .D BTN("sbmdel","SBMDEL","DelPlgn('"_$G(%ARG("CURRENT"))_"')",$$BTNPRM(WDBT,"green"))
  .D BTN("cancel","CANCELACTION","ReView()",$$BTNPRM(WDBT,"red"))
  ;
  I $$SHOW D BTN("newplgn","CREATENEWPLGN","CreateNewPlgn()",$$BTNPRM(WDBT,"green"))
  I $$SHOW&($D(@$$GLPLGN^W4PLGN)>9) D BTN("addpoint","EDITPLGN","Edit()",$$BTNPRM(WDBT,"green"))
  I $$SHOW&($D(@$$GLPLGN^W4PLGN)>9) D BTN("delplgn","DELPLGN","Del()",$$BTNPRM(WDBT,"red"))
  I $$CREATE!$$ADD D BTN("save","SAVEANDSHOW","SavePlgn()",$$BTNPRM(WDBT,"darkgreen"))
  I $$CREATE!$$ADD D BTN("cancel","EXITNOSAVE","ReView()",$$BTNPRM(WDBT,"red"))
  I $$SHOW D BTN("exit","EXIT","Exit()",$$BTNPRM(WDBT,"red"))
  ;
  W "<td id=""tdsel"" align=""center"" >" 
   W "<select id=""selplgn"" style=""visibility:hidden"
    I $$^W4TABLET=2 W ";font-size:"_$$^W3FSZ(11)
    W """ "
    W " onChange=""ChangePolygon()"" "
   W ">",!
     W "<option value=""0"" >"_$$^%W1DICT("CHOICEPOLYGON")_"</option>",!
     S I="" F  S I=$O(@$$GLPLGN^W4PLGN@(I)) Q:I=""  I I D
     .W "<option "
     . W " value="""_I_""" "
     .W ">"
     . W I_" "_$$H2U^%L1FRM($$NAME^W3AZRIDK($$NMAP^W4PLGN,I))
     .W "</option>",!
   W "</select>",!
  W "</td>"
  ;
  W "<td>&nbsp;</td>"
  W "<td>"
   W "<input type=""text"" id=""adr"" size=""30"" "
    I $$^W4TABLET=2 W "style=""font-size:"_$$^W3FSZ(11)_""" "
   W ">" 
   W $$NBSP^%L1FRM(2)
   W "<input type=""button"" id=""srch"" value=""Search"" onClick=""Search()"" "
    I $$^W4TABLET=2 W "style=""font-size:"_$$^W3FSZ(11)_""" "
   W ">" 
  W "</td>",!
ENDTR ;
 W "</tr>",!
ENDTB ;
 W "</table>",!
 W "</div>",!
 Q
 ;
BTN(ID,VL,PROC,STYLE) ;
 N CLASS
 W "<td "
  W " style="""_STYLE_""" "
  W " onClick="""_PROC_""" "
 W ">"
  W $$^%W1DICT(VL)
 W "</td>"
 Q
 ;
BTNPRM(WD,FG,BG) ;
 N ST S ST="background-color:lightgrey;text-align:center;"
 S ST=ST_"border:3px ridge white;cursor:pointer;font-weight:bold"
 I $G(WD) S ST=ST_";width:"_WD_"%"
 I $L($G(BG)) S ST=ST_";background-color:"_BG
 I $L($G(FG)) S ST=ST_";color:"_FG
 Q ST
 ;
NOTMP(STAM) ;
 I $D(@$$GLTMP^W4PLGN)<10 Q 1
 Q 0
 ;
TMP(STAM) ;
 Q '$$NOTMP
 ;
SHOW(STAM) Q $G(%ARG("FUNC"))="SHOW"
CREATE(STAM) Q $G(%ARG("FUNC"))="CREATE"
ADD(STAM) Q $G(%ARG("FUNC"))="ADD"
 ;
HD ; 
 N N,I,BGCOLOR,COLOR
 W "<table dir="""_$$^%W1DIR_""" style=""width:100%;height:100%;font-size:"_$$^W3FSZ(10)_";"_$$FONTFM^W4CSS1_""" >",! 
 W "<tr>"
   I $G(%ARG("NP")) D
   .S I=%ARG("NP")
   .W "<td style=""text-align:center;color:red;font-weight:bold;font-size:"_$$^W3FSZ(14)_""" >"
   . W I_" "_$$H2U^%L1FRM($$NAME^W3AZRIDK($$NMAP^W4PLGN,I))
   .W "</td>"
   ;
   I '$G(%ARG("NP")) D
   .S I="" F  S I=$O(@$$GLPLGN^W4PLGN@(I)) Q:I=""  I I D
   ..S BGCOLOR="white",COLOR="green"
   ..I $$NPLGN^W4PLGN,I=$$NPLGN^W4PLGN S BGCOLOR="red",COLOR="white"
   ..W "<td id=""tdazr"_I_""" style=""text-align:center;background-color:"_BGCOLOR_";color:"_COLOR_";border:3px lightgrey ridge"" "
   .. W " onClick=""Current('"_I_"')"" "
   ..W ">"
   .. W I_" <span style=""color:"_COLOR_""">"_$$H2U^%L1FRM($$NAME^W3AZRIDK($$NMAP^W4PLGN,I))_"</span>"
   ..W "</td>"
   .
   .I $G(%ARG("CLOSE")) D
   ..W "<td id=""tdazr"_I_""" style=""cursor:pointer;text-align:center;background-color:white;color:red;border:3px lightgrey ridge;font-size:"_$$^W3FSZ(14)_""" "
   .. W " onClick=""Close()"" "
   ..W ">"_$$^%W1DICT("CLOSE")_"</td>"
   ..
 W "</tr>",!
 W "</table>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
