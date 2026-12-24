W4HZMP(HZM,NP,RKV) ; [ 27.09.15 07:03 ] [
 I $G(NP)="" Q $$^W4ORD_"("_HZM_",""MP"",""PAY"")"
 I $G(RKV)="" Q $$^W4ORD_"("_HZM_",""MP"",""PAY"","_NP_")"
 Q $$^W4ORD_"("_HZM_",""MP"",""PAY"","_NP_","""_RKV_""")"
 ;
NEWNP(HZM) ;
 Q $O(@$$W4HZMP(HZM)@(999),-1)+1
