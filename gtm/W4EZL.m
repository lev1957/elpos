W4EZL ; [ 16.08.26 18:56 ] [ 28.06.22 11:19 ] [ 18.05.20 11:17 ] 
 N (JB,%ARG)
 S JB=+$G(JB)
 D KILL^%W3DEB("W4EZL")
 D PUT^%W3DEB("W4EZL","%ARG=[%ARG")
 I $G(JB)="" W " JB number is not defined ! " Q
 ;
 D PUT^%W1PRM("LKHR",$G(%ARG("CODE")))
 S LKHR=$G(%ARG("CODE"))
 ;
 ;
 W "<div id=""maindiv"" align=""center"" >",!
 ;
 W "<table id=""TblLkhR"" dir="""_$$^%W1DIR_""" border=""0"" "
 W " cellspacing=""0"" style=""color:black"" "
 W " width="""_$$WD_""">",!
 ;
 W "<tr>"
 W "  <td "_$$^%W1ALIGN_" "
 W ">" 
       W "<input type=""checkbox"" id=""chkmain"" "
       W " />"
 W "&nbsp;"_$$^%W1DICT("SHOWMAINCUSTOMS")
 W "  </td>",!
 I $$^W4TABLET'=2 W "  <td colspan=""2"">&nbsp;</td>",!
 W "</tr>"
 W "<tr><td>&nbsp;</td><td></td><td></td></tr>",!
 ;
 W " <tr>"
 W "  <td>"
 W $$^%W1DICT("MAINCUSTOMER")
 W "&nbsp;:&nbsp;"
 ;
 W "   <input id=""lkhr"" type=""text"" size=""12"" maxlength=""12"" "
    W " onChange=""FindMain()"" ",!
    W " onFocus=""this.select()"""
    W " value="""_$G(%ARG("CODE"))_""""
    W " />&nbsp;",!
    W "<img id=""filter"" src=""w3filter.jpg"" "
    W " onClick=""FindMain()"" "
    W " />",!
 W "  </td>",!
 ;
 N LKHNAME S LKHNAME=$$LKH^W4L(LKHR)
 ;
 W "  <td "_$$^%W1ALIGN_" id=""lkhr1"" style="""_$$FONTFM^W3CSS_";font-weight:bold;width:50%"">"
       W "&nbsp;"_$$H2U^%L1FRM(LKHNAME)
 W "  </td>",!
 W " </tr>",!
 W "</table>",!
 ;
 W "<br />",!
 ;
 W "<table id=""TblLkh"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" "
 W " style=""background-color:white;color:black"" width="""_$$WD_""" "
 W ">",!
 W " <tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W " ;color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "  <th width=""10%"">"_$$^%W1DICT("NPP")_"</th>"
 W "  <th width=""30%"">"_$$^%W1DICT("CUSTCODE")_"</th>"
 W "  <th width=""60%"">"_$$^%W1DICT("CUSTOMNAME")_"</th>"
 W " </tr>",!
 N N,NN,I
 D GLLK
 K @GLLK
 ;
 I LKHR D
 .N I,N
 .S N="" F I=1:1 S N=$O(@$$^W4GL("P1EZLI")@(LKHR,N)) Q:N=""  D
 ..S @GLLK@(N)=$G(@$$^W4GL("P1EZLI")@(LKHR,N))
 ..S @GLLK@(N,"I")=I
 .S N="" S N=$O(@GLLK@(N)) D LINE(1,N)
 .F I=2:1 S N=$O(@GLLK@(N)) Q:N=""  D LINE(I,N)
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SAVEND ;
 N N,LKHR
 S LKHR=$$GET^%W1PRM("LKHR") Q:'LKHR
 D GLLK
 S N="" F  S N=$O(@$$^W4GL("P1EZL")@(N)) Q:N=""  D
 .N A S A=$$SPA^%L1FRM($G(^(N))) Q:A=""
 .I A=LKHR K @$$^W4GL("P1EZL")@(N)
 ;
 K @$$^W4GL("P1EZLI")@(LKHR)
 ;
 N N S N="" F  S N=$O(@GLLK@(N)) Q:N=""  D
 .I $D(@GLLK@(N,"DEL")) Q
 .I $L(LKHR)<4 Q
 .S @$$^W4GL("P1EZLI")@(LKHR,N)=$G(@GLLK@(N))
 .S @$$^W4GL("P1EZL")@(N)=LKHR
 K @GLLK
 Q
 ;
 ;
GLLK S GLLK=$$^W4MAIN("TMPLKH")
 Q
 ;
 ;
LINE(I,N) ;
 W "<tr id=""trid"_I_""">"
  W " <td align=""center"">"
  ;
  W "  <span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"" "
  W "   onClick=""NewLine('"_I_"')""> + "
  W "  </span><br />"
  W "  <span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""""
  W "   onClick=""DeleteRow('"_I_"')"" > - </span>"
  W " </td>",!
  ;
  W " <td style=""text-align:center"" >"
   W $$VVLK(I_";"_N)
  W "  </td>",!
  ;
  N LKHNAME S LKHNAME=$$LKH^W4L(N)
  W "  <td "_$$^%W1ALIGN_" id=""custnm"_I_""" >"
       W "&nbsp;&nbsp;"_$$H2U^%L1FRM(LKHNAME)
  W "  </td>",!
 W "</tr>",!
 Q
 ;
 ;
SETCUST(PRM)
 N LK,I
 S LK=$P(PRM,";")
 I LK="" Q "CODENOTEXIST"
 S I=$P(PRM,";",2)
 N MAIN S MAIN=$$GET^%W1PRM("LKHR")
 I LK=MAIN Q "CUSTEQMAIN"
 N GLLK D GLLK
 I $G(@GLLK@(LK,"I")),^("I")'=I Q "SAMECODE"
 I '$$D^W4L(LK) Q "CODENOTEXIST"
 I '$$ISCR^W4L(LK) Q "CUSTNOTCREDIT"
 S @GLLK@(LK)=""
 S @GLLK@(LK,"I")=I
 N LK1 S LK1=$$LKH^W4L(LK)
 Q "OK~"_$$H2U^%L1FRM(LK1)
 ;
DELROW(LK) ;
 Q:$G(LK)=""
 N GLLK D GLLK
 I '$D(@GLLK@(LK,"DEL")) S ^("DEL")=1 Q
 K @GLLK@(LK,"DEL")
 Q
 ;
VVLK(PRM) ;
 N I,VL
 S I=$P(PRM,";")
 S VL=$P(PRM,";",2)
 N FIND S FIND="Find('custcd"_I_"','custcd"_I_"','LKH','','','','','','SetCust(\'"_I_"\')')"
 N A
 S A="<input type=""text"" size=""12"" maxlength=""12"" "
 S A=A_"id=""custcd"_I_""" "
 S A=A_"onChange="""_FIND_""" "
 S A=A_"value="""_$G(VL)_""" >&nbsp;"
 S A=A_"<img id=""filter"" src=""w3filter.jpg"" "
 S A=A_" onClick="""_FIND_""""
 S A=A_" >"
 Q A
 ;
WD() ; 
 I $$^W4TABLET=2 Q "98%"
 Q "80%"
 
 
 
 
 
