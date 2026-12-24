W4CHNMKB ; [ 04.08.25 12:22 ] [ 29.04.25 13:55 ] [ 27.03.25 15:36 ] 
 N (JB,%ARG)
 W "<div dir="""_$$^%W1DIR_""" align=""center"" style=""font-size:"_$$^W3FSZ(21)_""">",!
 W "<span style=""font-size:"_$$^W3FSZ(21)_";COLOR:BROWN"">"_$$^%W1DICT("CHOICEMKBL")_"</span>",!
 W "<br><br>"
 W "<table>"
 W "<tr>"
  W "<td>"
  W " <select id=""mkbl"" style=""font-size:"_$$^W3FSZ(18)_""">",!
  W " <option value=""0"" "
  W " >",!
   W $$^%W1DICT("CHOICEMKBL")
  W " </option>",!
  ;
  S VRM=$$^W4MAIN("VRM") K @VRM
  N N S N="" F  S N=$O(@$$^W4GL("NAME")@(N)) Q:N=""  I N,N?5N D
  .I '$$CHKRCVR^W4HZGMLZ(N) Q
  .N IND,NM S NM=$$^W4NAME(N) 
  .S IND=$$INVH^%L1FRM(NM)
  .S IND=$$ENG^%L1FRM(IND,10)_"_"_N
  .S @VRM@(IND)=$$^W4NAME(N)
  ;
  S HZM=+$$GETP^%W1PRM("HZM")
  N N S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
  .N A S A=$G(^(N))
  .W " <option value="""_N_""" "
  .I N=$$MKBL^W4HZMST(HZM) W " selected=""selected"" "
  .W " >",!
  . W $$H2U^%L1FRM(A)
  .W " </option>",!
  W " </select>",!
  W "</td>"
 W "</tr>",!
 ;
 W "<tr><td>&nbsp;</td></tr>",!
 ;
 W "<tr>"
  W "<td>"
   W "<input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""" "
   W " onClick=""Submit()"" style=""color:green;width:100%;font-size:"_$$^W3FSZ(18)_""" >"
  W "</td>"
 W "</tr>"
 ;
 W "<tr><td>&nbsp;</td></tr>",!
 ;
 W "<tr>"
  W "<td>"
   W "<input type=""button"" value="""_$$^%W1DICT("BACK")_""" "
   W " onClick=""Back()"" style=""color:red;width:100%;font-size:"_$$^W3FSZ(18)_""" >"
  W "</td>"
 W "</tr>"
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
SET(MKBL) ;
 N HZM S HZM=$$GETP^%W1PRM("HZM") Q:'HZM
 N OLD S OLD=$$MKBL^W4HZMST(HZM)
 D PUT^W4HZMST(HZM,"MKBL",MKBL) 
 S @$$^W4GL("W4MKBPR")@(+$H,$P($H,",",2))=HZM_"\"_OLD_"\"_MKBL_"\"_$$^W4MYDVN
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
