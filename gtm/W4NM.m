W4NM(TX,PR) ; [ 07.09.25 13:38 ] [ 17.08.25 21:46 ] [ 
 I TX'[" = " Q $S($G(PR):$$H2U^%L1FRM(TX),1:TX)
 I $$TMPENG^%W1LNG Q $$INVD^%L1FRM($P(TX," = ")," ")
 S TX=$P(TX," = ",2,20)
 I $G(PR) S TX=$$H2U^%L1FRM(TX)
 Q TX
 ;
IT(CD,NM,PR) ;
 S NM=$G(NM)
 I $D(@$$^W4GL("W4WRKENG"))>9,CD S NM=$$SHEM^W4P(CD) D
 .I $$ENG S NM=$$FUNC^%UCASE($E(NM))_$$FUNC^%LCASE($E(NM,2,255))
 I $G(PR),'$$ENG S NM=$$H2U^%L1FRM(NM)
 Q NM
 ;
ENG()
 I $$TMPENG^%W1LNG Q 1
 I $$^%W1LNG="E" Q 1
 Q 0
 
 
 
 
