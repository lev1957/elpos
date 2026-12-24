W4SPKACM ; [ 26.12.13 11:05 ] [ 15.09.13 14:37 ] [ 05.09.10 15:57 ]
GET ;
 N SPK S SPK=$$GETP^%W1PRM("CODE") Q:SPK=""
 N GL,TMP D GL,TMP K @TMP
 N N,A S N="",I=0
 F  S N=$O(@GL@(SPK,"ACM",N)) Q:N=""  D
 .S A=$G(^(N))
 .S @TMP@(N)=$P(A,"\")
 .S @TMP@(N,1)=$P(A,"\",2,20)
 Q
 ;
SAVEND ;
 N GL,TMP D GL,TMP
 N CODE,I,N,A S CODE=$$GETP^%W1PRM("CODE") Q:CODE=""
 K @GL@(CODE,"ACM")
 S N="" F  S N=$O(@TMP@(N)) Q:N=""  D
 .S NM=$G(^(N))
 .S A=$G(^(N,1))
 .S $P(A,"\",6)=$$FUNC^%UCASE($P(A,"\",6))
 .S @GL@(CODE,"ACM",N)=NM_"\"_A
 K @TMP
 Q
 ;
HEADFUNC ;
 N CODE S CODE=$$GETP^%W1PRM("CODE") Q:CODE=""
 W "<span style=""font-weight:bold"">"
  W $$^%W1DICT("SUPPLIER")_" : "_CODE_" "_$$H2U^%L1FRM($$NAME^W4SPK(CODE))
 W "</span>"
 Q
GL S GL=$$^W4GL("W4SPK")
 Q
TMP S TMP=$$^W4MAIN("TMPACM")
 Q
