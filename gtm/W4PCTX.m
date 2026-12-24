W4PCTX(KEY,L,PRM) ; [ 13.07.17 13:12 ] [ 11.07.17 16:36 ] [ 
 N LNG S LNG=$$LNG S:LNG="" LNG="H"
 N TX
 S PRM=$G(PRM)
 S TX=$$TV^%W1DICT(LNG,KEY,PRM)
 I L="S" S L=$L(TX)
 I '$G(L) S L=$$WD
 S TX=$$ENG^%L1FRM(TX,L)
 Q TX
 ;
LNG(STAM) ; 
 Q $$^%W1LNG
 ;
WD(STAM) ;
 Q 20
 
 
 
 
 
 
 
 
 
 
 
 
