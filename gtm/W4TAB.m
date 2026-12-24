W4TAB ; [ 23.02.20 17:08 ] [ 14.11.18 14:48 ] [ 07.09.18 17:11 ] 
 N (JB,%ARG,%REM)
 S W4TAB=$$GLTAB
 S MENU=$G(%ARG("MENU"))
 I MENU="" W "A MENU NOT DEFINED !" Q
 I '$G(%ARG("TAB")) S %ARG("TAB")=1
 ;
  W "<table cellpadding=""2"" cellspacing=""2"" "
   W " style=""position:absolute;top:20px;height:40px;left:10%;width:80%;background-color:lightgrey;cursor:pointer"" "
  W ">",!
   W "<tr>"
     S N="" F  S N=$O(@W4TAB@(MENU,N)) Q:N=""  D
     .S A=$G(^(N))
     .S NM=$P(A,";")
     .S CMD=$P(A,";",2)
     .I NM="" Q
     .W "<td class=""tab"" id=""tab"_N_""" dir="""_$$^%W1DIR_""" "
     . I N=$G(%ARG("TAB")) W "style='background-color:white'"
     . I N'=$G(%ARG("TAB")) W "style='background-color:lightgrey'"
     . W " onClick=""OnTabClick('"_CMD_"','"_N_"')"" "
     .W ">"
     .  W $$^%W1DICT(NM)
     .W "</td>",!
     ;
     W "<td style=""background-color:red;color:white;width:10%;font-weight:bold;border:2px solid grey;text-align:center"" "
     W "    onClick=""Back()"" >"
       W $$^%W1DICT("BACK")
     W "</td>"
   W "</tr>",!
  W "</table>",!
 W "</div>",!
 ;
 Q
 ;
 ;
GLTAB(STAM) ;
 N GLTAB S GLTAB=$$^W4GL("W4TAB")
 Q GLTAB
 ;
TABTO(PRM) ;
 N MENU,N
 S MENU=$P(PRM,";") I MENU="" Q "<PUSTO>"
 S N=$P(PRM,";",2) I N="" S N=1
 N A,CMD
 S A=$G(@$$GLTAB@(MENU,N))
 S CMD=$P(A,";",2)
 S:CMD="" CMD="<PUSTO>"
 Q CMD
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
