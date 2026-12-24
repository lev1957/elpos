W3GETMZV ; [ 30.11.26 17:21 ] [ 14.01.25 15:46 ] [ 13.01.25 14:01 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S FDB=$G(%ARG("FDB"))
 S REST=$P($G(%ARG("MSD")),",") Q:REST=""
 ;;I '$L(FDB) Q
 S MSDR=$G(%ARG("MSDR")) Q:MSDR=""
 S DT=+FDB I 'DT S DT=+$H
 ;
 K MTM,MQMSL
 S MSD="" F  S MSD=$O(^[$$^W3MAIN]W3MSDR(MSDR,MSD)) Q:MSD=""  D
 .D GET^W4MZVM(MSD,DT)
 .S TM1=$P(TIMEPREP,"^",3)
 .I TM1 S MTM(+TM1,MSD)=""
 .
 .S KF=0 I QNSP S KF=$J(QNSP30/QNSP,3,3)
 .;;I KF S MKMSL(1-KF,MSD)=KF
 .S MKMSL(1-KF,MSD)=KF; -- 30.11.26
 ;
 S II=0,IREST=0,CHAMP="",CHAMP1="",CHAMPTMP=""
 S N="" F  S N=$O(MTM(N)) Q:N=""  D
 .S MSD="" F  S MSD=$O(MTM(N,MSD)) Q:MSD=""  D
 ..S II=II+1
 ..I II=1 S CHAMP=MSD,CHAMP1=$$MSD^W3R(CHAMP),CHAMPTMP=N
 ..I REST=MSD S IREST=II_"~"_N_"~1~"_CHAMP_"~"_CHAMP1_"~"_CHAMPTMP
 ;
 W "<RestStatus>",!
  W "<RestStatusData>"_REST_"~"_IREST_"</RestStatusData>",!
 W "</RestStatus>",!
 ;
 ;
 S II=0,IREST=0,CHAMP="",CHAMP1="",CHAMPKF=""
 S N="" F  S N=$O(MKMSL(N)) Q:N=""  D
 .S MSD="" F  S MSD=$O(MKMSL(N,MSD)) Q:MSD=""  D
 ..S II=II+1
 ..I II=1 S CHAMP=MSD,CHAMP1=$$MSD^W3R(CHAMP),CHAMPKF=$G(MKMSL(N,MSD))
 ..I REST=MSD S IREST=II_"~"_$G(MKMSL(N,MSD))_"~1~"_CHAMP_"~"_CHAMP1_"~"_CHAMPKF
DLV ;
 W "<DlvSends>",!
  W "<DlvSendsData>"_REST_"~"_IREST_"</DlvSendsData>",!
 W "</DlvSends>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 



