W1VERS ; [ 27.11.11 09:22 ] [ 26.12.09 20:39 ] [ 25.12.09 06:32 ]
 N (JB,%ARG,%REM)
 S LNG1=$G(%ARG("LNG1"))
 S LNG2=$G(%ARG("LNG2"))
 W "<div dir=""LTR"" align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 S DT="" F  S DT=$O(@VERSION@(DT),-1) Q:DT=""  D
 .W "<span style=""font-size:"_$$^W3FSZ(18)_""">Version Date "_$ZD(DT,"DD.MM,YY")_"</span><br>",!
 .W "<table dir=""LTR"" id=""TblVersion"_DT_""" cellspacing=""1"" width=""90%"" border=""1"">",!
 .S N="" F  S N=$O(@VERSION@(DT,N)) Q:N=""  D
 ..S TXT=$G(^(N))
 ..W " <tr id="""_N_""">",!
 ..W "  <td>",!
 ..W N
 ..W "  </td>",!
 ..I $G(%ARG("EDIT")) D
 ...W "    <input type=""text"" id=""vl2"_N_""" maxlength=""80"" size=""40"" value="""_VL_""" onChange=""Change()""
 ...W " >"
 ..I '$G(%ARG("EDIT")) D
 ...W $$H2U^%L1FRM(TXT)
 .W "  </td>",!
 .W " </tr>",!
 W "</table>",!
 ;
 W "<br/>"
 W "<div id=""divbut"">"
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   I $$EDIT D
   .W "<td>"
   .  D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,100")
   .W "</td>"
   .W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>"
  W "</tr>",!
ETB ;
 W "</table>",!
 W "</div>",!
 Q
 ;
SAVE(PRM) ;
 D PUT^%W3DEB("W1VERS-SAVE","PRM=PRM")
 N IND,TXT,LNG
 S IND=$P(PRM,";") Q:IND=""
 S TXT=$P(PRM,";",2)
 S TXT=$$CNWEB^%L1FRM(TXT)
 I $$^%W1LNG="H" S TXT=$$INVH^%L1FRM(TXT)
 S ^[$$^W3MAIN]W1VERS(DT,LNG,IND)=TXT
 Q
