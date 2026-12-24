W3ASKFDB ; [ 23.06.23 14:54 ] [ 02.05.13 11:36 ] [ 28.08.09 18:38 ] 
 N (NOMTB)
 S MYDVN=$$^%L3MYDVN
 N FILEIN
 S FILEIN=$$INDB^W3ASKPTH
 ;
 O FILEIN:(NEWVERSION:REWIND)
 S URL=$$^W3ASKURL_"w3ansfdb.jsp?"
 S PRM="MSD="_$G(^P1PRM("WEB","MSD"))_"&PSW="_$G(^P1PRM("WEB","PSW"))
 D GL1^W3ASK
 ;
 S FDB=""
 S HZ="" F  S HZ=$O(@GL1@(HZ)) Q:HZ=""  D
 .N A S A=$G(^(HZ))
 .S FDB=FDB_HZ_":"_A_";"
 S FDB=$E(FDB,1,$L(FDB)-1)
 ;
 U FILEIN W "url="_URL_PRM_"&FDB="_FDB C FILEIN
 ;
 ZSY "curl -s -K "_FILEIN
 ;
 K @GL1
 ;
 Q
 
 
