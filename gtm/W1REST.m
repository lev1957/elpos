W1REST ; [ 16.11.25 12:23 ] [ 
 S SM=21704
 ;
 S LK="" F  S LK=$O(^KLF1(LK)) Q:LK=""  D
 .S DAT="" F  S DAT=$O(^KLF1(LK,"KP",DAT)) Q:DAT=""  D
 ..S HZ="" F  S HZ=$O(^KLF1(LK,"KP",DAT,"HZ",HZ)) Q:HZ=""  D
 ...M ^KLF(LK,"KP",DAT,"HZ",HZ+SM)=^KLF1(LK,"KP",DAT,"HZ",HZ)
 ;
 S N="" F  S N=$O(^P1HZ1(N)) Q:N=""  M ^P1HZ(N+SM)=^P1HZ1(N)
 ;
 S DT="" F  S DT=$O(^P1H1(DT)) Q:DT=""  D
 .S N="" F  S N=$O(^P1H1(DT,N)) Q:N=""  D
 ..M ^P1H(DT,N+SM)=^P1H1(DT,N)
 ;
 S SHL="" F  S SHL=$O(^P1HL01(SHL)) Q:SHL=""  D
 .S N="" F  S N=$O(^P1HL01(SHL,N)) Q:N=""  D
 ..M ^P1HL(SHL,N+SM)=^P1HL01(SHL,N)
 ;
 S SHL="" F  S SHL=$O(^P1HL011(SHL)) Q:SHL=""  D
 .S N="" F  S N=$O(^P1HL011(SHL,N)) Q:N=""  D
 ..M ^P1HL1(SHL,N+SM)=^P1HL011(SHL,N)
 ;
 S SHL="" F  S SHL=$O(^P1HL021(SHL)) Q:SHL=""  D
 .S N="" F  S N=$O(^P1HL021(SHL,N)) Q:N=""  D
 ..M ^P1HL2(SHL,N+SM)=^P1HL021(SHL,N)
 ;
 ;
TV ;
 ;;S SM=21704
 S SM1=14912
 S N="" F  S N=$O(^P1HB1(N)) Q:N=""  D
 .M ^P1HB(N+SM1)=^P1HB1(N)
 ;
 S DT="" F  S DT=$O(^P1HBI1(DT)) Q:DT=""  D
 .S N="" F  S N=$O(^P1HBI1(DT,N)) Q:N=""  D
 ..M ^P1HBI(DT,N+SM1)=^P1HBI1(DT,N)
 ;
 S SM2=6948
 S N="" F  S N=$O(^P1HB21(N)) Q:N=""  D
 .S ST=^P1HB21(N)
 .S $P(ST,"\")=$P(ST,"\")+SM
 .M ^P1HB2(N+SM2)=ST
 ;
 S DT="" F  S DT=$O(^P1HB2I1(DT)) Q:DT=""  D
 .S N="" F  S N=$O(^P1HB2I1(DT,N)) Q:N=""  D
 ..M ^P1HB2I(DT,N+SM2)=^P1HB2I1(DT,N)
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
