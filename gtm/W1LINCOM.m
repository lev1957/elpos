W1LINCOM ; [ 25.10.25 13:46 ] [ 
 N (JB,%ARG)
 W "<div align=""center"">",!
  W "<p>&nbsp;</p>",!
  W "<div dir=""LTR"" align=""left"" style=""width:80%;height:80%;background-color:white;border:2px brown solid;padding:10;overflow:auto"" >",!  
   S WEBL=$$WEBL^W3MAIN
   I $E(WEBL,$L(WEBL))="/" S WEBL=WEBL_"/"
   S FL=WEBL_"w1lincom.txt"
   O FL:(REWIND:READONLY)
    F  U FL R A Q:$ZEOF  D
    .U $P W A_"<br>",!
   C FL
  W "</div>",!
 W "</div>",! 
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
