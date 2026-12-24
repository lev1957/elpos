W4ORDENR ; [ 30.12.20 12:36 ] [ 03.12.20 08:02 ] [ 28.08.20 18:33 ] 
 N (JB,%ARG,%REM)
 D NOSELECT^%W1JS
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<br>",!
 ;
 W " <table id=""TblEnd"" width=""80%"" dir="""_$$^%W1DIR_""" border=""0"" style=""font-size:"_$$^W3FSZ(16)_""" cellspacing=""0"" cellpadding=""10"" >",!
 ;
 S GL=$$GL
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S CD=N
 .W "  <tr id=""tr"_CD_""">"
 .S NM=$$SHEM^W4P(CD)
 .S MH=$$MH^W4P(CD)
 .W "   <td id=""nm"_CD_""" colspan=""3"">"_$$H2U^%L1FRM(NM)_"</td>"
 .W "</tr>",!
 .W "<tr>"
 .W "   <td id=""mh"_CD_""" width=""10%"">"_$J(MH,2,2)_"</td>"
 .D SIGN(CD,"+","green")
 .W "   <td align=""center"">"
 . W "<input type=""text"" style=""font-size:"_$$^W3FSZ(22)_""" size=""1"" readonly=""readonly"" id=""qn"_CD_""" value=""0"" >"
 .W "   </td>"
 .D SIGN(CD,"-","red")
 .W "  </tr>",!
 .W "<tr><td colspan=""4""><hr></td></tr>",!
 W " </table>",!
 W "<br>",!
 ;
 D ^W4SBMBCK("")
 W "<br><br>",!
 W "</div>",!
 Q
 ;
 ;
SBM(PRM) ;
 N I,CD,NM,IND,ST,PRMHNMB
 ;
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 S PRMHNMB=NMB
 F I=1:1:$L(PRM,";")-1 D
 .S COUP=$P(PRM,";",I)
 .S CD=$P(COUP,"~") Q:CD=""
 .S QN=$P(COUP,"~",2)
 .S NM=$$SHEM^W4P(CD)
 .S MH=$$MH^W4P(CD)
 .S IND=$O(@$$^W4TMPORD@(99999),-1)+1
 .S ST="0~"_CD_"~"_NM_"~"_MH_"~"_QN
 .S @$$^W4TMPORD@(IND)=ST
 ;
 S @$$^W4TMPORD@("ENDIT")=$H
 D KILL^%W1PRM("ORDEND")
 Q 1
 ;
 ;
WAS(STAM) ;
 I $$HZMH^W3PRCOFR(JB) Q 1
 N NMB S NMB=+$$GETP^%W1PRM("NMB")
 I $D(@$$GL)<10 Q 1
 I $D(@$$^W4TMPORD@("ENDIT")) Q 1
 Q 0
 ;
SIGN(CD,PR,COLOR) ;
 ;I PR="+" S FSZ=48
 ;I PR="-" S FSZ=60
 S FSZ=50
 ;
 W "<td "_$$^W4TOUCH_"=""Plus('"_CD_"','"_PR_"')"" "
 W "style=""font-size:"_$$^W3FSZ(FSZ)_";color:"_COLOR_";cursor:pointer"">"
  W PR
 W "</td>"
 Q
 ;
GL(STAM) ; 
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 N GLN S GLN=$S($$^W4MSD(NMB):"W4ORDENR",1:"W4ORDEND")
 N GL S GL=$$^W4GL(GLN)
 Q GL
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
