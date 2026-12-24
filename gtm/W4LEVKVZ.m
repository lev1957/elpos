W4LEVKVZ ;     [ 06.04.22 14:36 ] [ 02.09.15 12:56 ] [ 20.08.14 14:51 ] 
 Q
GET1(SUG,NAME) ;
 N PRM
 Q:SUG="" " "
 N FND
 D PRM
 S FND=$$^%L1FP(PRM,"\",NAME,0)
 ;
 I 'FND Q "?"
 Q $P($P($G(@$$^W4GL("LEVKVZ")@(SUG,1)),"\",FND),":",1,2)
 ;
GET2(OVED,NAME) ;
 S OVED=$TR($J(OVED,5)," ","0")
 I '$D(@$$^W4GNAME@(OVED)) Q "?"
 S KVZ=$$KVZ(OVED)
 Q $$GET1(KVZ,NAME)
 ;
KVZ(OVED) ;
 N KVZ S KVZ=$P($G(@$$^W4GNAME@(OVED)),"\")
 Q KVZ
 ;            1       2       3       4       5       6     7    8    9     10    11   12    13   14    15    16    17    18      19    20  21
PRM S PRM="SHAAME1\SHAAME2\SHAAME3\SHAAMV1\SHAAMV2\SHAAMV3\SHB1\SHB2\SHAA0\SHAA1\TSF1\SHAA2\TSF2\JAMIM\SHAOT\SHB3\SHAAV0\SHAAV1\SHAAV2\TVAV\TIP"
 Q
SHB2 ;
 Q
SHB3 ;
 I (SHB2!$P(SHB2,":",2))&(SHB3!$P(SHB3,":",2)) S %SC("ER")=1 Q
 Q
 
 
