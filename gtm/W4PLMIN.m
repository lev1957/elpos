W4PLMIN(N,PR,PROC1,PROC2) ; [ 05.08.23 20:58 ] [ 03.08.23 04:54 ] [ 
 W "<td align=""center"">",!
  W "<table width=""100%""> "
   W "<tr> ",!
    W "<td style=""text-align:center;font-size:"_$$^W3FSZ_";color:green;cursor:pointer"" "
     D
     .I $G(PROC1)'="" W "onClick="""_PROC1_"('"_N_"')"" " Q
     .W " onClick=""InsertRow('"_N_"')"" "
    W "> +" 
    W "</td>"
   W "</tr>",!
  I $G(PR) W "</table>",! Q
   W "<tr> ",!
    W "<td style=""text-align:center;color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""" "
     D
     .I $G(PROC2)'="" W "onClick="""_PROC2_"('"_N_"')"" " Q
     .W " onClick=""DeleteRow('"_N_"')"" "
    W ">"
      W "-"
    W "</td>"
   W "</tr>"
  W "</table>",! 
 W "</td>",!
 Q
 ;
 ;
ST(N,PR,PROC1,PROC2) ;
 S ST="<td align=""center"">"
  S ST=ST_"<table width=""100%""> "
  S ST=ST_"<tr> "
    S ST=ST_"<td style=""text-align:center;font-size:"_$$^W3FSZ_";color:green;cursor:pointer"" "
     D
     .I $G(PROC1)'="" S ST=ST_"onClick="""_PROC1_"('"_N_"')"" " Q
     .S ST=ST_" onClick=""NewLine('"_N_"')"" "
    S ST=ST_"> +" 
    S ST=ST_"</td>"
   S ST=ST_"</tr>"
  I $G(PR) S ST=ST_"</table>" Q
   S ST=ST_"<tr> "
    S ST=ST_"<td style=""text-align:center;color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""" "
     D
     .I $G(PROC2)'="" S ST=ST_"onClick="""_PROC2_"('"_N_"')"" " Q
     .S ST=ST_" onClick=""DeleteRow('"_N_"')"" "
    S ST=ST_">"
    S ST=ST_"-"
    S ST=ST_"</td>"
   S ST=ST_"</tr>"
  S ST=ST_"</table>"
 S ST=ST_"</td>"
 Q ST
 
 
 
 
 
 
 
 
 
 
