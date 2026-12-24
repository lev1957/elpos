%L3MYDVN(STAM) ; [ 23.02.09 12:52 ] [ 08.02.09 16:01 ] [ 01.04.08 17:47 ]
 N %L3MYDVF S %L3MYDVF=0
 I '$D(%L3GLD) S %L3GLD=$$^%L1GLD()
BG I $L($P)>2,+$G(^[%L3GLD]devi($P)) D  Q %NOM
 .S %NOM=^($P)
 .I $P["/pts/" D
 ..I $D(^zcmd($P)) S %WS=^($P) I $D(^[%L3GLD]devi3(%WS)) S %NOM=^(%WS) Q
 ..N WS S WS=$G(^[$$^%L1GLD]devi1($P)) I WS="" S %NOM=$J Q
 ..N MS S MS=$G(^[$$^%L1GLD]devi3(WS)) I MS="" S %NOM=$J Q
 ..S %NOM=MS
 ;
 I $D(^[%L3GLD]devi($J))#2 Q ^($J)
 ;
 Q $J
