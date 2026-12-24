W4SNDSL(JB,D1,D2) ; [ 17.12.26 01:29 ] [ 29.05.25 11:22 ] [ 28.05.25 20:44 ] 
 N (JB,%ARG,%REM,D1,D2)
 I '$G(D2) S D2=D1
 ;
 S TMP=$$^W4MAIN("TMP") K @TMP
 ;
 F DT=D1:1:D2 D
 .S N="" F  S N=$O(@$$^W4REF@(DT,N)) Q:N=""  D
 ..I '$$HZM^W4MSL(N) Q
 ..S PSL=$$PSL^W4HZMST(N) Q:PSL<1
 ..S TS=$$TSHL^W4HZMST(N)
 ..S DMS=$$DMSH^W4HZMST(N)
 ..S TIP=$$TIP^W4HZMST(N)
 ..S PSL1=$G(@$$^W4GL("P1SL")@(PSL))
 ..S PSL1=$$CLWEB^%L1FRM(PSL1) 
 ..S TEL=$P($G(@$$^W4GL("P1SL")@(PSL,1)),"\",2)
 ..S @TMP@(DT,PSL,N)=DT_"*"_PSL_"*"_PSL1_"*"_TEL_"*"_N_"*"_TS_"*"_DMS_"*"_TIP
 ;
 S MSD=$G(@$$^W4PRM@("WEB","MSD"))
 I MSD="" S MSD=$G(@$$^W4PRM@("IT4WEB","MSD"))
 Q:MSD=""
 S MSDR=$G(@$$^W4PRM@("WEB","MSDR"))
 I MSDR="" S MSDR=$G(@$$^W4PRM@("IT4WEB","MSDR"))
 Q:MSDR=""
 ;
 S DT="" F  S DT=$O(@TMP@(DT)) Q:DT=""  D
 .S SL="",FDB="" F  S SL=$O(@TMP@(DT,SL)) Q:SL=""  D
 ..S HZ="",II=0,K=1 F  S HZ=$O(@TMP@(DT,SL,HZ)) Q:HZ=""  D
 ...S II=II+1 I II>50 D
 ....D SND(MSDR,MSD,DT,SL,FDB,K) H .5
 ....S II=0,FDB="",K=K+1
 ...
 ...S FDB=FDB_$G(@TMP@(DT,SL,HZ))_"^"
 .
 .I $L(FDB) D SND(MSDR,MSD,DT,SL,FDB,K) H .5 
 ;
 K @TMP
 Q  ;
 ;
 ;
SND(MSDR,MSD,DT,SL,FDB,K) ;
 N FILEIN S FILEIN="tmpsl"_MSD_"_"_DT_"_"_SL_"_"_K
 N URL S URL=$$OU^W3ASKURL_"w3anssl.jsp?"
 N PRM S PRM="MSDR="_MSDR_"&MSD="_MSD_"&PSW="_$G(@$$^W4PRM@("WEB","PSW"))
 D SEND(FILEIN,URL,PRM,FDB)
 Q
 ;
SEND(FILEIN,URL,PRM,FDB)
 D SEND^W3ASKFD1(FILEIN,URL,PRM,FDB)
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
