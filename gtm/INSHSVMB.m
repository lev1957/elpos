INSHSVMB ; [ 003/31/00  1:23 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 S %SCRN="HSVMTB"
 K ^TEMP($P,"MB")
 S N="",I=0 F  S N=$O(^P1SUGM(N)) Q:N=""  I N?1N.N D
 .S I=I+1
 .S ^TEMP($P,"MB",I)=N_"\"_$P($G(^P1SUGM(N)),"\",2)_"\"_$G(^PL("HSV","MTB",N))
 S ^SCR(%SCRN,"G","MAX")=I
SC S %SCRN="HSVMTB" D ^%L1SC
 D IS3^%L1GET I %S=0 G END
 I %S=1 G SC
 K ^PL("HSV","MTB")
 F I=1:1 Q:'$D(^TEMP($P,"MB",I))  D
 .S A=$G(^(I)) Q:A?.P
 .I $P(A,"\") S ^PL("HSV","MTB",$P(A,"\"))=$P(A,"\",3)
END K ^TEMP($P,"MB")
 Q
