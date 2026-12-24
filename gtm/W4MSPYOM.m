W4MSPYOM(HZM) ; [ 21.12.20 12:24 ] [ 09.07.18 08:55 ] [ 14.02.17 20:00 ] 
 I $G(HZM)="" Q ""
 N DZ S DZ=$$^W4DZ
 N NOM S NOM=$P($G(@$$^W4REF@(DZ,HZM)),",")
 I 'NOM Q 0
 Q (NOM+$G(@$$^W4PRM@("MSPYOMSM")))
 ;
TX(HZM) ;
 I $$ENG^W4HZTH Q "Daily No : "_$$W4MSPYOM(HZM)
 Q $$W4MSPYOM(HZM)_" : inei 'qn"
 
 
 
 
 
 
 
 
 
 
 
