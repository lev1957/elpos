W4NZ(DT,TIM) ; [ 27.11.22 16:05 ] [ 24.11.22 16:03 ] [ 
 N (JB,%ARG,%REM,DT,TIM) 
 S GLZ=$$^W4GL("Z")
 S TIMZ="",PRZ=0
 S LASTZ=$G(@GLZ)
 S NZ=""
 ;
 I $D(@GLZ@(DT)) S NZ=$$FND(DT,TIM)
 ;
 S DT0=$O(@GLZ@(DT),-1) I 'DT0 Q ""
 ;
 I 'NZ D
 .S NZ=$$FND(DT0,99999)
 ;
 I 'NZ Q ""
 I NZ>LASTZ Q NZ
 ;
 S DTNZ=""
 S N=DT0-1 F  S N=$O(@GLZ@(N)) Q:N=""  I $D(@GLZ@(N,NZ)) S DTNZ=NZ_"\"_N Q
 Q DTNZ
 ;
 ;
FND(DT,TIM)
 N N,N1,A,TIMZ,M,IND
 S N="" F  S N=$O(@GLZ@(DT,N)) Q:N=""  D
 .S N1="" F  S N1=$O(@GLZ@(DT,N,N1)) Q:N1=""  D
 ..S A=$$SPA^%L1FRM($G(^(N1)))
 ..I A["- Z -" S PRZ=1 Q
 ..I A["xewn zwtd",PRZ D
 ...S TIMZ=$P(A," ") 
 ...S TIMZ=TIMZ*3600+($P(TIMZ,":",2)*60)
 ...S M(TIMZ)=N,PRZ=0
 ;
 S IND=$O(M(TIM),-1)
 I IND Q (M(IND)+1)
 Q ""
 
 
 
 
 
 
 
 
 
 
 
 
 
