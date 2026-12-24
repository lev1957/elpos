W3TR2L(UCI) ;                  [ 02.12.10 10:40 ] [ 12.08.10 16:01 ] [ 27.04.10 15:00 ]
 N MRK,LKH
 ;
 S MRK="" F  S MRK=$O(^[UCI]LKHSEND(MRK)) Q:MRK=""  D
 .S LKH="" F  S LKH=$O(^[UCI]LKHSEND(MRK,LKH)) Q:LKH=""  D
 ..N A S A=$G(^(LKH,2))
 ..
 ..M ^[UCI]LKHA(LKH)=^[UCI]LKHSEND(MRK,LKH)
 ..
 ..I $D(^[$$^W3MAIN]LKH(LKH)) D  Q
 ...N B S B=$G(^(LKH,2))
 ...D SETMEMB(LKH,LKH,A,B)
 ..
 ..I $D(^[$$^W3MAIN]LKH("03"_LKH)) D  Q
 ...N B S B=$G(^("03"_LKH,2))
 ...D SETMEMB("03"_LKH,LKH,A,B)
 ..
 ..I $E(LKH,3,12),$D(^[$$^W3MAIN]LKH($E(LKH,3,12))) D  Q
 ...N B S B=$G(^($E(LKH,3,12),2))
 ...D SETMEMB($E(LKH,3,12),LKH,A,B)
 ..
 ..I UCI["/maf/",$D(^[UCI]P1EZLI(77000,LKH)) D  ; --- BURSA
 ...D BURSA(LKH,UCI)
 .
 .K ^[UCI]LKHSENDA(+$H_$P($H,",",2),MRK)
 .M ^[UCI]LKHSENDA(+$H_$P($H,",",2),MRK)=^[UCI]LKHSEND(MRK)
 .K ^[UCI]LKHSEND(MRK)
 ;
END Q
 ;
BURSA(N,MAF) ;
 I $D(^[$$^W3MAIN]LKH(N)) Q
 I $D(^[MAF]LKHA(N)) D SET(N,N) Q
 I $D(^[MAF]LKHA($E(N,3,12))) D SET(N,$E(N,3,12)) Q
 I $D(^[MAF]LKHA("03"_N)) D SET(N,"03"_N) Q
 Q
 ;
SET(N,N1) ;
 Q:'$D(^[MAF]LKHA(N1))
 M ^[$$^W3MAIN]LKH(N)=^[MAF]LKHA(N1)
 K ^[$$^W3MAIN]LKH(N,"A")
 S $P(^[$$^W3MAIN]LKH(N,3),"*",3)=1234
 S $P(^[$$^W3MAIN]LKH(N,2),"*",23)="dqxea"
 Q
 ;
SETMEMB(LKH1,LKH2,A,B) ;
 S $P(^[$$^W3MAIN]LKH(LKH1,1),"*",5)=$P($G(^[UCI]LKHSEND(MRK,LKH2,1)),"*",5)
 S $P(^[$$^W3MAIN]LKH(LKH1,1),"*",13)=$P($G(^[UCI]LKHSEND(MRK,LKH2,1)),"*",13)
 S ^[$$^W3MAIN]LKH(LKH1,2)=$P(A,"*",1,18)_"*"_$P(B,"*",19)_"*"_$P(A,"*",20,21)_"*"_$P(B,"*",22,30)
 Q
