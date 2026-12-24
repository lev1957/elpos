W4SNDZIC(JB,D1,D2) ; [ 17.12.26 01:26 ] [ 29.09.26 10:24 ] [ 07.07.26 04:56 ] 
 N (JB,%ARG,%REM,D1,D2)
 I '$G(D2) S D2=D1
 ;
 S GL=$$^W4GL("W4ZICRES")
 S MSD=$G(@$$^W4PRM@("WEB","MSD"))
 I MSD="" S MSD=$G(@$$^W4PRM@("IT4WEB","MSD"))
 Q:MSD=""
 S MSDR=$G(@$$^W4PRM@("WEB","MSDR"))
 I MSDR="" S MSDR=$G(@$$^W4PRM@("IT4WEB","MSDR"))
 Q:MSDR=""
 ;
 S FDB=""
 F DT=D1:1:D2 D
 .S FDB=DT_"~"
 .S HZ="" F  S HZ=$O(@GL@(DT,HZ)) Q:HZ=""  D
 ..S HZMKR="" F  S HZMKR=$O(@GL@(DT,HZ,HZMKR)) Q:HZMKR=""  D
 ...S SUGT="" F  S SUGT=$O(@GL@(DT,HZ,HZMKR,SUGT)) Q:SUGT=""  D
 ....S NOM="" F  S NOM=$O(@GL@(DT,HZ,HZMKR,SUGT,NOM)) Q:NOM=""  D
 .....S A=$G(^(NOM))
 .....S FDB=FDB_HZ_"*"_HZMKR_"*"_SUGT_"*"_NOM_"*"_$TR(A,"\","*")_"^"
 ;
 D SND(MSDR,MSD,DT,FDB) H 1
 ;
 Q  ;
 ;
 ;
SND(MSDR,MSD,DT,FDB) ;
 N FILEIN S FILEIN="tmpsndzic"_MSD_"_"_DT_"_"_$P($H,",",2)
 N URL S URL=$$OU^W3ASKURL_"w3anszic.jsp?"
 N PRM S PRM="MSDR="_MSDR_"&MSD="_MSD_"&PSW="_$G(@$$^W4PRM@("WEB","PSW"))
 S FDB=$$CLWEB^%L1FRM(FDB)
 D SEND(FILEIN,URL,PRM,FDB)
 Q
 ;
SEND(FILEIN,URL,PRM,FDB)
 D SEND^W3ASKFD1(FILEIN,URL,PRM,FDB)
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
