W4CLRSMB(HZM) ; [ 13.06.21 11:26 ] [ 
 N (JB,%ARG,%REM,HZM)
 F N1=1:1 Q:'$D(@$$^W4ORD@(HZM,N1))  D
 .S A1=$G(@$$^W4ORD@(HZM,N1))
 .N SMB S SMB=$$SMB(A1) I SMB="+" S SMB=""
 .
 .I $$NOMOD(A1)["@@" D
 ..N NOMOD S NOMOD=$$NOMOD(A1)
 ..D SETNOMOD($$^W4ORD_"(HZM,N1)",SMB)
 .
 .N N2 S N2="" F J2=1:1 S N2=$O(@$$^W4ORD@(HZM,N1,N2)) Q:N2=""  D
 ..S A2=$G(^(N2))
 ..S SMB=$$SMB(A2) I SMB="+" S SMB=""
 ..I $$NOMOD(A2)["@@" D
 ...N NOMOD S NOMOD=$$NOMOD(A2)
 ...D SETNOMOD($$^W4ORD_"(HZM,N1,N2)",SMB)
 ..
 ..N N3 S N3="" F  S N3=$O(@$$^W4ORD@(HZM,N1,N2,N3)) Q:N3=""  D
 ...S A3=$G(^(N3))
 ...S SMB=$$SMB(A3) I SMB="+" S SMB=""
 ...I $$NOMOD(A3)["@@" D
 ....N NOMOD S NOMOD=$$NOMOD(A3)
 ....D SETNOMOD($$^W4ORD_"(HZM,N1,N2,N3)",SMB)
 Q
 ;
NOMOD(ST,PR) Q $P(ST,"\",10)
 ;
SETNOMOD(REF,VL,PR) ;
 S $P(@REF,"\",10)=VL
 Q
 ;
SMB(ST) ;
 N NOMOD S NOMOD=$$NOMOD(ST)
 I NOMOD["@@!" Q "!"
 I NOMOD["@@?" Q "?"
 I NOMOD["@@+" Q "+"  ; -- 30/09/09
 Q ""
 
