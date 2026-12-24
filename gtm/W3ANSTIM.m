W3ANSTIM ; [ 05.07.26 11:57 ] [ 09.02.22 09:33 ] [ 03.02.22 11:57 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 M ^AA("W3ANSTIM","ARG")=%ARG
 ;
 S FDB=$G(%ARG("FDB"))
 S MSDR=$G(%ARG("MSDR")) Q:'MSDR
 S MSD=$P($G(%ARG("MSD")),",") Q:MSD=""
 ;
 I '$L(FDB) Q
 S FDB=$$CNWEB^%L1FRM(FDB)
 S DZ=$P(FDB,";") Q:'DZ
 ;
 F I=2:1:$L(FDB,";") D
 .S A=$P(FDB,";",I)
 .S IR=$P(A,"~") Q:IR=""
 .S TIM=$P(A,"~",2)
 .S SHZ=$P(A,"~",3)
 .S ^[$$^W3MAIN]W4DLVTIM(MSDR,DZ,MSD,IR)=TIM_"~"_SHZ
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
