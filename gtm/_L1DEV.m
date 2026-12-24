%L1DEV ; [ 23.11.06 17:15 ] [ 27.06.06 17:23 ] [ 13.02.06 16:06 ]
 S %SCRN="L1DEV"
 K ^P1HZMS(%L3MYDVN)
 K ^TEMP($P)
 S GLD=$$^%L1GLD
 S N="" F  S N=$O(^[GLD]%TYPCRT(N)) Q:N=""  I 'N S N1=+$G(^[GLD]devi(N)) S ^[GLD]%TYPCRT(N1)=^[GLD]%TYPCRT(N) K ^[GLD]%TYPCRT(N)
 S N="" F  S N=$O(^[GLD]%CVET(N)) Q:N=""  I 'N S N1=+$G(^[GLD]devi(N)) S ^[GLD]%CVET(N1)=^[GLD]%CVET(N) K ^[GLD]%CVET(N)
 S N="",I=0 F  S N=$O(^[GLD]dev(N)) Q:N=""  D
 .N P,CEVA,TYPC,SHIFT,N1
 .S P=$G(^[GLD]dev(N))
 .S CEVA=$G(^[GLD]%CVET(N))
 .S TYPC="" I $L(P) S TYPC=$G(^[GLD]%TYPCRT(N))
 .S SHIFT=$G(^[GLD]SMXY(N))
 .S N1=N I $E(N,1,4)="TERM" Q
 .S I=I+1,^TEMP($P,I)=N1_"\"_P_"\"_$G(^[GLD]dev(N,"H"))_"\"_TYPC_"\"_CEVA_"\"_SHIFT
SC D ^%L1SC
 D IS3^%L1GET I %S=1 G SC
 I %S=0 G END
 ;
 S N="" F  S N=$O(^[GLD]dev(N)) Q:N=""  D
 .I $E(N,1,4)'="TERM" K ^[GLD]dev(N)
 S N="" F  S N=$O(^[GLD]devi(N)) Q:N=""  D
 .I N'?1N.N K ^[GLD]devi(N)
 ;
 F I=1:1 Q:'$D(^TEMP($P,I))  D
 .S A=$G(^(I)) Q:A=""  S N=$P(A,"\") Q:'N
 .S SHEM=$$SPA^%L1FRM($P(A,"\",2)) Q:SHEM?.P  I SHEM'["/",'SHEM S SHEM="/dev/"_SHEM
 .S ^[GLD]dev(N)=SHEM
 .S ^[GLD]dev(N,"H")=$P(A,"\",3)
 .S ^[GLD]devi(SHEM)=N
 .K ^[GLD]%TYPCRT(N) I $P(A,"\",4)'?.P S ^[GLD]%TYPCRT(N)=$P(A,"\",4)
 .K ^[GLD]%CVET(N) I $P(A,"\",5)'?.P S ^[GLD]%CVET(N)=$P(A,"\",5)
 .K ^[GLD]SMXY(N) I $P(A,"\",6) S ^[GLD]SMXY(N)=$P(A,"\",6)
END K ^TEMP($P) Q
