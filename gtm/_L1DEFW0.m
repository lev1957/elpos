 ; [ 27.06.08 09:29 ] [ 10.10.07 15:40 ] [
%L1DEFWS ; [ 21.03.07 08:48 ] [ 05.02.07 16:42 ] [ 30.09.06 19:02 ]
 H .1
 N FL,A,GLD,N,JOB,ID,TNMB
 D ^%L1CLJOB
 S GLD=$$^%L1GLD
 ;
 ZSY "wsstat"
 S FL="wsstat.log"
 I $$^%L1ZOS(10,FL)<0 Q
 O FL
 K ^devi20($J)
 M ^devi20($J)=^[GLD]devi2
 K ^[GLD]devi1,^[GLD]devi2
 F  U FL R A  Q:$ZEOF  D
 .N DEV S DEV="/dev/"_$P(A," ")
 .S ^[GLD]devi1(DEV)=$P(A," ",2) ; $P -> IP
 .I $L($P(A," ",2)) D
 ..S ^[GLD]devi2($P(A," ",2))=DEV ; IP -> $P
 ;
 I $P'="",$D(^zcmd($P)) D
 .N A,N S A=$G(^($P)) Q:A=""
 .S N="" F  S N=$O(^[GLD]devi2(N)) Q:N=""  I ^(N)=$P K ^(N)
 .S ^[GLD]devi2(A)=$P
 ;
 N N
CL C FL
 ;;S N="",PR=0 F  S N=$O(^devi20($J,N)) Q:N=""  I ^(N)'=$G(^[GLD]devi2(N)) S PR=1
 ;
 ;;I PR S N="" F  S N=$O(^[GLD]dev(N)) Q:N=""  D
 .S DV=$G(^(N)) Q:DV=""
 .I $G(^%TYPCRT(N))'["PC" Q
 .I DV["/pts/" K ^[GLD]devi(DV)
 ;
 S N="" F  S N=$O(^[GLD]devi3(N)) Q:N=""  D
 .S NM=$G(^(N)) Q:NM=""
 .S DV=$G(^[GLD]devi2(N)) Q:DV=""
 .;;I $G(^%TYPCRT(NM))'["PC" Q
 .S ^[GLD]dev(NM)=DV
 .S ^[GLD]devi(DV)=NM
 .S N1="" F  S N1=$O(^[GLD]devi(N1)) Q:N1=""  I N1'=DV,$G(^(N1))=NM K ^(N1)
 ;
 K ^devi20($J)
 Q
TV(STAM) ;
 N FL,A
 S FL="/tmp/info/HOSTNAME"
 I '$$SIZE^%L1ZOS(FL) Q "?"
 O FL:(EXC="G CL1")
 U FL
 R A
CL1 C FL
 Q A
