W3FNDLK ; [ 10.06.23 05:16 ] [ 29.10.18 15:58 ] [ 17.10.18 12:24 ] 
 N (JB,%ARG,%REM)
 N TDWIDTH,TDALIGN,TDDIR
 D KILL^%W3DEB("W3FNDLK")
 D PUT^%W3DEB("W3FNDLK","%ARG=[%ARG")
 S PR800=$$GET^%W1PRM("PR800")
 ;
 N MSD S MSD=$$GET^%W1PRM("MSD")
 ;
 D PUT^%W3DEB("W3FNDLK","MSD=MSD")
 ;
 N GL S GL="^[$$^W3MAIN]LKH"
 ;
 W "<div align=""center"">",!
 W "<br>",!
 ;
 W "<span style=""color:red;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
  W $$^%W1DICT("INPUTCUSTDETAILSFORSEARCH")
 W "</span>",!
 W "<br><br>",!
 W "<table border=""0"" style=""border:solid;border-style:groove;border-color:#eaeaea;cellpadding:10;background-color:white;color:black"" width=90% border=0 dir="""_$$^%W1DIR_""" >",!
 W "<tr><td align=""center"" colspan=""4"">" D GROUPS^W4LHB W "</td></tr>",!
 W "<tr>" D NAME,COMP W "</tr>",!
 ;
 W "<tr>",!
  D TELB
  D PELE
 W "</tr>",!
 ;
 W "<tr>",!
  D CITY
  D STREET
 W "</tr>",!
 ;
 W "</tr>"
  D HOME
  D FLAT
 W "</tr>",!
 D PCLINE
 W "</table>",!
 W "</div>",!
 ;
 W "<br>",!
 W "<div align=""center"">",!
 ;
 I '$$DLV^W4DLVCSR D
 .W "<table dir="""_$$^%W1DIR_"""><tr><td>",!
 . D ^W4BUTTON("rbtfind",$$^%W1DICT("FINDCUST"),"FindCust()","color:green")
 .W "</td><td>",!
 . D ^W4BUTTON("rbtback",$$^%W1DICT("BACK"),"Back()","color:red")
 .W "</td></tr></table>",!
 ;
 I $$DLV^W4DLVCSR D
 .W "<table dir="""_$$^%W1DIR_""" align=""center"" border=""0"" width=""20%"" cellpadding=""10"">",!
 .W " <tr style=""height:70px;cursor:pointer"" >",!
 .W "<td>" 
 . D ^W4BUTTON("rbtfind","FINDCUST","FindCust()","background-color:green;color:white;font-size:"_$$^W4KF(24))
 .W "</td>"
 .W "<td>"
 . D ^W4BUTTON("rbtback","BACK","Back()","background-color:red;color:white;font-size:"_$$^W4KF(24))
 .W "</td>"
 .W " </tr>",!
 .W "</table>",!
 ;
 W "</div>",!
 ;
 I $$KBVRT^W4PRM D ^W4KBABC
 Q
 ;
TELB D TD W "&nbsp;"_$$^%W1DICT("TEL")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("TELB",100,12,"LTR")
 Q
 ;
PELE D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"</td>"
 W "<td>&nbsp;" D INP("PELE",100,12,"LTR")
 Q
 ;
NAME D TD W "&nbsp;"_$$^%W1DICT("NAME")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("NAME",160,30,$$^%W1DIR)
 Q
 ;
COMP D TD W "&nbsp;"_$$^%W1DICT("COMPANYNAME")_"</td>"
 W "<td>&nbsp;" D INP("COMP",160,30,$$^%W1DIR)
 Q
 ;
STREET D TD W "&nbsp;"_$$^%W1DICT("STREET")_"</td>"
 W "<td>&nbsp;" D INP("STREET","95%",30,$$^%W1DIR)
 Q
 ;
HOME D TD W "&nbsp;"_$$^%W1DICT("HOME")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("HOME",30,3,"LTR")
 Q
 ;
FLAT D TD W "&nbsp;"_$$^%W1DICT("FLAT")_"</td>"
 W "<td>&nbsp;" D INP("FLAT",30,5,"LTR")
 Q
 ;
CITY D TD W "&nbsp;"_$$^%W1DICT("CITY")_"</td><td>&nbsp;&nbsp;"
 I $D(@$$^W4GL("P1IR"))>9 D  Q
 .N NOTAKEAWAY S NOTAKEAWAY=""
 .N PRM S PRM="IN"
 .N W3FNDLK S W3FNDLK=""
 .D INPCT^W3ORDDET("CITY",120,20,$$^%W1DIR,"")
 ;
 D INP("CITY",120,20,$$^%W1DIR)
 Q
 ;
TD ;
 W "<td "_$S($D(TDWIDTH):" width="""_TDWIDTH_"""",1:"")
 I $D(TDDIR) W " dir="""_TDDIR_""""
 I $D(TDSPAN) W " colspan="""_TDSPAN_""""
 I $D(TDALIGN) W " align="""_TDALIGN_""""
 I '$D(TDALIGN) W " align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""""
 W " >",!
 K TDSPAN,TDWIDTH,TDALIGN,TDDIR
 Q
 ;
INP(RKV,WD,SIZE,DIR) ;
 D
 .W "<input type=""text"" maxlength="""_SIZE_""""
 .W " style=""width:"_$$^W4KF(WD)
 .I $$^%W1DIR="RTL" W ";text-align:right"
 .W """"
 .W " dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""""
 .
 .I RKV="STREET" D
 ..W " onFocus=""noIfrHide=1"""
 ..I $D(^[$$^W3MAIN]P1STREET($$COUNTRY^W3PRM))>9 D
 ...W " onKeyUp=""FindStreet(this)"""
 .
 .W $$INPBGCOLOR^W3ORDDET
 .
 .W " tabindex="""_$$TABIND^W3ORDDET(RKV)_""" "
 .W " />"
 W "</td>",!
 Q
 ;
PCLINE ;
 W "<tr><td colspan=""4"">&nbsp;</td></tr>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
