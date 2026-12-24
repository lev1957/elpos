W4MSHBSY(LKH) ; [ 06.06.22 14:02 ] [ 03.04.22 19:04 ] [ 24.10.21 16:39 ] 
 I '$G(LKH) Q 0
 N POS S POS=$$BUSY^W4KLFL(LKH)
 I POS Q POS
 D SET(LKH)
 Q 0
 ;
SET(LKH) ; 
 I '$G(LKH) Q
 N DVN S DVN=$$^W4MYDVN
 N N S N="" F  S N=$O(@$$^W4GL("FLAG")@(N)) Q:N=""  D
 .I $G(^(N))=DVN K ^(N)
 S @$$^W4GL("FLAG")@(LKH)=DVN
 Q
 
 
 
 
 
 
 
 
 
