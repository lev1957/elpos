W4ZRSTG(JB,D1,D2,UPD) ; [ 07.07.26 04:53 ] [ 13.11.23 10:18 ] [ 27.06.23 11:10 ] 
 N (JB,%ARG,%REM,D1,D2,UPD)
 I '$G(D2) S D2=D1
 S D1=$$^%L1DC(D1,3)
 S D2=$$^%L1DC(D2,3)
 ;
 S MSD=$G(@$$^W4PRM@("WEB","MSD"))
 I MSD="" S MSD=$G(@$$^W4PRM@("IT4WEB","MSD"))
 Q:MSD=""
 ;
 D VRM K @VRM
 ;
 D FRM^W4RSTGPR(D1,D2)
 ;
 S FDB=""
 F DT=D1:1:D2 D
 .S OK=0 F SUG="DEP","ITM","WRK" I $$RES(DT,SUG)'="OK" S OK=1
 .Q:'OK&'$G(UPD)
 .S FDB=FDB_DT
 .F SUG="DEP","ITM","WRK" D
 ..S FDB=FDB_"~"_SUG_":"_$$RES(DT,SUG)
 .S FDB=FDB_"^"
 ;
 S FDB=$E(FDB,1,$L(FDB)-1)
 ;
 I FDB="" G END
 ;
 D SND(MSD,DT,FDB) H 1 
 ;
END K @VRM
 Q  ;
 ;
 ;
VRM S VRM=$$^W4MAIN("VRM")
 Q
 ;
RES(DT,SUG) ;
 Q $$RES^W4RSTGPR(DT,SUG)
 ;
 ;
SND(MSD,DT,FDB) ;
 N FILEIN S FILEIN="tmpz"_MSD_"_"_DT
 N URL S URL=$$OU^W3ASKURL_"w3ansrstg.jsp"
 S MSDR=$G(@$$^W4PRM@("WEB","MSDR"))
 I 'MSDR S MSDR=$G(@$$^W4PRM@("IT4WEB","MSDR"))
 ;
 S FDB=$$CLWEB^%L1FRM(FDB)
 ;
 N PRM S PRM="MSDR="_MSDR_"&MSD="_MSD_"&PSW="_$G(@$$^W4PRM@("WEB","PSW"))
 D SEND(FILEIN,URL,PRM,FDB)
 Q
 ;
 ;
SEND(FILEIN,URL,PRM,FDB)
 D SEND^W3ASKFD1(FILEIN,URL,PRM,FDB)
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
