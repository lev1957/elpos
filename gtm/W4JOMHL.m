W4JOMHL ;  [ 27.03.10 12:48 ] [ 16.04.09 15:23 ] [
 D
 .N %MDP,JS S JS=36,SM=0 D ^W4MDPPC Q:$G(PRINT)=""  Q:'$D(%MDP)
 .S TXT=$J("zcled mei mdl yiy zegewl zniyx",JS) D S1
 .S TXT=$J("------------------------------",JS) D S1
 .N N,I S N="",I=0 F  S N=$O(@$$^W4GL("LKH")@(N)) Q:N=""  I '$$^W4MSD(N) D
 ..S DTH=$P($$JOMH^W4L(N),".",1,2)_"."_$$GG^%L1DC($H)
 ..S DTH=$$^%L1DC(DTH,3)
 ..I DTH'<$H,DTH-$H<3 D
 ...S TXT=$$HBR^%L1FRM($$LKH^W4L(N),24)_" "_$J(N,11) D S1
 ...S TXT=$J($P($$^%L1DC(DTH,1),".",1,2)_": zcled mei",JS) D S1
 ...S TXT="" D S1
 .I $L($G(PRINT)),$D(%MDP("CUT")) D ^W4CUT(PRINT,%MDP("CUT"))
 Q
S1 ;
 D S1^W4HZTH
 Q
