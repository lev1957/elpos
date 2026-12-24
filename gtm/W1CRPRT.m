 ; [ 22.09.19 20:14 ] [ 
W1CRPRT ; [ 22.09.19 20:11 ] [ 20.09.19 17:14 ] [ 
 N  K ^PRT,^PRTSUG
 S GL="^PRT" K @GL
 S DLM=$C(9)
 D ^%L1TS
 S FILE="/home/gtmuser/PAR.REST.txt"
 O FILE:(REWIND:READONLY)
 F  U FILE R A Q:$ZEOF  D
 .S SUG=$$INVH^%L1FRM($$HB($P(A,DLM,1)))
 .I $$RKV($P(A,DLM,4))="",$$RKV($P(A,DLM,5))="" Q
 .I SUG'="" S MSUG(SUG)=""
 C FILE
 ;
 S N="" F I=1:1 S N=$O(MSUG(N)) Q:N=""  S MSUG(N)=I D
 .S ^PRTSUG(I)=$$INVH^%L1FRM(N)
 ;
 O FILE:(REWIND:READONLY)
 F  U FILE R A Q:$ZEOF  D
 .S NUM=$P(A,DLM,5),L1=4
 .S NUM=$$RKV(NUM)
 .I 'NUM S NUM=$$RKV($P(A,DLM,4)) I NUM S L1=3
 .U 0
 .W NUM,!
 .Q:'NUM  Q:NUM'?1N.N
 .S NAME=$$HB($P(A,DLM,L1)) Q:NAME=""
 .S MH=$P(A,DLM,2)
 .S SUG=$$INVH^%L1FRM($$HB($P(A,DLM,1)))
 .S SUGP="" I SUG'="",$D(MSUG(SUG)) D
 ..S SUGP=MSUG(SUG)
 .S $P(@GL@(NUM),"**")=NAME
 .S $P(@GL@(NUM),"**",2)=MH
 .S $P(@GL@(NUM),"**",5)=SUGP
 ;
 C FILE ;
 Q
 ;
RKV(TX) ;
 S TX=$TR(TX,$C(13,10),"")
 S TX=$$SPA^%L1FRM(TX)
 Q TX 
 ;
HB(TX) ;
 S TX=$$RKV(TX)
 I $E(TX)="""" S TX=$E(TX,2,200)
 I $E(TX,$L(TX))="""" S TX=$E(TX,1,$L(TX)-1)
 Q $$INVH^%L1FRM($TR(TX,TS1,TS0))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
