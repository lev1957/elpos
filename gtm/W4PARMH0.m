W4PARMH ; [ 10.06.25 12:50 ] [ 09.06.25 14:06 ] [ 
 N (JB,%ARG,%REM)
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$G(%ARG("ADDAT"))
 I 'MEDAT!'ADDAT Q
 S DT1=$$^%L1DC(MEDAT,3)
 S DT2=$$^%L1DC(ADDAT,3)
 S GLPARMH=$$^W4GL("PARMH")
 ;
 W "<div align=""center"">",!
  W "<p></p>",!
  W "<span style=""font-size:"_$$^W3FSZ(14)_""">",!
   W $$^%W1DICT("ITPRICEPROTOCOL",MEDAT_"<>"_ADDAT)
  W "</span>"
  W "<p></p>",!
  W "<table width=""80%"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" "
  W ">"
   W "<tr>"
    W "<th>"_$$^%W1DICT("DATE")_"</th>"
    W "<th>"_$$^%W1DICT("CODE")_"</th>"
    W "<th>"_$$^%W1DICT("NAME")_"</th>"
    W "<th>"_$$^%W1DICT("OLDPRICE")_"</th>"
    W "<th>"_$$^%W1DICT("NEWPRICE")_"</th>"
   W "</tr>",!
   F DT=DT1:1:DT2 D
   .S N="" F  S N=$O(@GLPARMH@(DT,N)) Q:N=""  D
   ..N A S A=$G(^(N))
   ..S MHNEW=$P(A,"\")
   ..S MHOLD=$P(A,"\",2)
   ..W "<tr>"
   .. W "<td>"_$ZD(DT,"DD.MM.YY")_"</td>"
   .. W "<td>"_N_"</td>"
   .. W "<td>"_$$H2U^%L1FRM($$SHEM^W4P(N))_"</td>"
   .. W "<td>"_$J(MHOLD,2,2)_"</td>"
   .. W "<td>"_$J(MHNEW,2,2)_"</td>"
   ..W "</tr>",!
   W "</table>",!
   W "</div>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
