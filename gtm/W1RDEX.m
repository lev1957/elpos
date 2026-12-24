W1RDEX ; [ 03.12.18 06:59 ] [ 
 D ^%L1TS
 S FILE="/home/gtmuser/W4PAR.SF.csv"
 O FILE:(READONLY:REWIND)
 ;
 K ^PARSF
 F  U FILE R A Q:$ZEOF  D
 .S A1=$TR(A,TS1,TS0)
 .U 0 W A1,!
 .S CD=$P(A1,",",3) Q:'CD
 .F J=1:1:$L(A1,",") D
 ..S A2=$P(A1,",",J)
 ..I J=2!(J=4)!(J=6) S A2=$$INVH^%L1FRM(A2)
 ..S ^PARSF(CD,J)=A2
 C FILE
 
 
 
