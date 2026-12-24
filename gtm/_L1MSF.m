%L1MSF ; [ 24.06.04 02:48 ] [ 23.06.04 22:37 ] [ 21.06.04 17:38 ] [
 N FL,A,GLD,I,N,PSD,%S D ^%L1C
 S GLD=$$^%L1GLD
 S I=0
 S N="" F  S N=$O(^[GLD]devi3(N)) Q:N=""  D
 .S I=I+1,^TEMP($P,I)=N_"\"_$G(^[GLD]devi3(N))
 ;
SC S %SCRN="L1MSF"
 D ^%L1SC
 D IS3^%L1GET
 I %S=1 G SC
 I %S=0 G END
 K ^[GLD]devi3
 F I=1:1 Q:'$D(^TEMP($P,I))  D
 .S PSD=$P(^(I),"\") Q:PSD=""
 .S ^[GLD]devi3(PSD)=$P(^TEMP($P,I),"\",2)
END K ^TEMP($P) Q
