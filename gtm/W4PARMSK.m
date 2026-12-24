W4PARMSK ; [ 05.12.25 06:28 ] [ 04.12.25 13:50 ] [ 
 N (JB,%ARG)
 D ^W4BZBRA(1)
 Q
 ;
 D ^%L1TS
 S GL=$$^W4GL("PAR")
 S FILE=$G(@$$^W4PRM@("PARMSK")) Q:FILE=""
 C FILE:(DELETE)
 O FILE:(REWIND:NEWVERSION)
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D
 .S A=$G(^(NM))
 .S KV=$$SUG^W4P(N)
 .S KV=$$RKV(KV,4)
 .S CD=$$RKV(N,14)
 .S CD=$TR(CD," ",0)
 .S NM=$$RKV($$HB($P(A,"**")),21)
 .S MSK=$P(A,"**",3)
 .I MSK=1!(MSK="Y")!(MSK="k") S MSK=1
 .E  S MSK=0
 .S MSK=$$RKV(MSK,2)
 .S MH=$$MH^W4P(N)
 .S MH=$$NUM(MH,7)
 .S ST=CD_NM_MSK_MH_MH_KV
 .U FILE W ST,!
 C FILE
 Q
 ;
RKV(VL,LN) ;
 I $L(VL)>LN S VL=$E(VL,$L(VL)-LN+1,$L(VL))
 S VL=$J(VL,LN)
 Q VL
 ;
HB(TX) ;
 Q $TR(TX,TS0,TSS)
 ;
NUM(RKV,LN)
 S RKV=$J(RKV,LN,2)
 S RKV=$TR(RKV,".","")
 Q $TR($J(RKV,LN)," ",0)
 
 
