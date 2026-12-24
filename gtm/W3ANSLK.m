W3ANSLK ; [ 05.07.26 11:53 ] [ 24.11.25 09:46 ] [ 11.08.24 12:36 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 M ^AA("W3ANSLK","ARG")=%ARG
 ;
 S FDB=$G(%ARG("FDB"))
 S MSDR=$G(%ARG("MSDR")) Q:'MSDR
 S MSD=$P($G(%ARG("MSD")),",") Q:MSD=""
 ;
 I '$L(FDB) Q
 S FDB=$$CNWEB^%L1FRM(FDB)
 S DZ=$P(FDB,"^") Q:'DZ
 ;
 F I=2:1:$L(FDB,"^") D
 .S A=$P(FDB,"^",I)
 .S LKR=$P(A,"~") Q:LKR=""
 .S LKR1=$P(A,"~",2)
 .S LK=$P(A,"~",3) Q:LK=""
 .S LK1=$P(A,"~",4)
 .S HZ=$P(A,"~",5)
 .S HV=$P(A,"~",6)
 .S MAZM=$P(A,"~",7)
 .S TEL=$P(A,"~",8)
 .S SUGL=$P(A,"~",9)
 .S SUGL1=$P(A,"~",10)
 .
 .I MSDR=""!(DZ="")!(MSD="")!(LKR="")!(LK="")!(HZ="") Q
 .S DTTO=DZ
 .I HV["\" D
 ..S DTTO=$P(HV,"\",2),HV=+HV
 .S ^[$$^W3MAIN]W4LKTN(MSDR,DZ,MSD,LKR,LK,HZ)=HV_"*"_MAZM_"*"_TEL_"*"_SUGL_"*"_SUGL1_"*"_DTTO
 .I $G(LK1)'="" S ^[$$^W3MAIN]W4LK(LK,MSD)=LK1
 .I $G(LKR1)'="" S ^[$$^W3MAIN]W4LK(LKR,MSD)=LKR1
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
