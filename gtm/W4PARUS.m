W4PARUS ;         [ 30.05.23 14:35 ] [ 01.04.21 08:23 ] [ 11.01.21 07:01 ] 
P1AIN(%NXN) ;
      Q $$P1HZTF(%NXN)
P1EZM I '$D(@$$^W4GL("P1EZA")@(%NXN))&'$D(@$$^W4GL("P1EZT")@(%NXN))&'$D(@$$^W4GL("P1EZR")@(%NXN))
P1EZR I '$D(@$$^W4GL("P1EZI")@(%NXN))&'$D(@$$^W4GL("P1EZA")@(%NXN))&'$D(@$$^W4GL("P1EZT")@(%NXN))
P1EZS I '$D(@$$^W4GL("P1EZI")@(%NXN))&'$D(@$$^W4GL("P1EZA")@(%NXN))&'$D(@$$^W4GL("P1EZT")@(%NXN))
P1HZ(%NXN,NMB) Q $$P1HZTF(%NXN)
P1HZMS(%NXN,NMB) Q $$P1HZTF(%NXN,$G(NMB))
P1HZTF(%NXN,NMB) ;
       N MYDVN S MYDVN=$$^W4MYDVN
       ;W "  "_%NXN_" "_1
       I $$NL^W4PRTVW(%NXN) Q 0
       ;W 2
       ;
       I '$D(P1DZ) S P1DZ=$$^W4DZ
       ;W 3
       I $P($G(@$$^W4GL("W3PAR")@(%NXN)),"\")=0 Q 0
       ;W 3.5
       N SUG S SUG=$$SUG^W4P(%NXN)
       I $G(NMB),SUG,$$^W4MSD(NMB),$G(@$$^W4GL("W3SUG")@(SUG))=3 Q 0
       I $G(NMB),SUG,$$^W4MSL(NMB),$G(@$$^W4GL("W3SUG")@(SUG))=2 Q 0
       ;W 4  
       I $$GET^%W1PRM("TFR"),(","_$G(@$$^W4GL("W3PAR")@(%NXN,"TFR"))_",")'[(","_$$GET^%W1PRM("TFR")_",") Q 0
       ;W 5
       I $D(@$$^W4GL("W3PAR")@(%NXN,"SHAA")) Q:$$NOSHAA1^W3HZTFR(^("SHAA")) 0
       ;W 6
       I $G(@$$^W4GL("W3PAR")@(%NXN,"DAYS")),'$E(^("DAYS"),$$^%L1DC(P1DZ,8)) Q 0
       ;W 7 
       ;
       I $$BDKNL^W4BDKPAR(%NXN) Q 0
       ;W 8
       Q:'$G(NMB) 1
       ;W 9 
       I '$G(@$$^W4PRM@("TSF")),$D(@$$^W4GL("P1EZ")@(%NXN)),$G(TF),$G(TF)<3 Q 0
       ;W 10
       I $G(@$$^W4GL("P1TFR")),$D(@$$^W4GL("P1TFR"))=11,'$D(@$$^W4GL("P1TFRI")@(%NXN)),$G(@$$^W4PRM@("TSFTFR"))!'$D(@$$^W4GL("P1EZ")@(%NXN)) Q 0
       ;W 11
       I $D(@$$^W4GL("P1PARPOS")@(%NXN)),"\"_@$$^W4GL("P1PARPOS")@(%NXN)_"\"'[("\"_MYDVN_"\") Q 0
       ;W 12   
       I $G(@$$^W4GL("PL")@("NAME"))'="ZADA",$L($G(NMB))>3,$G(@$$^W4GL("P1TFRM")@(MYDVN)),'$D(@$$^W4GL("P1TFRIM")@(MYDVN,%NXN)),$G(@$$^W4GL("P1PRM")@("TSFTFR"))!'$D(@$$^W4GL("P1EZ")@(%NXN)) Q 0
       ;W 13 
       I $$NOKIOSK^W4THUM(%NXN),$$^W6 Q 0
       I '$$NOKIOSK^W4THUM(%NXN),$$^W6 Q 1
       ;
       I $$NOMSL^W4THUM(%NXN),$G(NMB),$L(NMB)>3 Q 0
       ;W 14
       I $$NOMSD^W4THUM(%NXN),$G(NMB),$L(NMB)<4 Q 0
       ;W 15
       Q 1
P1TFR I $D(@$$^W4PARCAT@($$^W4MYDVN,SUGP,%NXN))
P1TSF I $D(@$$^W4GL("P1EZ")@(%NXN,KODP))
 
 
 
 
 
 
 
 
 
 
 
 
