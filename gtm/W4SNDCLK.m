W4SNDCLK(JB,D1,D2) ; [ 12.07.26 17:08 ] [ 07.07.26 04:54 ] [ 23.10.23 03:22 ] 
 N (JB,%ARG,%REM,D1,D2)
 I '$G(D2) S D2=D1
 S GL=$$^W4GL("Z1")
 S TMP=$$^W4MAIN("TMP") K @TMP
 ;
 S TEMP=$$^W4MAIN("TEMP") K @TEMP
 D PREP^W4LEVD(D1,D2) ;
 ;
 S DLM="*"
 S SUGOV="" F  S SUGOV=$O(@TEMP@(SUGOV)) Q:SUGOV=""  D
 .S OV="" F  S OV=$O(@TEMP@(SUGOV,OV)) Q:OV=""  D
 ..S I="" F  S I=$O(@TEMP@(SUGOV,OV,I)) Q:I=""  D
 ...S A=$G(^(I))
 ...S DAT=$P(A,"*")
 ...S DT=$$^%L1DC(DAT,3) Q:'DT
 ...S TEL=$$GET1^W4LEVPR(OV,"TEL")
 ...S NM=$$GET1^W4LEVPR(OV,"SHEM")
 ...S NM=$$RPL^%L1FRM(NM," ","%20")
 ...S ST=DT_DLM_OV_DLM_NM_DLM_TEL_DLM_$P(A,"*")_DLM_$P(A,"*",3)_DLM_$P(A,"*",4)_DLM_$P(A,"*",6)_"^"
 ...S STO=$G(@TMP@(DT,1))
 ...I $L(STO)<1000 S @TMP@(DT,1)=$G(@TMP@(DT,1))_ST
 ...E  S @TMP@(DT,2)=$G(@TMP@(DT,2))_ST
 ;
 S MSD=$G(@$$^W4PRM@("WEB","MSD"))
 I MSD="" S MSD=$G(@$$^W4PRM@("IT4WEB","MSD"))
 Q:MSD=""
 S MSDR=$G(@$$^W4PRM@("WEB","MSDR"))
 I MSDR="" S MSDR=$G(@$$^W4PRM@("IT4WEB","MSDR"))
 Q:MSDR=""
 ;
 M ^AA("W4SNDCLK","TMP")=@TMP
 ;
 S DT="" F  S DT=$O(@TMP@(DT)) Q:DT=""  D
 .S IND="" F  S IND=$O(@TMP@(DT,IND)) Q:IND=""  D
 ..S FDB=$G(^(IND))
 ..D SND(MSDR,MSD,DT,FDB) H 1 
 ;
 K @TEMP,@TMP
 Q  ;
 ;
 ;
SND(MSDR,MSD,DT,FDB) ;
 N FILEIN S FILEIN="tmpclk"_MSD_"_"_DT
 N URL S URL=$$OU^W3ASKURL_"w3ansclk.jsp?"
 N PRM S PRM="MSDR="_MSDR_"&MSD="_MSD_"&PSW="_$G(@$$^W4PRM@("WEB","PSW"))
 S FDB=$$CLWEB^%L1FRM(FDB)
 D SEND(FILEIN,URL,PRM,FDB)
 Q
 ;
SEND(FILEIN,URL,PRM,FDB)
 D SEND^W3ASKFD1(FILEIN,URL,PRM,FDB)
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
