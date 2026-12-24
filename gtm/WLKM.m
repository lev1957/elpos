WLKM ; [ 21.08.25 10:18 ] [ 
GL(STAM) ;
 Q $$^W4GL("WLKM")
 ;
TMP(STAM) ;
 Q $$^W4MAIN("TMPWLM")
 ;
VLTMP(RKV)
 N TMP S TMP=$$TMP
 N VL,OK S VL="",OK=0
 N A,N S N="" F  S N=$O(@TMP@(N)) Q:N=""  D  Q:OK
 .S A=$G(^(N))
 .I $P(A,":",3)=RKV S VL=$P(A,":"),OK=1
 Q VL
 
 
