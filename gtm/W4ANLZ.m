W4ANLZ ; [ 05.08.26 15:47 ] [ 03.03.26 02:39 ] [ 08.11.25 09:09 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG
 I $G(MEDAT)="" Q
 I $G(ADDAT)="" Q
 S DT1=$$^%L1DC(MEDAT,3)
 S DT2=$$^%L1DC(ADDAT,3)
 ;
 D SCOMP^W4TOT(DT1,DT2)
 D M(0)
 ; 
 D SCOMP^W4TOT(DT1-7,DT2-7)
 D M(1)
 ;
 D SCOMP^W4TOT(DT1-(4*7),DT2-(4*7))
 D M(4)
 ;
 D SCOMP^W4TOT(DT1-(52*7),DT2-(52*7))
 D M(52)
 ;
 W "<div id=""anlz"" dir="""_$$^%W1DIR_""" align=""center"" "
   W " style=""position:absolute;display:none;top:10%;left:10%;width:80%;height:80%;background-color:white;border:2px solid brown;overflow-y:auto"" "
 W ">"
  W "<p></p>",!
  S W4BCK("PROC")="CloseAnlz()"
  D ^W4BCK 
  W "<p></p>",!
  W "<table cellpadding=""5px"" align=""center"" cellspacing=""3px"" >",! 
   W "<tr>"
    W "<th>"
     W $$^%W1DICT("DATA")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("THISDATE")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("BEFOREWEEK")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("CMPRZPERCENT")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("BEFORE4WEEK")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("CMPRZPERCENT")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("BEFORE52WEEK")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("CMPRZPERCENT")
    W "</th>"
   W "</tr>",!
   ; 
   F J="SALETOT","RESTSALE","DLVSALE","TOTALORDQN","RESTORDERSNUMBER","DLVORDERSNUMBER","SSOAD","TOTAVMSD" D
   .W "<tr>" 
   . W "<td>"
   .  W $$^%W1DICT(J)
   . W "</td>"
   .
   . W "<td>"
   .  S RKV=$G(M(0,J))
   .  I J="SALETOT"!(J="RESTSALE")!(J="DLVSALE")!(J="TOTAVMSD") S RKV=$S(RKV="":"",1:$J(RKV,1,1))
   .  W RKV
   . W "</td>"
   .
   . F I=1,4,52 D 
   .. W "<td>"
   ..  S RKV=$G(M(I,J))
   ..  I J="SALETOT"!(J="RESTSALE")!(J="DLVSALE")!(J="TOTAVMSD") S RKV=$S(RKV="":"",1:$J(RKV,1,1))
   ..  W RKV
   .. W "</td>"
   ..
   .. W "<td>"
   ..  S AH=""
   ..  I $G(M(I,J)),$G(M(0,J)) D
   ...  S AH=$J($G(M(0,J))/M(I,J)*100-100,1,1)_"%" S:AH>0 AH=AH_"+"
   ..  W "<span style=""font-weight:bold;color:"_$S(AH<0:"red",1:"green")_""">"_AH_"</span>"
   .. W "</td>"
   .W "</tr>",!  
  ;
  W "</table>",!
  W "</div>",!
 Q
 ;
 ;
M(IND) 
 S M(IND,"SALETOT")=SREST+SDLV
 S M(IND,"RESTSALE")=SREST
 S M(IND,"DLVSALE")=SDLV
 S M(IND,"TOTALORDQN")=ORDQ
 S M(IND,"DLVORDERSNUMBER")=DLVQ
 S M(IND,"RESTORDERSNUMBER")=RESTQ
 S M(IND,"SSOAD")=SSOAD
 S M(IND,"TOTAVMSD")=$S('SSOAD:"",1:$J(SREST/SSOAD,1,1))
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
