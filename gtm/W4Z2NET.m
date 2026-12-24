W4Z2NET(JB,D1,D2) ; [ 23.12.26 11:58 ] [ 07.07.26 04:52 ] [ 23.06.23 14:46 ] 
 N (JB,%ARG,%REM,D1,D2)
 I '$G(D2) S D2=D1
 S GL=$$^W4GL("Z1")
 S TMP=$$^W4MAIN("TMP") K @TMP
 ;
 F DT=D1:1:D2 D
 .K ZZ
 .S DAT=$ZD(DT,"YYMMDD")
 .S NZZ=""
 .S NZ="" F  S NZ=$O(@GL@(DAT,NZ)) Q:NZ=""  D
 ..F IND="F","G","V1","V2","V3","V4","V5","V6" D
 ...S ZZ(IND)=$G(ZZ(IND))+$$ZRKV(IND)
 ...S ZZ(IND_"D")=$G(ZZ(IND_"D"))+$$ZRKV(IND_"D")
 ..S ZZ("H")=$G(ZZ("H"))+$$ZRKV("H")
 ..S NZZ=NZZ_NZ_","
 .
 .S ST=DT_"~"
 .F IND="F","G","V1","V2","V3","V4","V5","V6" D
 ..S ST=$G(ST)_$G(ZZ(IND))_"~"
 ..S ST=$G(ST)_$G(ZZ(IND_"D"))_"~"
 .S ST=$G(ST)_$G(ZZ("H"))
 .
 .S @TMP@(DT)=ST_"~"_$E(NZZ,1,$L(NZZ)-1)
 ;
 S MSD=$G(@$$^W4PRM@("WEB","MSD"))
 I MSD="" S MSD=$G(@$$^W4PRM@("IT4WEB","MSD"))
 Q:MSD=""
 S DT="" F  S DT=$O(@TMP@(DT)) Q:DT=""  D
 .S FDB=$G(^(DT))
 .D SND(MSD,DT,FDB) H 1 
 ;
 K @TMP
 Q  ;
 ;
 ;
ZRKV(IND) ;
 Q $G(@GL@(DAT,NZ,IND,1))
 ;
SND(MSD,DT,FDB) ;
 N FILEIN S FILEIN="tmpz"_MSD_"_"_DT
 N URL S URL=$$OU^W3ASKURL_"w3ansz.jsp?"
 S MSDR=$G(@$$^W4PRM@("WEB","MSDR"))
 I 'MSDR S MSDR=$G(@$$^W4PRM@("IT4WEB","MSDR"))
 N PRM S PRM="MSDR="_MSDR_"&MSD="_MSD_"&PSW="_$G(@$$^W4PRM@("WEB","PSW"))
 S FDB=$$CLWEB^%L1FRM(FDB)
 D SEND(FILEIN,URL,PRM,FDB)
 Q
 ;
SEND(FILEIN,URL,PRM,FDB)
 D SEND^W3ASKFD1(FILEIN,URL,PRM,FDB)
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
