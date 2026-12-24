WLMSRC ; [ 26.08.25 06:58 ] [ 
 ; 
SAVE(PRM) ;
 N (JB,%ARG,PRM)
 S ST=""
 F I=1:1:$L(PRM,";") D
 .S CPL=$P(PRM,";",I)
 .S RKV=$P(CPL,"=")
 .S VL=$P(CPL,"=",2)
 .S VL=$$CNWEB^%L1FRM(VL)
 .S VL=$$INVH^%L1FRM(VL)
 .I RKV?1U.E S ST=ST_RKV_"="_VL_"&"
 ;
 S ST=$E(ST,1,$L(ST)-1)
 D SET^WLMPARAM("SRCH",ST)
 Q 1
 
 
 
