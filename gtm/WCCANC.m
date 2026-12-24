WCCANC(OID,UID) ; [ 18.05.23 08:56 ] [ 08.11.11 12:59 ] [ 06.07.11 16:40 ] 
 N (JB,%REM,%ARG,OID,UID)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^WCIN
 D
 .N STR,STROU,RES
 .K WCV I $G(UID)="" S UID=11111
 .S STR=OID_"#"_@$$^WCG@("RID")_"#"_@$$^WCG@("PID")_"#"_UID
 .S STR="CAN"_$L(STR)_"~"_STR
 .S RES=$$^WCCON(STR)
 .I RES'=WCC("OK") Q
 .D ^WCGETANS I RES'=WCC("OK") Q
 .S WCV("RES")=WCM(1)
 ;
 I '$D(WCV) S ER=-9 G END
 I WCV("RES")'=WCC("OK") S ER=-2 G END
 S ER=0
END Q ER_";"_$G(WCV("OID"))
 
