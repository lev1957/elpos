W1CLRTMP ; [ 13.04.23 10:27 ] [ 30.09.18 11:15 ] [ 02.07.18 10:51 ] 
 N (JB,%ARG,%REM)
 I '$G(JB) S JB=$$^%W1SsID("W1CLRTMP")
 D ^W4CLEAR
 D CLEARJSP^W4JOB(JB)
 ;
 s gd=0,cnt=0,out=0
 D VIB("PARCAT")
 D VIB("TMP*")
 D VIB("TEMP*")
 D VIB("VRM*")
 D VIB("THZ*")
 D VIB("S000")
 D VIB("TMPS111")
 D VIB("S222")
 D VIB("S333")
 ;
 K %ZG("^TMPBIS")
 K %ZG("^TMPBISA")
 K %ZG("^TMPORD")
 K %ZG("^TMPORDA")
 K %ZG("^TMPPRM")
 ;
 S N="" F  S N=$O(%ZG(N)) Q:N=""  D
 .S REF="^[$$^W3MAIN]"_$P(N,"^",2)
 .;;W REF,!
 .K @REF
 ;
 S N1=$H-15
 S N="" F  S N=$O(^[$$^W3MAIN]TMPBISA(N)) Q:N=""  Q:N>N1  K ^(N)
 S N="" F  S N=$O(^[$$^W3MAIN]W3MSH(N)) Q:N=""  Q:$$^%L1DC(N,4)>N1  K ^(N)
 S N="" F  S N=$O(^[$$^W3MAIN]W3MSL(N)) Q:N=""  Q:$$^%L1DC(N,4)>N1  K ^(N)
 Q
 ;
VIB(PRM) ;
 S %ZG=PRM
 d setup^%GSEL
 d it^%GSEL
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
