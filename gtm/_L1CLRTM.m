%L1CLRTM(TM) ; [ 05.03.08 05:04 ] [
 I TM["PM",TM[":" D  Q TM
 .S TM=$$SPA^%L1FRM(TM)
 .S TM=$P(TM," PM")
 .I TM<12 S TM=$P(TM,":")+12_":"_$P(TM,":",2) Q
 .S TM=$P(TM,":")_":"_+$P(TM,":",2)
 ;
 I TM["AM",TM[":" D  Q $P(TM,":",1,2)
 .S TM=$$SPA^%L1FRM(TM)
 .S TM=$P(TM," AM")
 ;
 Q $P(TM,":",1,2)
