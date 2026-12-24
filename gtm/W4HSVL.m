W4HSVL ; [ 24.02.17 15:13 ] [ 23.02.17 19:57 ] [ 
 N (JB,%ARG,%REM)
 ;
 I $G(%ARG("SHOW"))=0 Q
 I $G(%ARG("NEW"))!$G(%ARG("IND")) D ^W4HSVLRG($G(%ARG("REG"))) Q
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
  D ^W4BUTTON("new",$$^%W1DICT("CREATENEWFILE2HASHAVSHEVET"),"CreateNewFile('"_$$REG_"')")
 ; 
  W "<br><br>",!
 W "<span>"_$$^%W1DICT("MOVCUST2HSVPROTOCOL")_"</span>"
 W "<table dir="""_$$^%W1DIR_""" border=""1"" width=""40%"" cellspacing=""0"" cellpadding=""0"">",!
 W "<tr>"
  W "   <th>"_$$^%W1DICT("DOINGTIME")_"</th>"
  W "   <th>"_$$^%W1DICT("FILECONTENT")_"</th>"
 W "</tr>",!
 ;
 N A,N
 S HSVLGL=$$^W4GL("W4HSVL")
 ;
 S ZMAN="" F  S ZMAN=$O(@HSVLGL@(ZMAN),-1) Q:ZMAN=""  D
 .S TM=$E(ZMAN,1,5)_","_+$E(ZMAN,6,10)
 .S ZBIZUA=$ZD(TM,"DD.MM.YY  24:60")
 .S SUGFILE=$G(@HSVLGL@(ZMAN))
 .S SUGFILE1=""
 .I SUGFILE=1 S SUGFILE1=$$^%W1DICT("CUSTOMSWITHCREDIT")
 .I SUGFILE=2 S SUGFILE1=$$^%W1DICT("NEWCUSTOMS")
 .W "<tr style=""cursor:pointer"" onClick=""Show('"_ZMAN_"')"">"
 . W "<td> &nbsp;"_ZBIZUA_" &nbsp;</td><td> &nbsp;"_SUGFILE1_"&nbsp; </td>",!
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
REG(STAM) ;
 Q $G(%ARG("REG"))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
