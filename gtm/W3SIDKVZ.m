W3SIDKVZ ; [ 11.08.25 11:34 ] [ 26.07.23 17:18 ] [ 19.01.21 14:47 ] 
 ; INPUT:
 ;  KVZ
 ;  LCOD
 ; ---------------------- SIDUR LEFI KVUZOT ---------
 N N,N1,I S I=0
 K @$$^W4MAIN("TMPTF")
 ;
 D  G END
 .N NP,KV,MMM S NP="",I=0 F  S NP=$O(@$$^W4GL("P1KVZSID")@(NP)) Q:NP=""  D
 ..S KV=$G(^(NP)) Q:KV=""
 ..I '$D(@KVZ@(KV)) Q
 ..I '$D(W3PRTPC),'$$GETP^%W1PRM("W4BO"),$$FASTGR^W4HD,'$$FULLHD^W4HD,$D(@$$^W4GL("W4FASTGR")@(KV)) Q
 ..N N S N=KV
 ..D SETTMPF(KV)
 ..S MMM(KV)=""
 .;
 .S N="" F  S N=$O(@KVZ@(N)) Q:N=""  I '$D(MMM(N)) D
 ..D SETTMPF(N)
END Q
 ;
 ;
SUGNAME(KV) ;
 Q $$HBR^%L1FRM($$SUGN(KV),20)
 ;
SUGN(KV) ;
 N SUGN S SUGN=$G(@$$^W4GL("PARSUG")@(KV))
 I $$TMPENG^%W1LNG D
 .N SUGN0 S SUGN0=SUGN
 .S SUGN=$P($G(@$$^W4GL("PARSUG")@(KV,1)),"\",9)
 .I SUGN="" S SUGN=SUGN0
 I SUGN["()" S SUGN=$$RPL^%L1FRM(SUGN,"()","") ; -- PIZZA
 Q SUGN
 ;
SETTMPF(KV) ;
 I $E(KV,1,2)="<>" D  Q
 .I $D(W3PRTPC) Q
 .I $$GETP^%W1PRM("W4BO") Q
 .S I=I+1
 .N CD S CD=$$FINDFAST($E(KV,3,10)) Q:'CD
 .S @$$^W4MAIN("TMPTF")@(1,I)=$$SHEM^W4P(CD)_" "_$J(CD,6)
 .S @$$^W4MAIN("TMPTF")@(1,I,"KV")=KV
 ;
 I $$CATOLD^W4PRM,$D(@KVZ@(KV))<10,'$$PODZAG^W3HZTFR($$SUGNAME(KV)) Q
 I $$NOSUG^W3HZTFR(KV) Q
 I $$SUGNAME(KV)?." " Q
 S I=I+1,@$$^W4MAIN("TMPTF")@(1,I)=$$SUGNAME(KV)_" "_$J(KV,LCOD)
 S @$$^W4MAIN("TMPTF")@(1,I,"KV")=KV
 Q
 ;
 ;
INV(KVZ,GL,KV) ; --- SIDUR A-B
 K @$$^W4MAIN("TMPTF1")
 N N1,N2,IND S N1="" F  S N1=$O(@KVZ@(KV,N1)) Q:N1=""  D
 .S N2=N1
 .I KVZ["P1TFR",GL=$$^W4GL("PAR") S N2=$P($G(^(N1)),"\")
 .N OK S OK=0
 .I $L(N2),'$G(@$$^W4GL("P1PRM")@("TSF")),GL=$$^W4GL("PAR") D  Q:OK
 ..I $D(@$$^W4GL("P1EZTI")@(N2))!$D(@$$^W4GL("P1EZAI")@(N2))!$D(@$$^W4GL("P1EZ")@(N2))!$D(@$$^W4GL("P1EZK")@(N2))!$D(@$$^W4GL("P1EZRI")@(N2))!$D(@$$^W4GL("P1SETAI")@(N2)),'$$MH^W4P(N2) S OK=1 Q
 .I $L(N2),GL=$$^W4GL("PAR"),$$NL^W4PRTVW(N2) Q
 .N NM S NM=$P($G(@GL@(N2)),"**"),NM=$E(NM,$L(NM)-9,255)
 .S IND=$$INV^%L1FRM($TR(NM," ",""))
 .S IND=IND_$J("",10-$L(IND))_N2
 .S @$$^W4MAIN("TMPTF1")@(IND)=N2
 Q
 ;
FINDFAST(NIT) ; 
 I $G(NIT)>10000 S NIT=NIT-10000
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4GL("W4ITFAST")@(N)) Q:N=""  D  Q:OK
 .I $G(^(N))=NIT S OK=N
 Q OK
 
 
 
 
 
 
 
 
 
 
 
 
 
