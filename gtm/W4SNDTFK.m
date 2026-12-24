W4SNDTFK(JB,DT) ; [ 12.07.26 18:54 ] [ 05.09.24 03:13 ] [ 08.04.24 13:57 ] 
 N (JB,%ARG,%REM,DT)
 S TMP=$$^W4MAIN("TMP") K @TMP
 ;
 S MSD=$G(@$$^W4PRM@("WEB","MSD"))
 I MSD="" S MSD=$G(@$$^W4PRM@("IT4WEB","MSD"))
 Q:MSD=""
 S MSDR=$G(@$$^W4PRM@("WEB","MSDR"))
 I MSDR="" S MSDR=$G(@$$^W4PRM@("IT4WEB","MSDR"))
 Q:MSDR=""
 ;
 D ^W4OVTFKA(DT,DT,1)
 ;
 S FDB=MSDR_"~"_DT_"~"_MSD
 ;
 S N=1 F  S N=$O(@TMP@(N)) Q:N=""  I N D
 .S A=$G(^(N))
 .S FDB=FDB_"^"_$$CLWEB^%L1FRM($TR(A,"\","~"))
 ;
 ;;W "FDBLEN="_$L(FDB),!
 D SND(MSDR,MSD,DT,FDB)
 ;
 K @TMP
 Q  ;
 ;
 ;
SND(MSDR,MSD,DT,FDB) ;
 N FILEIN S FILEIN="tmpclk"_MSD_"_"_DT
 N URL S URL=$$OU^W3ASKURL_"w3anstfk.jsp?"
 N PRM S PRM="MSDR="_MSDR_"&MSD="_MSD_"&PSW="_$G(@$$^W4PRM@("WEB","PSW"))
 D SEND(FILEIN,URL,PRM,FDB)
 Q
 ;
SEND(FILEIN,URL,PRM,FDB)
 D SEND^W3ASKFD1(FILEIN,URL,PRM,FDB)
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
