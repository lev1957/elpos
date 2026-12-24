W4PRMPIC ; [ 25.05.25 11:20 ] [ 22.05.25 17:34 ] [ 29.12.19 10:23 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 D ^%W1HD("ZAGPARAMETERS")
 W "<p>&nbsp;</p>" ; -------------- TABLE TYPES LIST
 ;
 ; ---------------------------- TABLE TYPE PARAMETERS
 W "<table>",!
   W "<tr>"
    W "<td>"_$$^%W1DICT("TOPORDBGCOLOR")_"</td>"
    D TDCOLOR("topordbgcolor","BDBG1") 
  W "</tr>",!
  ;
  W "<tr>"
    W "<td>"_$$^%W1DICT("BOTORDBGCOLOR")_"</td>"
    D TDCOLOR("botordbgcolor","BDBG2") 
  W "</tr>",!
  ;
  W "<tr>"
    W "<td>"_$$^%W1DICT("HDBGCOLOR")_"</td>"
    D TDCOLOR("hdbgcolor","THBG") 
  W "</tr>",!
  ;
  W "<tr>"
    W "<td>"_$$^%W1DICT("HDFGCOLOR")_"</td>"
    D TDCOLOR("hdfgcolor","THFG") 
  W "</tr>",!
  ;
  W "<tr>"
    W "<td>"_$$^%W1DICT("BOTBGCOLOR")_"</td>"
    D TDCOLOR("botbgcolor","BTBG") 
  W "</tr>",!
  ;
  W "<tr>"
    W "<td>"_$$^%W1DICT("BOTFGCOLOR")_"</td>"
    D TDCOLOR("botfgcolor","BTFG") 
  W "</tr>",!
  ;
  W "<tr>"
    W "<td>"_$$^%W1DICT("PICBGCOLOR")_"</td>"
    D TDCOLOR("picbgcolor","PICBG") 
  W "</tr>",!
  ;
  W "<tr>"
    W "<td>"_$$^%W1DICT("ZAGDOPSZ")_"</td>"
    W "<td>" 
     W "<select id=""dopsz"" >",!
      F I=1:1:10 D
      . W "<option value="""_I_""" "
      .  I I=+$G(@$$^W4PRM@("ZAG","DOPSZ"),4) W " selected=""selected"" " 
      . W ">"
      .   W I 
      . W "</option>",!
     W "</select>",!
    W "</td>"
  W "</tr>",!
  ;
  W "<tr>"
    W "<td>"_$$^%W1DICT("ZAGCOLPIC")_"</td>"
    W "<td>"
     W "<select id=""colpic"" >",!
      F I=1:1:2 D
       .W "<option value="""_I_""" "
       . I I=+$G(@$$^W4PRM@("ZAG","COLPIC"),1) W " selected=""selected"" " 
       .W ">"
       .  W I 
       .W "</option>",!
     W "</select>",!
    W "</td>"
  W "</tr>",!
  ;
  W "<tr>"
    W "<td>"_$$^%W1DICT("ZAGWDORD")_"</td>"
    W "<td>"
     W "<select id=""wdord"" >",!
      F I=30:5:60 D
      .W "<option value="""_I_""" "
      .  I I=+$G(@$$^W4PRM@("ZAG","WDORD"),40) W " selected=""selected"" " 
      . W ">"
     .    W I 
     .  W "</option>",!
     W "</select>",!
    W "</td>"
  W "</tr>",!
  ;
  W "</table>",!
 ;
 W "<br><br>",!
 ;
 W "<div id=""divbut"" align=""center"">",!
 W "<table>",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,70")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,70")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "</div>",!
 Q
 ;
 ;
SUBMIT(PRM) ;
 N (JB,%ARG,%REM,PRM)
 S BDBG1=$P(PRM,";",1)
 S BDBG2=$P(PRM,";",2)
 S THBG=$P(PRM,";",3)
 S THFG=$P(PRM,";",4)
 S BTBG=$P(PRM,";",5)
 S BTFG=$P(PRM,";",6)
 S PICBG=$P(PRM,";",7)
 S DOPSZ=$P(PRM,";",8)
 S COLPIC=$P(PRM,";",9)
 S WDORD=$P(PRM,";",10)
 ;
 N I F I="BDBG1","BDBG2","THBG","THFG","BTBG","BTFG","PICBG","DOPSZ","COLPIC","WDORD" D
 .S @$$^W4PRM@("ZAG",I)=$G(@I)
 Q 1
 ;
 ;
VLCOLOR ;
 W " value="""_$$^%W1DICT("TODEFINECOLORPRESSHERE")_""" "
 Q
 ;
SAVE ; 
 Q 
 ;
 ; 
TDCOLOR(ID,IND) ;
  W "<td>"
    W "<input type=""text"" id="""_ID_""" "
    W " readonly=""readonly"" size=""30"" "
    W " style="""
    S BG=$G(@$$^W4PRM@("ZAG",IND))
    W " background-color:"_BG,!
    W """ "
    D VLCOLOR
    W " onClick=""OnClickBgColor('"_ID_"')"""
   W "/>"
 W "</td>"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
