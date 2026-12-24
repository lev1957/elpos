WMSTR(STR) ; [ 24.08.15 03:10 ] [ 06.05.08 12:07 ] [ 13.04.08 18:52 ]
 I '$D(TS0) D ^%L1TS
 Q $C(1)_"ENC=0"_$C(2)_$TR(STR,TS0,TS1)_$C(3)_$$^%L1CRC8(STR)_$C(4)
 ;
UNPACK(STR) N A S A=$P($P(STR,$C(2),2,255),$C(3))
 N J F J=$L(A):-1:1 Q:$A(A,J)>31
 Q $E(A,1,J)
