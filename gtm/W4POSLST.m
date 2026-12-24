W4POSLST ; [ 03.08.23 05:33 ] [ 01.01.16 15:03 ] [ 31.12.15 17:46 ] 
 W "<br>",!
 W "<table dir="""_$$^%W1DIR_""" width=""90%"" align=""center"">",!
 ;
 N MAX S MAX=130
 I '$$SUGS^W4GRPOS D
 .N A,N S N="" F  S N=$O(@$$^W4PLUK@(N)) Q:N=""  I N<MAX D
 ..W "<tr>"
 ..W "<td style=""color:brown;font-weight:bold"">"_N_"</td> "
 ..S A=$G(@$$^W4DEV@(N,"H")),A=$P(A,"\")
 ..W "<td>"_$$H2U^%L1FRM(A)_"</td>"
 ..W "</tr>",!
 ;
 I $$SUGS^W4GRPOS D
 .N A,N S N="" F  S N=$O(@$$^W4GL("SUGS")@(N)) Q:N=""  I N<MAX D
 ..S A=$G(^(N)),A=$P(A,"\")
 ..W "<tr>"
 ..W "<td style=""color:brown;font-weight:bold"">"_N_"</td> "
 ..W "<td>"_$$H2U^%L1FRM(A)_"</td>"
 ..W "</tr>",!
 ;
 W "</table>",!
 Q
 ;
 
 
 
 
