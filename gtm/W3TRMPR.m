W3TRMPR ; [ 11.02.18 17:15 ] [ 
 N (JB,%ARG,%REM)
 S TMP=$$^W4MAIN("TMP") K @TMP
 S GLTRM=$$TRM^W3TRM
 S I=0
 S H1="" F  S H1=$O(@GLTRM@(H1),-1) Q:H1=""  D
 .S H2="" F  S H2=$O(@GLTRM@(H1,H2),-1) Q:H2=""  D
 ..I I>1 S I=I+1,@TMP@(I)="-------------"
 ..S M="" F  S M=$O(@GLTRM@(H1,H2,"RES","MENU",M)) Q:M=""  D
 ...S I=I+1
 ...S @TMP@(I)=$ZD(H1_","_H2,"DD.MM.YY 24:60")_"\"_$$MRK(M)
 ...
 ...S PRFX="" F  S PRFX=$O(@GLTRM@(H1,H2,"RES","MENU",M,PRFX)) Q:PRFX=""  D
 ....S IND=$$IND(PRFX)
 ....S A=$G(^(PRFX))
 ....S $P(@TMP@(I),"\",IND)=$P(A,"\")
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
  D ^W4BUTTON("close","CLOSE","Close()","height:"_$$^W4KF(35)_"px;width:"_$$^W4KF(90)_"px;color:red;font-size:"_$$^W3FSZ(12))
  W "<br><br>"
  W "<span style=""font-size:"_$$^W3FSZ(16)_""">"
    W $$^%W1DICT("SENDINGDATALIST")
  W "</span>",!
  
  W "<table style=""width:70%"" cellpadding=0 cellspacing=0 border=""1"">"
  W " <tr>" 
   W "<th>"_$$^%W1DICT("STARTSENDINGTIME")_"</th>"
   W "<th>"_$$^%W1DICT("SITE")_"</th>"
   W "<th>"_$$^%W1DICT("ITEMSFILESENDINGSTATUS")_"</th>"
   W "<th>"_$$^%W1DICT("CLIENTSFILESENDINGSTATUS")_"</th>"
   W "<th>"_$$^%W1DICT("CITIESFILESENDINGSTATUS")_"</th>"
  W " </tr>",!
  ;
  S TOP=0,DATTOP=""
  F I=1:1 Q:'$D(@TMP@(I))  D
  .S A=$G(^(I))
  .I I=1 S TOP=1,DATTOP=$P(A,"\")
  .I I>1,$P(A,"\")'=DATTOP S TOP=0 
  .W "<tr align=""center"" "
  . I TOP W " style=""background-color:lightyellow"" "
  .W ">"
  . W "<td>"
  .  W $P(A,"\")
  . W "</td>"
  .
  . W "<td>"
  .  W $$H2U^%L1FRM($P(A,"\",2))
  . W "</td>"
  .
  . W "<td>"
  .  W $P(A,"\",3)
  . W "</td>"
  .
  . W "<td>"
  .  W $P(A,"\",4)
  . W "</td>"
  .
  . W "<td>"
  .  W $P(A,"\",5)
  . W "</td>"
  .W "</tr>",!
  W "</table>",!
  W "</div>",!
  Q
  ;
MRK(MRK) ;
 Q $G(@$$^W4GL("W4MRK")@(MRK))
 ;
NM(PRFX) ; 
 I PRFX="IT" Q "mihixt uaew"
 I PRFX="GEO" Q "mixr uaew"
 I PRFX="LKH" Q "zegewl uaew"
 Q ""
 ;
IND(PRFX) ; 
 I PRFX="IT" Q 3
 I PRFX="LKH" Q 4 
 I PRFX="GEO" Q 5 
 Q 2
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
