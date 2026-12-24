W3TSTORD ; [ 24.07.17 17:14 ] [ 13.09.14 17:56 ] [ 30.06.14 17:02 ] 
 S $ZT="ZG "_$ZL_":ER^W3TSTORD"
 N N,A,MSD,T
CYC ;
 I $G(^[$$^W3MAIN]STLOOP("W3TSTORD")) H
 ;
 N DT S DT=$H-5
 F  S DT=$O(^[$$^W3MAIN]W3LINKD(DT)) Q:DT=""  D
 .S N="" F  S N=$O(^[$$^W3MAIN]W3LINKD(DT,N)) Q:N=""  D
 ..S A=$G(^[$$^W3MAIN]W3LINKO(N))
 ..S MSD=$$MSD(A) Q:'MSD
 ..S UCI=$G(^[$$^W3MAIN]UCI(MSD)) Q:UCI=""
 ..Q:$D(@$$^W3ORD(N)@(N,"D"))
 ..Q:$D(@$$^W3ORD(N)@(N,"F"))
 ..Q:$G(@$$^W3ORD(N)@(N,"DBF"))>3
 ..Q:$D(@$$^W3ORD(N)@(N,"EMAIL"))
 ..Q:$D(@$$^W3ORD(N)@(N,"PC"))&$$AUTOPR^W3PRM(MSD)
 ..I '$$PRCOFR(N) Q:$P($G(@$$^W3ORD(N)@(N,"S")),";",2)=2
 ..I '$$AUTOSEND^W3PRM(N),'$$AUTOPR^W3PRM(MSD),$D(@$$^W3ORD(N)@(N,"S")) Q
 ..S DTTO=$$^%L1DC($P($G(@$$^W3ORD(N)@(N)),"~",5),3)
 ..I DTTO'=+$H,'$$PRCOFR(N) Q
 ..S T=$$SENDTIME(A)
 ..S DIF=$P($H,",",2)-T
 ..I DIF<0 S DIF=DIF+86400
 ..N FAXTIM S FAXTIM=900
 ..I $G(^[$$^W3MAIN]W3FAXTIM(MSD)) S FAXTIM=$G(^(MSD))
 ..I DIF>FAXTIM,$TR($$FAX^W3R(MSD),"!-","") D
 ...S @$$^W3ORD(N)@(N,"DBF")="1\"_$H
 ...S TSTORD=$S($$PRCOFR(N):2,1:1) ; -- WAS "" 24/07/17
 ...D SNDFAX(MSD,N)
 S ^[$$^W3MAIN]W3TSTORD=$ZD($H,"DD.MM.YY  24:60")_"\"_$J
 H 300 G CYC
 ;
ER D SVER^%L1X
 H
 ;
MSD(A) ;
 Q $P(A,"~",1)
 ;
SENDTIME(A) ;
 Q $P($P(A,"~",3),",",2)
 ;
SNDFAX(MSD,HZ) ;
 N (MSD,HZ,TSTORD)
 S FAX=$$FAX^W3R(MSD)
 I '$$PRCOFR(HZ) D ^W3FAXHTM(HZ,MSD,1)
 I $$PRCOFR(HZ) D  D ^W3FAXHTM(HZ,MSD,2)
 .S @$$^W3ORD(HZ)@(HZ,"DBF")="2\"_$H
 S ^[$$^W3MAIN]W3TSTORD(HZ)=MSD_"\"_$H_"\F\"_$ZSY
 I '$ZSY D ^W3REGFAX(HZ)
 Q
 ;
PRCOFR(HZ) ;
 I $$^W3PRCOFR(HZ)&(MSD=1) Q 1
 Q 0
 ;
END Q
 
