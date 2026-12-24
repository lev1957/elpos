WLFMT(ST,LN1,LN2) ; [ 11.11.21 17:33 ] [ 28.07.15 04:52 ] [ 27.07.15 16:12 ] 
 S ST=$G(ST)
 S:'$G(LN1) LN1=20
 S:'$G(LN2) LN2=16
 I ST'[":" S ST=$J(ST,LN1+LN2+3)
 I ST[":" D
 .N L S L=$L(ST,":")
 .S ST=$$HBR^%L1FRM($$SPA^%L1FRM($P(ST,":",1,L-1)),LN1)_" : "_$$HBR^%L1FRM($$SPA^%L1FRM($P(ST,":",L)),LN2)
 Q ST
 
 
