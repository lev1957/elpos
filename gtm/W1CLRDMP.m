W1CLRDMP ; [ 20.12.26 11:13 ] [ 
 N  S JB=1
 I '$$EMV4^W4SNDEMV Q
 ;
 M ^DUMP10=^DUMP1
 M ^DUMP0=^DUMP
 S DAT0=211126
 S DT0=$$^%L1DC(DAT0,3)+1
 ;
 S IND0=$$^%L1DC(DAT0,3)_"000000"
 S N=IND0 F  S N=$O(^DUMP1(N)) Q:N=""  D
 .S ASM=$G(^(N)) Q:ASM=""
 .K ^DUMP1(N)
 .K ^DUMP(ASM)
 ;
 D
 .N MBC,PRM,ASM,FN
 .S PRM="GetBroadcastsSummaryByDate~"_DT0_"~"_($H-1)
 .D ^W4EMVREP(PRM)
 .;
 .I $D(MBC)>9 D
 ..S ASM="" F  S ASM=$O(MBC(ASM)) Q:ASM=""  D
 ...S FN=$G(MBC(ASM,"FN"))
 ...U 0 W "ASM="_ASM,!
 ...S PRM="GetTransDataByRicuzNo~"_FN_"~"_ASM
 ...D ^W4EMVREP(PRM)
 Q
 
 
 
 
 
 
 
 
 
