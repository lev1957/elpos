W4NUMKB(ELTO,MAXL) ; [ 10.08.25 10:13 ] [ 27.01.22 16:40 ] [ 28.04.21 15:23 ] 
  N (JB,%ARG,%REM,ELTO,MAXL)
  S ELTO=$G(ELTO)
  I ELTO'="" D PUT^%W1PRM("KBRKVTO",ELTO)
   N PAD S PAD=8
   I $$1024^W4WDSCR S PAD=4
   ;
   S %ARG("ELTO")=ELTO
   W "<table border=""0"" dir=""LTR"" cellpadding="""_PAD_""" >",!
     S K=0
     S HG=50 I $$1024^W4WDSCR S HG=40
     W "<tr height="""_HG_"px"">",!
     F J=1:1:10 D
     .S K=K+1
     .D DIGIT(K#10,MAXL)
     ;
     I '$G(%ARG("NODOT")) D DIGIT(".",MAXL)
     I $G(%ARG("MINUS")) D DIGIT("-",MAXL)
     ;
     D DIGIT("Del",MAXL,"red","DelDigit()")
     D DIGIT("C",MAXL,"red","ClearDisplay()")
     ;
     I $G(%ARG("UPDOWN")) D
     .W "<td style=""background-color:#eaeaea"" >"
     . W "<img src=""w4vniz.png"" onClick=""Vniz()"" />"
     .W "</td>"
     .
     .W "<td style=""background-color:#eaeaea"" >"
     . W "<img src=""w4vverx.png"" onClick=""Vverx()"" />"
     .W "</td>"
     ;
     W "</tr>",!
   W "</table>",!
  Q
  ;
  ;
DIGIT(K,MAXL,COLOR,PROC) ;
 D DIGIT^W4KB(K,$G(MAXL),$G(COLOR),$G(PROC))
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
