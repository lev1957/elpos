WBGETVL(EL,PARENT) ; [ 08.07.15 09:44 ] [ 26.05.15 16:06 ] [ 13.12.14 12:47 ]
 N (JB,%ARG,%REM,EL,PARENT)
 D ^%L1TS
 N PR S PR=0 I '$L($G(PARENT)) S PR=1
 D GL^WBCON
 N OK,A,ZN S OK=0,ZN=""
 ;
 N N S N=""  F  S N=$O(@GL@(N)) Q:N=""  D  Q:OK
 .S A=$G(@GL@(N)) Q:A=""
 .I $L($G(PARENT)),A[("<"_PARENT) S PR=1 Q
 .I $L($G(PARENT)),A[("</"_PARENT) S PR=0 Q
 .I 'PR Q
 .I A[("<"_EL_">") S ZN=$$ZN(A,EL) S OK=1 Q
 ;
 Q ZN
 ;
 ;
ZN(A,EL) ;
 S ZN=$P(A,"<"_EL_">",2)
 S ZN=$P(ZN,"</"_EL_">")
 I $$HB(ZN) D
 .S ZN=$$FUNC^%UCASE(ZN)
 .S ZN=$TR(ZN,TSS,TS0)
 .S ZN=$$INVH^%L1FRM(ZN)
 S ZN=$$SPA^%L1FRM(ZN)
 Q ZN
 ;
HB(ZN) ;
 N OK S OK=0
 N J F J=1:1:$L(ZN) D  Q:OK
 .I $A(ZN,J)>127,$A(ZN,J)<151 S OK=1
 Q OK
