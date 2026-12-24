W4YESNO ; [ 22.08.23 08:12 ] [ 09.10.22 14:55 ] [ 02.10.22 17:11 ] 
 N (JB,%ARG)
 W "<div align=""center"" dir="""_$$^%W1DIR_""" "
  I $L($G(%ARG("STYLE"))) D
  .W " style="""_$G(%ARG("STYLE"))_""" "
 W ">",!
  W "<br>",!  
  S ASKSTYLE="font-size:"_$$^W3FSZ(18)_";color:red"
  I $L($G(%ARG("ASKSTYLE"))) D
  .S ASKSTYLE=%ARG("ASKSTYLE")
  W "<p style="""_ASKSTYLE_""" >",!
  S ASK=$G(%ARG("ASK"))
  I ASK="" S ASK="SUBMIT?"
  W $$^%W1DICT(ASK),!
  W "</p>"
  ;
  S BTNWD=120
  I $G(%ARG("BTNWD"))>90 S BTNWD=%ARG("BTNWD")
  D
  .I $G(%ARG("HRZ")) D HRZ Q 
  .D VERT
 W "</div>",!
 Q
 ;
 ;
HRZ ;
 W "<table>",!
 W "<tr>"
  W "<td>"
   D BUTTONYES
  W "</td>",! 
  ;
  W "<td>&nbsp;</td>"
  ;
  W "<td>"
   D BUTTONNO
  W "</td>",! 
  W "</tr>"
  W "</table>",!
 Q
 ;
 ;
VERT ;
 W "<table>",!
 W "<tr>"
  W "<td>"
   D BUTTONYES
  W "</td>",! 
  W "</tr>",! 
  ;
  W "<tr><td>&nbsp;</td></tr>" 
  W "<tr>"
  W "<td>"
   D BUTTONNO
  W "</td>",! 
  W "</tr>"
  W "</table>",!
 Q
 ;
BUTTONYES ;
 S PROCSBM=$G(%ARG("YES"))
 I PROCSBM="" Q
 N SBM S SBM=$G(%ARG("TXTYES"))
 I SBM="" S SBM="YES"
 S EV=""
 D ^W4BTN(SBM,PROCSBM,"green",EV,18,7,$$^W4KF(BTNWD))
 Q
 ;
BUTTONNO ;
 S PROCCNC=$G(%ARG("NO"))
 I PROCCNC="" Q
 N CNC S CNC=$G(%ARG("TXTNO"))
 I CNC="" S CNC="NO"
 S EV=""
 D ^W4BTN(CNC,PROCCNC,"red",EV,18,7,$$^W4KF(BTNWD))
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
