W3MEMBER ; [ 11.10.26 02:30 ] [ 10.06.14 15:20 ] [ 12.06.12 10:44 ] 
 N (JB,%ARG)
 S MSD=$$GET^%W1PRM("MSD") I MSD="" Q
 D VIEW
 Q
 ;
CHECKPSW(PRM) ;
 N JB,USER,PSW
 S JB=$P(PRM,";")
 D KILL^%W3DEB("W3MEMBER")
 D PUT^%W3DEB("W3MEMBER","PRM=PRM")
 S USER=$P(PRM,";",2)
 S PSW=$P(PRM,";",3)
 N A S A=$$TEST^W3ORDLK(USER_"~"_PSW)
 I A D PUT^%W1PRM("CODE",USER)
 Q +A
 ;
 ;
VIEW ;
 N WD S WD="100%"
 W "<tr>",!
 W "<td>&nbsp;</td><td align=""center"">",!
  W "<table dir='"_$$^%W1DIR_"' border='0' cellpadding='5' width='100%'>",!
  W " <tr>",! ;---------------- NEW ORDER ----------
  W "  <td width=""90%"" align=""center""><input type='button' name='neword' id='newordid'"
        W " class='btnmenu' style='width:"_WD_"'"
        W " value='"_$$^%W1DICT("NEWORD")_"'"
        W " onClick=""NewOrdMemb('"_$G(JB)_"')"" />",!
  W "  </td>",!
  W " </tr>",!
  ;
  D OPT
  ;
  W " <tr>",!
  W "  <td align=""center"">",!
     W "<input type='button' name='back' id='backid'"
     ;;W " style='width:70%;font-size:14pt;color:red'"
     W " class='btnback' style='width:"_WD_"'"
     W " value='"_$$^%W1DICT("BACK")_"' "
     W " onClick=""Back2Enter('"_$G(MSD)_"')"" />"
  W "  </td>",!
  W " </tr>",!
  W "</table>",!
 W "</td>",! ;------------------- END BUTTON COLUMNS
 ;
 W "<td width=""20%"" >&nbsp;</td>",!
 W "</tr>",!
 W "<tr><td>&nbsp;</td></tr>",!
 W "<tr><td>&nbsp;</td></tr>",!
 W "<tr><td colspan=""2"" style='font-size:"_$$^W3FSZ(18)_"'>"
 I '$$DEMO^W3PRM(MSD) W $$LEVREF
 W $$^%W1DICT("LEVMAIN")
 I '$$DEMO^W3PRM(MSD) W "</a>"
 W "</td></tr>",!
 W "<tr><td colspan=""2"" style='font-size:"_$$^W3FSZ(18)_"'>",!
 I '$$DEMO^W3PRM(MSD) W $$LEVREF
 W " WWW.2ORDER.ORG"
 I '$$DEMO^W3PRM(MSD) W "</a>"
 W "</td></tr>",!
 W "</table>",!
 W "</div>",!
 Q
LEVREF(STAM) ;
 ;;Q "<a href=""http://www.2order.org"" target=""_blank""> "
 Q "<a href="""_$$SITE^W3MAIN_""" target=""_blank""> "
 ;
OPT ;
  S:'$D(WD) WD="100%"
  W " <tr>",! ;------------------- COPY OLD ORDER ------------
  W " <td align=""center"">",!
     W "<input type='button' name='oldord' id='oldordid'"
     W " class='btnmenu' style='width:"_WD_"'"
     W " value=' "_$$^%W1DICT("OLDORDCOPY")_" ' "
     W " onClick=""ListOrd('"_$G(JB)_"')"" />"
  W "  </td>",!
  W " </tr>",!
  W !
  W " <tr>",! ;------------------- ORDER STATUS ----------
  W " <td align=""center"">",!
     W "<input type='button' name='ordstat' id='ordstatid'"
     W " class='btnmenu' style='width:"_WD_"'"
     W " value=' "_$$^%W1DICT("ORDERLIST")_" ' "
     W " onClick=""ListOrdRep('"_$G(JB)_"')"" />"
  W "  </td>",!
  W " </tr>",!
  W !
  W " <tr>",! ;-------------------EDIT PROFILE -------------
  W " <td align=""center"">",!
     W "<input type='button' name='prof' id='profid'"
     W " class='btnmenu' style='width:"_WD_"'"
     W " value='"_$$^%W1DICT("EDITPROFILE")_"' "
     W " onClick=""ToProfile('"_JB_"')"" />"
  W "  </td>",!
  W " </tr>",!
  Q
 ;
SEL ;
  W " <tr>",!
     W " <td id=""hello"" colspan=""2"""
     W "align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" style=""padding:0px;font-size:"_$$^W3FSZ(12)
     I $$SFC^W3CSS W ";color:red"
     I $$COLORDARK^W3CSS W ";color:white"
     W """>",!
     W " </td>",!
  W "</tr>",!
  ;
  I '$$OUTCOMP^W3VHOD D
  .W "<tr>",!
  .   W "<td dir="""_$$^%W1DIR_""" align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" style=""padding:0px;font-size:"_$$^W3FSZ(11)_""">",!
  .    W "<select id=""selopt"" style=""font-size:"_$$^W3FSZ(10)_""" onChange=""SelClick('"_JB_"')"" >",!
  .     W " <option >"_$$^%W1DICT("OPTIONSFORYOU")_"</option>",!
  .     W " <option value=""copy"" >"_$$^%W1DICT("OLDORDCOPY")_"</option>",!
  .     W " <option value=""list"" >"_$$^%W1DICT("ORDERLIST")_"</option>",!
  .     W " <option value=""unit"" >"_$$^%W1DICT("UNITORDER")_"</option>",!
  .     W " <option value=""profile"" >"_$$^%W1DICT("EDITPROFILE")_"</option>",!
  .    W "</select>",!
  .   W "</td>",!
  .   ;
  .   W "<td align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >"
  .   ;;I $$SFC^W3CSS D
  .   .W "<img src=""w3sfdo.jpg"" onClick=""SelClick('"_$G(JB)_"')"" />",!
  .   ;;I '$$SFC^W3CSS D
  .   .D ROUNDBUT^%W1JS("rbtsubmit",$$^%W1DICT("GO"),"SelClick("_$G(JB)_")",$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)_";color:green;width:100%")
  .   W "</td>"
  .W " </tr>",!
  Q
CODE(LKH) ;
 S LKH=$TR(LKH,"!-","")
 I LKH="" Q 0
 D PUT^%W1PRM("CODE",LKH)
 N LKH1 S LKH1="0"
 S LKH1=$$LKH^W3L(LKH)
 Q $$^%W1DICT("HELLO")_" "_$$H2U^%L1FRM(LKH1)
 
