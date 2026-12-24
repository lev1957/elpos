W3ITREP ; [ 05.07.26 11:52 ] [ 29.01.25 06:36 ] [ 04.04.22 17:23 ] 
 S FDB=$G(%ARG("FDB")) Q:FDB=""
 S MSDR=$G(%ARG("MSDR")) Q:MSDR=""
 S DT=$G(%ARG("DT")) Q:DT=""
 S MSD=$G(%ARG("MSD")) Q:MSD=""
 ;
 S FDB=$$CNWEB^%L1FRM(FDB)
 ;
 F I=1:1:$L(FDB,"|")-1 D
 .S ST=$P(FDB,"|",I)
 .S CD=$P(ST,"*") Q:CD=""
 .S QN=$P(ST,"*",2)
 .S SUM=$P(ST,"*",3)
 .S ^|$$^W3MAIN|W4ITREP(MSDR,DT,MSD,CD)=QN_"*"_SUM
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
