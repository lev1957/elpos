W4BGVW(JB) ; [ 22.02.23 08:36 ] [ 06.06.10 18:30 ] [
 N N,TMP D TMP
 S PREV=+$G(@TMP@("PREV"))
 S LAST=+$O(@TMP@(9999999),-1)
 S @TMP@("PREV")=LAST
 Q PREV_";"_LAST
 ;
TMP ;
 S TMP=$$^W4MAIN("TMP")
 Q
TXT(SH) ;
 N A,TMP D TMP
 S A=$G(@TMP@(SH))
 I A="" S A="&nbsp;"
 Q A
 
