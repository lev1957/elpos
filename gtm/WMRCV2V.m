WMRCV2V(FN) ; [ 28.09.15 15:31 ] [ 15.09.15 18:53 ] [ 13.09.15 13:50 ]
 N FN1,FN2 S (FN1,FN2)=FN
 I FN[">" S FN1=$P(FN,">"),FN2=$P(FN,">",2)
 D CLEAR^WMANS(FN1) S CRD=""
 I '$D(M1P) D ^WMIN
 ;
 N N S N="" F  S N=$O(@$$^W4GL("WMGT")@("RCV",JB,FN1,N)) Q:N=""  D
 .N A S A=$G(^(N))
 .I N["USD" D
 ..S CRD=$P(A,"EMP_ID=: ",2)
 ..I CRD["|" S CRD=$P(CRD,"|")
 ..D SET^WMANS(FN2,"CRD",CRD)
 .
 .S:A["=" A=$P(A,"=",2,200)
 .
 .I N="MES"!(N="ERR") D  Q
 ..D SET^WMANS(FN2,N_"0",A)
 ..N STR S STR=$$^WMMESERR(A)
 ..S @N=STR
 ..D SET^WMANS(FN2,N,STR)
 .
 .I N="EMP"!(N="CLT") S A=$$INVH^%L1FRM(A)
 .
 .I N="USD" D  Q
 ..S A=$$RPL^%L1FRM(A,M1P("RZV"),"{NL}")
 ..S (DET,USD)=A
 ..D SET^WMANS(FN2,N,A)
 ..D SET^WMANS(FN2,"DET",A)
 .
 .I N="BLF"!(N="PIT")!(N="TRS")!(N="DIS")!(N="AML") D
 ..I A'["." S A=$J(A*.01,2,2)
 .
 .S @N=A
 .D SET^WMANS(FN2,N,A)
 Q
