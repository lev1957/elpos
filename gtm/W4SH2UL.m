W4SH2UL ; [ 30.12.14 09:47 ] [
 N VRMSU S VRMSU=$$^W4MAIN("VRMSU") K @VRMSU
 N UL S UL="" F  S UL=$O(@$$^W4GL("W4ULAM")@(UL)) Q:UL=""  D
 .S N="" F  S N=$O(@$$^W4GL("W4ULAM")@(UL,0,"M",N)) Q:N=""  D
 ..S A=$G(^(N)) I $P(A,";")="S" D
 ...S C=$P(A,";",2) Q:C=""
 ...S @VRMSU@(C)=UL
 Q
