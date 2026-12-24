W4CRLK(HZW,GL) ; [ 14.08.23 12:29 ] [ 09.08.23 17:05 ] [ 05.04.23 14:02 ] 
 N (JB,%ARG,GL,HZW)
 I $G(GL)["W3ORD",GL'["(" S GL=GL_"("_HZW_")"
 S GL=$G(GL)
 S NMB=$$NMB^W3HZMST(HZW,GL)
 I $G(NMB)="" Q
 I $$DC^W4L(NMB) Q
 F I="NAME\H","CITY","STREET\H","PELE","COMP\H","TELB","COMMENT\H","CMNTIN\H","FAX","EMAIL" D
 .S RKV=I,RG=""
 .I I["\" S RKV=$P(I,"\"),RG=$P(I,"\",2)
 .N CMD S CMD="S "_RKV_"=$$"_RKV_"^W3HZMST(HZW,GL)"
 .X CMD
 .I RG="H" S @RKV=$$INVH^%L1FRM(@RKV)
 ;
 D CRLK^W3SETHD(NMB,HZW,GL)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
