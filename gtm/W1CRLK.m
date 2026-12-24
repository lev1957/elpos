W1CRLK ; [ 20.09.19 17:14 ] [ 
 S GL="^LK" K @GL
 S DLM=$C(9)
 D ^%L1TS
 S FILE="/home/gtmuser/grand.cust.txt"
 O FILE:(REWIND:READONLY)
 F  U FILE R A Q:$ZEOF  D
 .S NUM=$P(A,DLM,1) Q:'NUM
 .I $L(NUM)<4 S NUM=$TR($J(NUM,4)," ",0)
 .S NAME=$$HB($P(A,DLM,2))
 .S SUG=$$HB($P(A,DLM,3))
 .D
 ..I SUG="libx"!(SUG="") S SUG=1,ISCR=0,GDCR=0 Q
 ..S SUG=2,ISCR=1,GDCR=2000
 .
 .S TELB=$P(A,DLM,4)
 .S KTV=$$HB($P(A,DLM,5))
 .S IR=$$HB($P(A,DLM,6))
 .I IR["aia` lz" S IR="aia` lz"
 .S MIKUD=$P(A,DLM,7)
 .S AH=$P(A,DLM,8)
 .S STAT=$P(A,DLM,9)
 .
 .D PUT^W4L(NUM,NAME,"LKH",GL)
 .D PUT^W4L(NUM,SUG,"SUGL",GL)
 .D PUT^W4L(NUM,ISCR,"ISCR",GL)
 .D PUT^W4L(NUM,GDCR,"GDCR",GL)
 .D PUT^W4L(NUM,TELB,"TELB",GL)
 .D PUT^W4L(NUM,KTV,"KTV",GL)
 .D PUT^W4L(NUM,IR,"IR",GL)
 .D PUT^W4L(NUM,MIKUD,"MIKUD",GL)
 C FILE ;
 Q
 ;
HB(TX) ;
 I $E(TX)="""" S TX=$E(TX,2,200)
 I $E(TX,$L(TX))="""" S TX=$E(TX,1,$L(TX)-1)
 Q $$INVH^%L1FRM($TR(TX,TS1,TS0))
 
 
 
 
 
 
 
 
 
