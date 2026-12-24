WVHEAD ; [ 14.08.11 09:33 ] [ 02.06.09 14:24 ] [ 16.12.08 01:48 ]
 N MAS,POP,SPK
 S MAS(10)=$ZD($H,"24:60  DD/MM/YY")
 I $D(KOT) D
 .S MAS(7)=$P(KOT,";"),MAS(6)=$P(KOT,";",2)
 .S MAS(7)=MAS(7)_$J("",18-$L(MAS(7))\2)
 .S MAS(5)=$P(KOT,";",3)
 .S MAS(30)=$P(KOT,";",4)
 .S MAS(32)=$P(KOT,";",6)
 .S MAS(34)=$P(KOT,";",8)
 .S MAS(36)=$P(KOT,";",7)
 .S MAS(38)=$P(KOT,";",5)
 ;
 S MAS(15)=$$INVH^%L1FRM(SPK)
 S MAS(20)=$P(POP,M1P("RZV"),2)
 S MAS(25)=$G(^M1G("MASOF"))
 S MAS("EHAD")="NOPROGON"
 S LAB="V1PCHD" D ^W4CB
 Q
