W4HZHNHP(HZM) ; [ 29.03.12 14:28 ] [ 29.06.05 12:39 PM ] [
 N I,IND,ST,ST0,STI
 K @$$^W4ORD@(HZM,"HNHP")
 F I=2:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 .S ST=$G(^(I)),ST0=$G(^(I-1))
 .S AH=$$AH^W4AHP(ST),HNP=-$P(ST,"\",7),HRP=$P(ST,"\",8)
 .I AH,ST0'="",HNP D
 ..S STI=(I-1)_"\"_$P(ST0,"\")_"\"_$P(ST0,"\",3)_"\"
 ..S STI=STI_$P(ST0,"\",5)_"\"_$P(ST0,"\",4)_"\"_AH_"\"_HNP_"\"_HRP
 ..S @$$^W4ORD@(HZM,"HNHP",I-1)=STI
 Q
