W4GRDLM ; [ 31.12.20 10:17 ] [ 26.10.16 13:15 ] [ 12.01.15 12:51 ] 
 N (JB,%ARG,%REM)
 S GRDLM=$G(@$$^W4PRM@($$IND))
 S NMGR=""
 I GRDLM D
 .S NMGR=$G(@$$^W4GL("PARSUG")@(GRDLM))
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br><br>",!
 W "<table dir="""_$$^%W1DIR_""">",!
  W "<tr>"
   W "<td align=""center"" >"
   W $$^%W1DICT("GROUPNUMBER")
   W $$NBSP^%L1FRM(3)
   W "<input type=""text"" size=""5"" id=""gr"" "
   W " value="""_GRDLM_""" />",!
  W "</td>",!
  W "<td id=""nmgr"">"
   W $$H2U^%L1FRM(NMGR)
  W "</td>"
  W "<td width=""10%"">&nbsp;</td>" 
  ;
  W "  <td align=""center"">",!
   D ROUNDBUT^%W1JS("submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")
  W "  </td>",!
  ;
  W "  <td align=""center"">",!
   D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
  W "  </td>",!
  W "</tr>",!
 W "</table>",!
 ;
 W "<br><br>"
 ;
 W "<div style=""position:absolute;top:150px;left:30%;width:40%;height:70%;overflow-y:auto;background-color:white;border:grey solid 2px"" >",!
  W "<table style=""background-color:white"" >",!
  S N="" F  S N=$O(@$$^W4GL("PARSUG")@(N)) Q:N=""  D
  .N A S A=$G(^(N))
  .W "<tr onClick=""ClickGr('"_N_"')"" style=""cursor:pointer"" "
  . W " onMouseOver=""this.style.backgroundColor='lightgrey'"""
  . W " onMouseOut=""this.style.backgroundColor='white'"""
  .W ">",!
  . W "<td>"
  .   W N
  . W "</td>" 
  . W "<td>"
  .  W $$H2U^%L1FRM(A)
  . W "</td>"
  .W "</tr>",!
 W "</table>"
 W "</div>",!
 Q
 ;
SUBMIT(PRM) ;
 N PIZUL
 S PIZUL=$P(PRM,";",2)
 N GR S GR=$P(PRM,";") Q:GR=""
 S @$$^W4PRM@($S(PIZUL:"DELIMGR",1:"DLMGR"))=GR
 Q
 ;
IND(STAM)
 I $G(%ARG("PIZUL")) Q "DELIMGR"
 Q "DLMGR"
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
