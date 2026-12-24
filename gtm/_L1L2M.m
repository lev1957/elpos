%L1L2M ; [ 03.08.11 09:13 ] [ 13.12.07 10:57 ] [
 W #
 R !!,"FILE : ",FL
 O FL:(rewind:readonly)
 S FL1=FL_".lin"
 O FL1:(NEWVERSION:WRITE)
 F  U FL R *A Q:$ZEOF  D
 .U 0 W $C(A)
 .I A=13 U FL R *B Q:$ZEOF  I B=10 U FL1 W $C(B) Q
 .U FL1 W $C(A)
 C FL,FL1
