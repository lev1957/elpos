%L1CLJOB ; [ 08.04.07 08:53 ] [ 17.11.05 16:49 ] [ 24.08.05 16:02 ] [
 N GLD,N,TNMB
 S GLD=$$^%L1GLD
 D ^%L1LJ
 ;
 S N="" F  S N=$O(^[GLD]devi(N)) Q:N=""  I N?1N.N,'$D(^listjob(N)) D
 .S TNMB=^[GLD]devi(N) K ^[GLD]devi(N)
 .I TNMB?1N.N K ^[GLD]dev("TERM"_TNMB)
 Q
