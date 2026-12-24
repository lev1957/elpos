WLMCDATA(GLTO) ; <![DATA --> @GLTO [ 11.11.21 17:33 ] [ 15.07.15 11:55 ] [ 08.07.15 09:33 ] 
 N (JB,%ARG,%REM,GLTO)
 N GL
 D GL^WLMCON,^%L1TS K @GLTO
 N A,PR,I,ST S PR=0,I=0
 ;
 N N S N=""  F  S N=$O(@GL@(N)) Q:N=""  D
 .S A=$G(@GL@(N)) Q:A=""
 .I A[("<![CDATA") S PR=1 Q
 .I A[("]]>") S PR=0 Q
 .Q:'PR
 .S ST=$$INVH^%L1FRM($$SPA^%L1FRM($TR(A,TSS,TS0)))
 .I $L(ST)>39 D DELG(ST,39) Q
 .S ST=$$^WLFMT(ST)
 .S I=I+1,@GLTO@(I)=ST
 Q
 ;
 ;
DELG(ST,LEN)  ;
 N %CHAST
 D DLG^%L1FRM(ST,LEN)
 N K F K=1:1 Q:'$D(%CHAST(1,K))  D
 .S ST=%CHAST(1,K)
 .S ST=$$^WLFMT(ST)
 .S I=I+1,@GLTO@(I)=ST
 Q
 ;
 
 
