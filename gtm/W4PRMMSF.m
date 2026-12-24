W4PRMMSF ; [ 29.12.21 08:16 ] [ 28.01.16 05:27 ] [ 18.01.16 12:14 ] 
 N (JB,%ARG,%REM,CRD)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<span style=""font-size:"_$$^W3FSZ(14)_";"_$$FONTFM^W3CSS_""">"
  W $$^%W1DICT("MASEFONPARAMETERS")
 W "</span>",!
 W "<br>"
 W "<br>",!
 W "<table border=""1"" "
  W "cellspacing=""0"" cellpadding=""3"" >"
  ;
  D COL("COLXMLZ","colxmlz",3)
  D COL("COLYMLZ","colymlz",6)
  D COL("COLXSH","colxsh",4)
  D COL("COLYSH","colysh",6)
  D COL("COLXGRMSF","colxgr",4)
  D COL("COLYGRMSF","colygr",5)
  D COL("COLXPRTMSF","colxprt",3)
  D COL("COLYPRTMSF","colyprt",6)
  D COL("COLXADD","colxadd",2)
  D COL("COLYADD","colyadd",6)
 ;
 W "</table>",!
 ;
 W "<br><br>",!
 W "<table>",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,70")
   W "</td>"
   ;
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,70")
   W "</td>"
  W "</tr>",!
 ;
 W "</div>",!
 Q
 ;
 ;
SUBMIT(PRM) ;
 S @$$^W4PRM@("MSF","COLXMLZ")=$P(PRM,";")
 S @$$^W4PRM@("MSF","COLYMLZ")=$P(PRM,";",2)
 S @$$^W4PRM@("MSF","COLXSH")=$P(PRM,";",3)
 S @$$^W4PRM@("MSF","COLYSH")=$P(PRM,";",4)
 S @$$^W4PRM@("MSF","COLXGR")=$P(PRM,";",5)
 S @$$^W4PRM@("MSF","COLYGR")=$P(PRM,";",6)
 S @$$^W4PRM@("MSF","COLXPRT")=$P(PRM,";",7)
 S @$$^W4PRM@("MSF","COLYPRT")=$P(PRM,";",8)
 S @$$^W4PRM@("MSF","COLXADD")=$P(PRM,";",9)
 S @$$^W4PRM@("MSF","COLYADD")=$P(PRM,";",10)
 Q 1
 ;
 ;
COL(NAME,ID,DFLT)
  W "<tr>"
  W " <td>"
   W $$^%W1DICT(NAME)
  W " </td>"
  W " <td>"
   W " <select id="""_ID_""" >",!
     X "S "_NAME_"=$$"_NAME_"^W4PRM" I '@NAME S @NAME=DFLT
     F I=2:1:8 D
     .W "&nbps;<option value="""_I_""" "
     .I I=$G(@NAME) W " selected=""selected"" "
     .W ">&nbsp;"_I_"&nbsp;</option>&nbsp;"
   W "</select>",!
  W " </td>"
  W "</tr>",!
 Q
 
 
 
