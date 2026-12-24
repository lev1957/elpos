W3SIDKVZ ; [ 17.03.12 07:09 ] [ 03.08.10 20:51 ] [ 17.06.10 09:58 ]
 ; INPUT:
 ;  KVZ
 ;  LCOD
 ; ---------------------- SIDUR LEFI KVUZOT ---------
 N N,N1,I S I=0
 K @$$^W4MAIN("TMPTF")
 ;
 I $D(@$$^W4GL("P1KVZSID"))>9 D  G END
 .N NP,KV,MMM S NP="",I=0 F  S NP=$O(@$$^W4GL("P1KVZSID")@(NP)) Q:NP=""  D
 ..S KV=$G(^(NP)) Q:KV=""
 ..N N S N=KV
 ..D SETTMPF(KV)
 ..S MMM(KV)=""
 .
 .S N="" F  S N=$O(@KVZ) Q:N=""  I '$D(MMM(N)) D
 ..D SETTMPF(N)
 ;
 I $G(@$$^W4PRM@("HFNUM")) D  G END ; SEDER NUMERI
 .S N="" F  S N=$O(@KVZ) Q:N=""  D SETTMPF(N)
 ;
 I KVZ["^[$$^W3MAIN]PARCAT" D  G ES ; -- MIUN A-B
 .D INV("^[$$^W3MAIN]PARCAT($$^%W1JB)",$$^W4GL("PARSUG"))
 ;
 D INV($P(KVZ,"("),$$^W4GL("PARSUG")) G ES
 ;
ES S N="" F  S N=$O(@$$^W4MAIN("TMPTF1")@(N)) Q:N=""  S N1=$G(^(N)) I N1 D
 .D SETTMPF(N1)
 ;
 K @$$^W4MAIN("TMPTF1")
END Q
 ;
 ;
INV(KVZ,GL) ; --- SIDUR A-B
 K @$$^W4MAIN("TMPTF1")
 N N1,N2,IND S N1="" F  S N1=$O(@KVZ@(N1)) Q:N1=""  D
 .S N2=N1
 .I KVZ["P1TFR",GL=$$^W4GL("PAR") S N2=$P($G(^(N1)),"\")
 .N OK S OK=0
 .I $L(N2),'$G(@$$^W4GL("P1PRM")@("TSF")),GL=$$^W4GL("PAR") D  Q:OK
 ..I $D(@$$^W4GL("P1EZTI")@(N2))!$D(@$$^W4GL("P1EZAI")@(N2))!$D(@$$^W4GL("P1EZ")@(N2))!$D(@$$^W4GL("P1EZK")@(N2))!$D(@$$^W4GL("P1EZRI")@(N2))!$D(@$$^W4GL("P1SETAI")@(N2)),'$$MH^W4P(N2) S OK=1 Q
 .I $L(N2),GL=$$^W4GL("PAR"),$D(@$$^W4GL("PRTNO")@(N2)) Q
 .N NM S NM=$P($G(@GL@(N2)),"**"),NM=$E(NM,$L(NM)-9,255)
 .S IND=$$INV^%L1FRM($TR(NM," ",""))
 .S IND=IND_$J("",10-$L(IND))_N2
 .S @$$^W4MAIN("TMPTF1")@(IND)=N2
 Q
 ;
SUGNAME(KV) ;
 Q $$HBR^%L1FRM($$SUGN(KV),20)
 ;
SUGN(KV) ;
 N SUGN S SUGN=$G(@$$^W4GL("PARSUG")@(KV))
 I SUGN["()" S SUGN=$$RPL^%L1FRM(SUGN,"()","") ; -- PIZZA
 Q SUGN
 ;
SETTMPF(KV) ;
 I $D(@KVZ)<10,'$$PODZAG^W3HZTFR($$SUGNAME(KV)) Q
 I $$NOSUG^W3HZTFR(KV) Q
 I $$SUGNAME(KV)?." " Q
 S I=I+1,@$$^W4MAIN("TMPTF")@(1,I)=$$SUGNAME(KV)_" "_$J(KV,LCOD)
 S @$$^W4MAIN("TMPTF")@(1,I,"KV")=KV
 Q
