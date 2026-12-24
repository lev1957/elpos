W3ANSMZB ; [ 23.12.26 02:42 ] [ 14.08.24 03:50 ] [ 12.08.24 07:11 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 M ^AA("W3ANSMZB","ARG")=%ARG
 ;
 S FDB=$G(%ARG("FDB"))
 S MSDR=$G(%ARG("MSDR")) Q:'MSDR
 S MSD=$P($G(%ARG("MSD")),",") Q:MSD=""
 ;
 I '$L(FDB) Q
 S DZ=$P(FDB,"^") Q:'DZ
 ;
 F I=2:1:$L(FDB,"^") D
 .S A=$P(FDB,"^",I)
 .S HZ=$P(A,"~") Q:HZ=""
 .S MZB=$P(A,"~",2)
 .S SHAA=$P(A,"~",3)
 .S MAZMIN=$P(A,"~",4)
 .S TEL=$P(A,"~",5)
 .S NZ=$P(A,"~",6)
 .S ^[$$^W3MAIN]W4MZB(MSDR,DZ,MSD,HZ)=MZB_"*"_SHAA_"*"_MAZMIN_"*"_TEL_"*"_NZ
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
