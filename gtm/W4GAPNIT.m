W4GAPNIT ; [ 31.10.21 16:21 ] [ 
PREP(DT) ;
 S MSDR=$G(@$$^W4PRM@("WEB","MSDR"))
 S MSD=$G(@$$^W4PRM@("WEB","MSD"))
 S PLUTOT=$$^W4GL("PLUTOT")
 D
 .N DAT,MRK,N,A,QN,SUM,HNP
 .S DAT=$ZD(DT,"YYMMDD")
 .S MRK="" F  S MRK=$O(@PLUTOT@(DAT,MRK)) Q:MRK=""  D
 ..S N="" F  S N=$O(@PLUTOT@(DAT,MRK,N)) Q:N=""  D
 ...S A=$G(^(N))
 ...S QN=$P(A,"*",1)
 ...S SUM=$P(A,"*",2)
 ...S HNP=$P(A,"*",4)
 ...S @VRM@(N,"QN")=$G(@VRM@(N,"QN"))+QN
 ...S @VRM@(N,"SUM")=$G(@VRM@(N,"SUM"))+SUM-HNP
 ;
 S ST=DT_"~"_MSDR_"~"_MSD_"~"
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 .S ST=ST_N_"*"_$G(@VRM@(N,"QN"))_"*"_$G(@VRM@(N,"SUM"))_"~"
 Q
 
 
 
