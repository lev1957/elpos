W1KK ; [ 20.08.25 05:49 ] [ 03.12.18 06:59 ] [ 
 S FILE="/home/gtmuser/contacts.csv"
 O FILE:(READONLY:REWIND)
 ;
 K ^LK
 F  U FILE R A Q:$ZEOF  D
 .S A1=A
 .U 0 W A1,!
 .S FNAME=$$HB($P(A1,","))
 .S LNAME=$$HB($P(A,",",2))
 .S NAME=FNAME_" "_LNAME
 .S EMAIL=$$FUNC^%UCASE($P(A,",",3))
 .S TEL=$$TEL($P(A,",",5))
 .S PELE=$$TEL($P(A1,",",6))
 .
 .S KTV=$$HB($P(A1,",",15))
 .S IR=$$HB($P(A1,",",16))
 .I TEL'?4N.N Q
 .S ST="LKH="_NAME_"<>TEL="_TEL_"<>PELE="_PELE_"<>KTV="_KTV_"<>IR="_IR_"<>EMAIL="_EMAIL
 .D PUT2^W4L(TEL,ST)
 C FILE
 Q
 ; 
HB(TX) ; 
 S TX=$$U2D^%L1CNV(TX)
 S TX=$$KV(TX)
 Q $$INVH^%L1FRM(TX)
 ;
TEL(TEL) ;
 S TEL=$TR(TEL,"'+- ","")
 D
 .I $E(TEL,1,3)="972" S TEL="0"_$E(TEL,4,30) Q
 .I $E(TEL)=5 S TEL="0"_TEL
 Q TEL
 ;
KV(TX) ;
 I $E(TX)="""" S TX=$E(TX,2,$L(TX))
 I $E(TX,$L(TX))="""" S TX=$E(TX,1,$L(TX)-1)
 I $E(TX)="'" S TX=$E(TX,2,$L(TX))
 I $E(TX,$L(TX))="'" S TX=$E(TX,1,$L(TX)-1)
 Q TX
 
 
 
 
 
