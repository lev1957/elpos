W4TMPWRD(JB) ; [ 22.06.23 14:37 ] [ 13.01.22 17:05 ] [ 10.08.21 12:08 ] 
 N (JB)
 S TMPWRD=$$^W4MAIN("TMPWRD") K @TMPWRD
 S GLP=$$^W4GL("PAR")
 S N="" F  S N=$O(@GLP@(N)) Q:N=""  D
 .S SUG=$$SUG^W4P(N)
 .S A=$P($G(@GLP@(N)),"**")
 .F I=1:1:$L(A," ") S WORD=$P(A," ",I) I WORD'?.P D
 ..S WORD=$TR(WORD,"""","")
 ..S WORDI=$$INVH^%L1FRM(WORD)
 ..S @TMPWRD@(WORDI,N)=""
 Q
 
 
 
 
 
 
 
 
 
 
 
 
