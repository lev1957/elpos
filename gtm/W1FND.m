W1FND ; [ 08.03.26 00:23 ] [ 29.10.25 12:31 ] [ 26.10.25 08:43 ] 
 N (JB,%ARG)
 D ^%W1HD("FINDFILES")
 ;
 I $G(%ARG("DOPRM"))'="" G DO
 ;
 W "<div align=""center"">",!
 ;
 W "<p>&nbsp;</p>",!
 ;
 W "<table cellpadding=""10px"">",!
 W "<tr>"
  W "<td>"
    W "DIRECTORY" 
  W "</td>" 
  W "<td>"
    W "<input id=""dir"" type=""text"" size=""30"" >"
  W "</td>" 
 W "</tr>",!
 ;
 W "<tr>"
  W "<td>"
    W "NAME" 
  W "</td>" 
  W "<td>"
    W "<input id=""name"" type=""text"" size=""30"" >"
  W "</td>" 
 W "</tr>",!
 ;
 W "<tr>"
  W "<td>"
    W "SIZE MINIMUM" 
  W "</td>" 
  W "<td>"
    W "<input id=""size"" type=""text"" size=""30"" >"
  W "</td>" 
 W "</tr>",!
 ;
 W "<tr>"
  W "<td>"
    W "HOW OLD" 
  W "</td>" 
  W "<td>"
    W "<input id=""ago"" type=""text"" size=""30"" >"
  W "</td>" 
 W "</tr>",!
 ;
 W "<tr>"
  W "<td>"
    W "EXEC" 
  W "</td>" 
  W "<td>"
    W "<input id=""exec"" type=""text"" value=""ls -lh"" size=""30"" >"
  W "</td>" 
 W "</tr>",!
 ;
 W "</table>",!
 ;
 W "<p>&nbsp;</p>",!
 ;
 D ^W4BCK
 W $$NBSP^%L1FRM(5)
 D ^W4BTN("DO","Do()")
 W "</div>",! 
 Q
 ;
 ;
DO ;
 W "<div align=""center"">",!
 ;
 S DOPRM=$G(%ARG("DOPRM"))
 I DOPRM="" Q
 S FL="/tmp/l1fnd"_$J
 I $$EXIST^%L1ZOS(FL) ZSY "rm "_FL
 ;
 D PRS^%L1FRM(DOPRM,"DIR~NAME~SIZE~AGO~EXEC","~")
 I DIR="J"!(DIR="j") S DIR=$$WEBL^W3MAIN
 I DIR="M"!(DIR="m") S DIR=$ZDIR
 ; 
 S CMD="find "_DIR
 I NAME'="" S CMD=CMD_" -name """_NAME_""" "
 I SIZE'="" S CMD=CMD_" -size +"_SIZE_" "
 I AGO'="" S CMD=CMD_" -mtime "_AGO_" "
 S CMD=CMD_" -maxdepth 1 -type f"
 I EXEC'="" S CMD=CMD_" -exec "_EXEC_" {} \;"
 S CMD=CMD_" 2>/dev/null"
 S CMD1=CMD_" >> "_FL
 ;
 ZSY CMD1
 W "<br>"_CMD
 W "<p></p>",!
 W "<div dir=""LTR"" align=""left"" style=""width:80%;height:80%;background-color:white;border:2px brown solid;padding:10;overflow:auto"" >",!  
 ;
 O FL:(REWIND:READONLY)
 F  U FL R A Q:$ZEOF  D
 .U $P W A_"<br>",!
 C FL
 ;
 ZSY "rm "_FL
 ;
 W "<div style=""position:absolute;top:94%;left:48%"" >",! 
  D ^W4BCK
 W "</div>",!
 ;
 W "</div>",!
 W "</div>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
