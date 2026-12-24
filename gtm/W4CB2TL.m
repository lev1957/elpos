W4CB2TL ; [ 21.01.16 14:42 ] [ 19.01.16 09:19 ] [
 N (JB,%ARG)
 S TLMN=$$^W4GL("W4TLMTN")
 S IND=$O(@TLMN@(999999),-1)
 ;
 S N="" F  S N=$O(@$$^W4GL("KLIN")@("CB",N)) Q:N=""  D
 .S LK=$G(^(N)) Q:LK=""
 .N CDHD S CBHD=$G(@$$^W4GL("KLF")@(LK,"CB",N)) Q:CBHD=""
 .S DTMH=$$^%L1DC($P(CBHD,"\",4),4)
 .S FOR=$G(^(N,"FOR")) Q:FOR=""
 .S PAID=$G(^("PAID"))
 .S PAYERNAME=$G(^("LKHNAME"))
 .S PAYERTEL=$G(^("LKH"))
 .S RCP=$G(^("FOR"))
 .S SCB=+CBHD
 .I PAID,PAID'<SCB!'$D(^("TLMN")) Q
 .I '$D(^("TLMN")) S SUM=SCB D SET(SUM,N) Q
 .I $D(^("TLMN")) D
 ..S N1=$O(@$$^W4GL("KLF")@(LK,"CB",N,"TLMN",9999),-1) Q:N1=""
 ..S A=$G(^(N1)) Q:N1=""  Q:$P(A,"\",4)
 ..D SET(+A,N_"-"_N1)
 Q
 ;
SET(SUM,CB) ;
 S IND=IND+1
 S @TLMN@(IND)=SUM_"\\"_DTMH_"\"_PAYERNAME_"\"_PAYERTEL_"\"_RCP_"\"
 S $P(^(IND),"\",12)=CB
 S @$$^W4GL("W4TLMTNI")@(CB)=IND
 Q
 .
 
 
 
 
 
 
 
 
 
