W4TIPPD(DAT) ; [ 02.12.24 11:27 ] [ 28.11.24 17:59 ] [ 30.06.22 16:37 ] 
 ;;I $$NOTIPALL^W4PRM Q 0
 I '$G(DAT) S DAT=$$^W4DZ
 I $$^W4TIPCBU($G(DAT)) Q 1
 ;
 I '$$NOTIP($G(DAT)) Q 1
 Q 0
 ;
TIPNO(DT) ;
 I '$G(DT) S DT=$$^W4DZ
 I $$^W4TIPCBU($G(DT)) Q 0
 I $$NOTIP($G(DT))=2 Q 1
 Q 0
 ;
TIPNT(DT) ;
 I $$NOTIP($G(DT))=1 Q 0
 Q 1
 ;
TIPMIN(DT)
 I '$G(DT) S DT=$$^W4DZ
 S DT=$$^%L1DC(DT,3)
 I $$^W4TIPCBU(DT) Q 0
 I '$$TIPNO($G(DT)),'$$TIPNT($G(DT)) Q 1
 Q 0
 ;
 ;
NOTIP0(STAM)
 Q $S($G(@$$^W4PRM@("TIPNO")):2,$G(@$$^W4PRM@("TIPNT")):1,1:0)
 ;
NOTIP(DT)
 I '$G(DT) S DT=$$^W4DZ
 I $$^W4TIPCBU(DT) Q 0
 N OU,OU0
 S OU0=$$NOTIP0
 S DT=$$^%L1DC(DT,3)
 I DT'<$$^W4DZ Q OU0
 ;
 S OU=0
 I DT'?5N S DT=$$^%L1DC(DT,3)
 ;
 I $D(@$$^W4PRM@("NOTIP"))>9 Q $$NOTIP1(DT)
 Q OU0
 ;
 ;
NOTIP1(DT) ;
 I '$G(DT) S DT=$$^W4DZ
 I $G(DT)'<$$^W4DZ Q $$NOTIP0
 I $$^W4TIPCBU($G(DT)) Q 0
 ;
 D TIKTIPPRM
 ;
 N NOTIP
 S NOTIP=0
 N N,RNG,DT1,DT2
 S N="" F  S N=$O(@$$^W4PRM@("NOTIP",N)) Q:N=""  D  Q:NOTIP
 .S A=$G(^(N))
 .S RNG=$P(N,";")
 .S DT1=$P(RNG,"-") I DT1'?5N S DT1=$$^%L1DC(DT1,3)
 .S DT2=$P(RNG,"-",2) I DT2'?5N S DT2=$$^%L1DC(DT2,3)
 .I RNG["-",DT'<DT1,DT'>DT2 S NOTIP=$S(A["NO":2,1:1)
 ;
 I NOTIP Q NOTIP
 Q 0
 ;
 ;
TIKTIPPRM ;
 N N,N1,IND
 S N="" F  S N=$O(@$$^W4PRM@("NOTIP",N)) Q:N=""  D
 .S N1=$O(@$$^W4PRM@("NOTIP",N),-1) I N1,N,+N'=99999 D
 ..S IND=$P(N1,"-")_"-"_(N-1)
 ..N C S C=$G(@$$^W4PRM@("NOTIP",N1))
 ..K @$$^W4PRM@("NOTIP",N1)
 ..S @$$^W4PRM@("NOTIP",IND)=C
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
