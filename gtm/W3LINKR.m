W3LINKR ; [ 25.09.08 11:21 ] [ 24.09.08 21:16 ] [
 N N,A,MSD,T
 S N="" F  S N=$O(^[$$^W3MAIN]W3LINK(N)) Q:N=""  D
 .S A=$G(^(N))
 .S MSD=$$MSD(A) Q:'MSD
 .S UCI=$G(^[$$^W3MAIN]UCI(MSD)) Q:UCI=""
 .I $$^%L1ZOS(10,UCI)<0 W !,UCI_" NOT FOUND !!!",! Q
 .S BD=$P(UCI,".")_".dat"
 .I $$^%L1ZOS(10,BD)<0 W !,BD_" NOT FOUND !!!",! Q
 .Q:'$D(^[UCI]W3ORD(N))
 .M ^[$$^W3MAIN]W3ORD(N)=^[UCI]W3ORD(N)
 .M ^[UCI]W3ORDOLD(N)=^[UCI]W3ORD(N)
 .K ^[UCI]W3ORD(N)
 .S ^[$$^W3MAIN]W3LINKR(MSD,N)=""
 .D LINKD(N,MSD)
 .I '$D(^[$$^W3MAIN]W3ORD(N,"S")),'$D(^[$$^W3MAIN]W3ORD(N,"D")) D
 ..S ^[$$^W3MAIN]W3LINKO(N)=^[$$^W3MAIN]W3LINK(N)
 Q
MSD(A) ;
 Q $P(A,"~",1)
 ;
LINKD(HZ,MSD) ;
 N DT
 S DT=$$^%L1DC($P(@$$^W3ORD(HZ)@(HZ),"~",5),3)
 Q:'DT  S ^[$$^W3MAIN]W3LINKD(DT,HZ)=MSD
 Q
TVD ;
 S N="" F  S N=$O(^[$$^W3MAIN]W3LINK(N)) Q:N=""  D
 .S A=$G(^(N))
 .S MSD=$$MSD(A) Q:'MSD
 .S UCI=$G(^[$$^W3MAIN]UCI(MSD)) Q:UCI=""
 .I $$^%L1ZOS(10,UCI)<0 W !,UCI_" NOT FOUND !!!",! Q
 .S BD=$P(UCI,".")_".dat"
 .I $$^%L1ZOS(10,BD)<0 W !,BD_" NOT FOUND !!!",! Q
 .D LINKD(N,MSD)
 .S ^[$$^W3MAIN]W3LINKR(MSD,N)=""
 Q
