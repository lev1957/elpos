INSHSVML ; [ 25.10.00  5:19 PM ] [
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 K ^TEMPH($P)
 S N="",I=0 F  S N=$O(^PL("HSV","MLY",N)) Q:N=""  D
 .S A=$G(^(N))
 .S I=I+1,^TEMPH($P,I)=N_"\"_A
SC S %SCRN="INSHSVML" D ^%L1SC
 D IS3^%L1GET
 I %S=1 G SC
 I %S=0 G END
 K ^PL("HSV","MLY")
 F I=1:1 Q:'$D(^TEMPH($P,I))  D
 .S A=$G(^(I)) Q:$P(A,"\")=""
 .S ^PL("HSV","MLY",$P(A,"\"))=$P(A,"\",2,26)
END K ^TEMPH($P) Q
