W4CRMRK ; [ 29.12.21 07:19 ] [ 16.04.09 15:13 ] [ 28.02.06 19:21 ] 
 L @$$^W4GL("MRKZ"):2 E  Q
 K @$$^W4GL("MRKZ")
 I $$MLY^W4PRM D  L  Q
 .N MLY S MLY=$$UCI^W4GLM
 .S N="" F  S N=$O(@$$^W4GLM("YZRN")@(N)) Q:N=""  D
 ..I $D(@$$^W4GLM("MRKZNO")@(N)) Q
 ..I N=$G(@$$^W4GLM("STAT")@("MLY","EM","MRKZ")) Q
 ..S MD=$P($G(@$$^W4GLM("YZRN")@(N,10)),"*",14)
 ..I MD D
 ...S @$$^W4GL("MRKZ")@(N)=$G(@$$^W4GLM("YZRN")@(N))
 ...S @$$^W4GL("MRKZ")@(N,"MD")=MD
 ..S ADDR=$P($G(@$$^W4GLM("YZRN")@(N,4)),"*",10)
 ..I ADDR D
 ...S @$$^W4GL("MRKZ")@(N)=$G(@$$^W4GLM("YZRN")@(N))
 ...S @$$^W4GL("MRKZ")@(N,"ADDR")=ADDR
 ;
 L  Q
 
