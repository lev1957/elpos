W1UPL(ST) ; [ 14.10.25 13:24 ] [ 
 N (ST)
 S FILE=$P(ST,"<<>>")
 S TX=$P(ST,"<<>>",2,2000)
 ;
 O FILE:(WRITE:NEWVERSION:REWIND)
 U FILE
 F I=1:1:$L(TX,"$10$") D
 .S T=$P(TX,"$10$",I)
 .S T=$TR(T,$C(13,10,27,8,9),"")
 .S T=$$CNWEB^%L1FRM(T)
 .W T,!
 C FILE
 Q
 
