W4LKHACM ; [ 16.09.13 04:55 ] [ 15.09.13 19:25 ] [ 05.09.10 15:57 ]
GET ;
 N LKH S LKH=$$GETP^%W1PRM("CODE") Q:LKH=""
 N GL,TMP D GL,TMP K @TMP
 N N,A S N="",I=0
 I '$D(@GL@(LKH,"ACM",1)) D
 .N J F J=1:1:4 D
 ..S $P(@GL@(LKH,"ACM",1),"\",J)=$P($G(@GL@(LKH,4)),"*",J)
 ;
 F  S N=$O(@GL@(LKH,"ACM",N)) Q:N=""  D
 .S A=$G(^(N))
 .S @TMP@(N)=$P(A,"\")
 .S @TMP@(N,1)=$P(A,"\",2,20)
 Q
 ;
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
 ;
HEADFUNC ;
 N CODE S CODE=$$GETP^%W1PRM("CODE") Q:CODE=""
 W "<span style=""font-weight:bold"">"
  W $$^%W1DICT("CUSTOMER")_" : "_CODE_" "_$$H2U^%L1FRM($$LKH^W4L(CODE))
 W "</span>"
 Q
GL S GL=$$^W4GL("LKH")
 Q
TMP S TMP=$$^W4MAIN("TMPACM")
 Q
