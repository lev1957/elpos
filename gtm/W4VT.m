W4VT(VT) ;  [ 24.11.26 09:33 ] [ 23.11.26 12:45 ] [ 22.11.26 09:52 ] 
 Q $G(@$$^W4GL("W4SLK")@(+VT))
 ;;-- OLD --
 ;;N KK S KK="mewcx`w"
 ;;I $$PAPJ^W4PRM S KK="yieeq cx`whtib"
 ;;Q $S(VT=1:"hxk`xyi",VT=2:"dfie",VT=3:"qxpiic",VT=4:"AM.EXP",VT=5:"JCB ",VT=6:"ine`l ",VT=7:KK,VT=9:"ihipit",1:"")
 ;
U(UVT)
 N NUM
 S NUM=$A(UVT)-72
 Q $$W4VT(NUM)
 ;
ST() ;
 N ST S ST=" "
 N N S N="" F  S N=$O(@$$^W4GL("W4SLK")@(N)) Q:N=""  D
 .Q:N>49
 .I $$USNO^W4Z(N) Q
 .S ST=" : "_$$W4VT(N)_ST
 Q $E(ST,3,$L(ST))
 ;
STGFC() ;
 N ST S ST=" "
 N N S N="" F  S N=$O(@$$^W4GL("W4SLK")@(N)) Q:N=""  D
 .Q:N<51
 .S ST=" : "_$$W4VT(N)_ST
 Q $E(ST,3,$L(ST))
 ;
GETVT(NVT) ;
 N MNVT
 N I
 S I="" F  S I=$O(@$$^W4GL("W4SLK")@(I)) Q:I=""  S MNVT($$W4VT(I))=I
 I $$FUNC^%UCASE(NVT)="ISRACARD" Q 1
 I $$FUNC^%UCASE(NVT)="VISA" Q 2
 I $$FUNC^%UCASE(NVT)="DINERS" Q 3
 I $E($$FUNC^%UCASE(NVT),1,2)="AM" Q 4
 I $$FUNC^%UCASE(NVT)="MAX" Q 6
 I $$FUNC^%UCASE(NVT)="GIFT" Q 7
 Q +$G(MNVT(NVT))
 ;
GFC() ; 
 Q 7 
 ;
VT(A) ; 
 Q $E($P(A,"*"),3,4) 
 ;
GIFT(A) ; 
 I $$VT(A)>50 Q 1 
 Q 0  
 
 
 
 
 
 
 
 
 
 















