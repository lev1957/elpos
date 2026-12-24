W4TIPCBZ ; [ 05.12.24 04:42 ] [ 04.12.24 12:35 ] [ 27.11.24 15:07 ] 
 N (JB,%ARG)
 S DZ=$$^W4DZ
 S STIP=0
 S N="" F  S N=$O(@$$^W4REF@(DZ,N)) Q:N=""  I N>0 D
 .S TIP=$$TIP^W4HZMST(N) Q:'TIP
 .Q:$G(@$$^W4ORD@(N,"TIPCB"))
 .S N1="" F  S N1=$O(@$$^W4ORD@(N,"CB","V",N1)) Q:N1=""  I N1 D
 ..S A=$G(^(N1))
 ..S TIP=$P(A,"*",27) I 'TIP Q
 ..S RES=$$^W4TIPCB(N,N1,1)
 ..S @$$^W4GL("W4TIPCBZ")@(DZ,N)=RES
 Q
 
 
