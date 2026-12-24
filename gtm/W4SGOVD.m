W4SGOVD ; [ 27.03.25 12:10 ] [ 26.03.25 13:40 ] [ 01.01.25 13:50 ] 
 N (JB,%ARG,%REM)
 D ^W4LEVSPR
 S TMP=$$BG^W4MAIN("TMPREP")_"""G"")"
 ;
 W "<br><br>",!
 W "<div align=""center"">",!
  W "<table id=""TblOvd"" border=""1"" dir="""_$$^%W1DIR_""" cellspacing=""0"" cellpadding=""7"">",!
   W "<tr>",!
    W "<th>"_$$^%W1DICT("WORKERNUMBER")_"</th>",!
    W "<th>"_$$^%W1DICT("WORKERNAME")_"</th>",!
    W "<th>"_$$^%W1DICT("ENTRANCEDATE")_"</th>",!
    W "<th>"_$$^%W1DICT("ENTRANCETIME")_"</th>",!
    I $$CLKOUT D
    .W "<th>"_$$^%W1DICT("EXITTIME")_"</th>",!
    W "<th>"_$$^%W1DICT("WORKTIME")_"</th>",!
    W "<th>"_$$^%W1DICT("EXIT")_"</th>",!
   W "</tr>",!
   ;
   F I=1:1 Q:'$D(@TMP@(I))  D
   .N A S A=$G(^(I))
   .S NMBOV=$P(A,"\")
   .W "<tr id=""tr"_I_""" >",!
   . W "<td>"
   .  W NMBOV
   . W "</td>"
   . W "<td>"
   .  W $$H2U^%L1FRM($P(A,"\",2))
   . W "</td>"
   . W "<td>"
   .  W $P(A,"\",3)
   . W "</td>"
   . W "<td>"
   .  W $P(A,"\",4)
   . W "</td>"
   . I $$CLKOUT D
   . . W "<td dir=""LTR"" >"
   .  .  D TIMEOUT(NMBOV)  
   . . W "</td>"  
   .
   . W "<td>"
   .  W $P(A,"\",5)
   . W "</td>"
   . W "<td >"
   .  W "<input type=""checkbox"" id=""chk"_I_""" checked=""checked"" "
   .   W " onClick=""CheckBox('"_I_"',this)"" "
   .   W " style=""display:none"" ",!
   .  W ">"
   . W "<label id =""lbov"_I_""" for=""chk"_I_""">"
   .  N RZ S RZ=35
   .  W "<img src=""w4chkboxc.png"" height="""_RZ_""" width="""_RZ_"px"">"
   . W "</label>"
   . W "</td>"
   .W "</tr>",!
  W "</table>",!
 W "</div>",!
 ;
 W "<br><br>",!
 ;
 D DIVBUT
 Q
 ;
DIVBUT ;
 W "<div id=""divbut"" align=""center"">"
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
 W "<tr>",!
  W " <td>",!
   D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,100")
   W "</td>",!
   W "<td>&nbsp;</td>",!
   W "<td>",!
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W " </td>",!
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SBM(PRM) ;
 D PUT^%W3DEB("W4SGOVD-SBM","PRM=PRM")
 N I,OV0,OV,DAT,SEC,OK,RESM
 S OK=1
 F I=1:1:$L(PRM,";")-1 D
 .S OV0=$P(PRM,";",I)
 .S OV=OV0 I OV0["^" S OV=$P(OV0,"^")
 .I $G(@$$^W4GL("FILE")@(OV,"CIO"))="O" Q
 .N SGOVD S SGOVD=1
 .S OK=$$SETTM^W4CLKVW(OV0,"O") Q:$P(OK,";")=0
 ;
 Q OK
 ;
 ; 
TIMEOUT(OV) ; 
  N I
  W "<select id=""shaa"_OV_""" >",!
  F I=0:1:23 D
  . W "<option "
  . I I=+$ZD($H,"24") W " selected=""selected"" "
  . W ">"_$TR($J(I,2)," ",0)
  . W "</option>",! 
  W "</select>",! 
 ;
  W "<select id=""min"_OV_""" >",!
  F I=0:1:59 D
  . W "<option "
  .  I I=+$ZD($H,"60") W " selected=""selected"" "
  . W ">"_$TR($J(I,2)," ",0)
  . W "</option>",! 
  W "</select>",! 
 Q
 ;
 ; 
CLKOUT() ; 
 I $$PAPJ^W4PRM Q 1 
 Q +$G(@$$^W4PRM@("ZCLKOUT"))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
