W4LVL(IND,NM) ; [ 03.09.21 09:31 ] [ 
 N (JB,IND,NM)
 S OK=""
 S N="" F  S N=$O(@$$^W4GL("W4OPT")@(IND,N)) Q:N=""  D
 .S A=$G(^(N))
 .I $TR($P(A,";",2),">","")=NM S OK=$G(^(N,"PSWLVL"))
 Q OK
 ;
PSW(LVL) ;
 I $$PSWDRG^W4PRM Q ""
 Q $G(@$$^W4PRM@("PSW"_LVL))
 ;
US23(STAM) ;
 I '$$PSWDRG^W4PRM,$$PSW(2)=$$PSW(3) Q 1
 Q 0
 ;
BO(STAM) ;
 Q $G(@$$^W4GL("W4OPT")@("BO",0,"PSWLVL"))
 
 
