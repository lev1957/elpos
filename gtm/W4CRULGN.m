W4CRULGN ; [ 16.05.13 18:22 ] [ 15.05.13 17:49 ] [ 19.02.13 09:55 ]
 N (JB,%ARG,%REM,CRD)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>"
 W "<span style=""font-weight:bold"">"_$$^%W1DICT("ULAM")_" "_$$ULAM_"</span>"
 W "</br>"
 W "<table border=""1"" "
  W "cellspacing=""0"" cellpadding=""3"" >"
  ;
  W "<tr>"
   W "<td>"_$$^%W1DICT("ULAMNAME")_"</td>"
   W "<td>"
   W "<input type=""text"" id=""ulamnm"" size=""20"" maxlength=""20"" "
    W "value="""_$$H2U^%L1FRM($$ULAMNAME)_""" "
    W " >"
   W "</td>",!
  W "</tr>",!
  ;
  W "<tr>"
  W " <td>"
   W $$^%W1DICT("CELLWIDTHPIX")
  W " </td>"
  W " <td>"
   W " <input type=""text"" id=""cellwidth"" size=""2"" maxlength=""2"" "
     W " value="""_$$CELLWIDTH_""" "
     W " onClick=""this.select()"" "
     W "/>"
  W " </td>"
  W "</tr>",!
  ;
  W "<tr>"
  W " <td>"
   W $$^%W1DICT("CELLHEIGHTPIX")
  W " </td>"
  W " <td>"
   W " <input type=""text"" id=""cellheight"" size=""2"" maxlength=""2"" "
     W " value="""_$$CELLHEIGHT_""" "
     W " onClick=""this.select()"" "
     W "/>"
  W " </td>"
  W "</tr>",!
  ;
  W "<tr>"
  W " <td>"
   W $$^%W1DICT("COLUMNS")
  W " </td>"
  W " <td>"
   W " <input type=""text"" id=""cols"" size=""2"" maxlength=""2"" "
     W " value="""_$$COLS_""" "
     W " onClick=""this.select()"" "
     W "/>"
  W " </td>"
  W "</tr>",!
  ;
  W "<tr>"
  W " <td>"
   W $$^%W1DICT("LINES")
  W " </td>"
  W " <td>"
   W " <input type=""text"" id=""lines"" size=""2"" maxlength=""2"" "
    W " onClick=""this.select()"" "
    W " value="""_$$LINES_""" "
   W "/>"
  W " </td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("COLOR")
   W "</td>"
   W "<td>"
    W "<input type=""text"" id=""tablebgcolor"" readonly=""readonly"" "
    I $L($$BGCOLOR) W " style=""background-color:"_$$BGCOLOR_""" "
    W " onClick=""ClickColor()"" />"
    W "<input type=""button"" value="""_$$^%W1DICT("DELETE")_""" "
    W " onClick=""DelColor()"" "
    W " />"
   W "</td>"
  W "</tr>",!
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
 N (JB,%ARG,%REM,PRM) D TMPBC
 D ^%W3DEB("W4CRULGN-SUBMIT","PRM=PRM")
 S LINEMAX=$P(PRM,";",1)
 I LINEMAX<$$MAXLINE Q "LINESNUMBERTOOSMALL"
 S COLMAX=$P(PRM,";",2)
 I COLMAX<$$MAXCOL Q "COLSNUMBERTOOSMALL"
 S DOP=$P(PRM,";",3,10)
 I $P(DOP,";")="WHITE" S $P(DOP,";")=""
 N ULNM S ULNM=$P(DOP,";",4)
 S $P(DOP,";",4)=$$INVH^%L1FRM($$CNWEB^%L1FRM(ULNM))
 S @TMPBC=LINEMAX_";"_COLMAX_";"_DOP
 D SET^W4CRULCN
 Q 1
 ;
 ;
LINES(STAM) ;
 N LINES
 D TMPBC
 S LINES=$P($G(@TMPBC),";",1)
 I 'LINES S LINES=$$DFLTLINES^W4CRULAM
 Q LINES
 ;
COLS(STAM) ;
 N COLS
 D TMPBC
 S COLS=$P($G(@TMPBC),";",2)
 I 'COLS S COLS=$$DFLTCOLS^W4CRULAM
 Q COLS
 ;
BGCOLOR(STAM) ;
 D TMPBC
 Q $P($G(@TMPBC),";",3)
 ;
TMPBC D TMPBC^W4CRULAM
 Q
TMPUL D TMPUL^W4CRULPR
 Q
 ;
MAXLINE(STAM) ;
 D TMPUL
 N MAXLINE,CELL,LN S MAXLINE=0
 N N S N="" F  S N=$O(@TMPUL@(N)) Q:N=""  D
 .S CELL=N
 .S LN=$P(CELL,"-",1)
 .I LN>MAXLINE S MAXLINE=LN
 Q MAXLINE
 ;
MAXCOL(STAM) ;
 D TMPUL
 N MAXCOL,CELL,COL S MAXCOL=0
 N N S N="" F  S N=$O(@TMPUL@(N)) Q:N=""  D
 .S CELL=N
 .S COL=$P(CELL,"-",2)
 .I COL>MAXCOL S MAXCOL=COL
 Q MAXCOL
 ;
CELLWIDTH(STAM) ;
 N CELLWIDTH
 D TMPBC
 S CELLWIDTH=$P($G(@TMPBC),";",4)
 I 'CELLWIDTH S CELLWIDTH=$$DFLTCELLWIDTH^W4CRULAM
 D PUT^%W1PRM("WDC",CELLWIDTH)
 Q CELLWIDTH
 ;
CELLHEIGHT(STAM) ;
 N CELLHEIGHT
 D TMPBC
 S CELLHEIGHT=$P($G(@TMPBC),";",5)
 I 'CELLHEIGHT S CELLHEIGHT=$$DFLTCELLHEIGHT^W4CRULAM
 D PUT^%W1PRM("HGC",CELLHEIGHT)
 Q CELLHEIGHT
 ;
ULAM(STAM) ;
 Q $$ULAM^W4CRULAM
 ;
ULAMNAME(STAM) ;
 Q $$ULAMNAME^W4CRULAM
