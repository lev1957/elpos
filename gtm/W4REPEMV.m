W4REPEMV(MEDAT,ADDAT) ;--> MBC [ 20.12.26 10:00 ] [ 09.12.26 19:08 ] [ 11.05.25 19:12 ] 
 N PRM,ASM,FN
 K MBC
 S PRM="GetBroadcastsSummaryByDate~"_MEDAT_"~"_ADDAT
 D ^W4EMVREP(PRM)
 ;;I $$GETP^%W1PRM("EMVREPER") G END ; ***
 ;
 I $D(MBC)>9 D
 .S ASM="" F  S ASM=$O(MBC(ASM)) Q:ASM=""  D
 ..S FN=$G(MBC(ASM,"FN")) Q:'FN
 ..S PRM="GetTransDataByRicuzNo~"_FN_"~"_ASM
 ..D ^W4EMVREP(PRM)
END Q  ;
 
 
 
 
 
 
 
 
 
 
 
 
