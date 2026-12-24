W4L ; PARAMETRIM LAKOHOT (PIZZERIA)                       [ 02.08.26 13:50 ] [ 23.07.26 14:36 ] [ 16.04.26 13:31 ] 
SHIVUK(LKH) Q 0
LKH(LKH,GL) ;
 I $G(LKH)="" Q ""
 I $G(LKH)="-" Q ""
 D GL
 I '($$D(LKH,GL)#2) S LKH=$TR(LKH,"-","")
 I '($$D(LKH,GL)#2) Q ""
 N LKH1 S LKH1=$P(@GL@(LKH),"*")
 I '$D(W4CUSTTB) S LKH1=$$^W4NM(LKH1)
 Q LKH1
 ;
D(LKH,GL) I $G(LKH)="" Q 0
 D GL
 Q $D(@GL@(LKH))
 ;
D1(LKH,GL) I $G(LKH)="" Q 0
 D GL
 Q $D(@GL@(LKH,1))
 ;
D2(LKH,GL) I $G(LKH)="" Q 0
 D GL
 Q $D(@GL@(LKH,2))
 ;
D3(LKH,GL) I $G(LKH)="" Q 0
 D GL
 Q $D(@GL@(LKH,3))
 ;
DC(LKH,GL) ;
 S GL=$G(GL)
 I $$D(LKH,GL),$$D1(LKH,GL),$$D2(LKH,GL),$L(LKH)>3 Q 1
 Q 0
 ;
KTV(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D1(LKH,GL)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(LKH,1),"*",5))
 ;
KTV1(LKH,GL) D GL N KTV S KTV=$$KTV(LKH,GL)
 I $$DIRA(LKH,GL),$$BAIT(LKH,GL) S KTV=$$BAIT(LKH,GL)_"/"_$$DIRA(LKH,GL)_" "_KTV G KTV11
 I $$BAIT(LKH,GL) S KTV=$$BAIT(LKH,GL)_" "_KTV
KTV11 ;
 I $L($$IR(LKH,GL)) S KTV=$$IR(LKH,GL)_","_KTV
 Q $$SPA^%L1FRM(KTV)
 ;
KTV2(LKH,GL) D GL N KTV S KTV=$$KTV(LKH,GL)
 I $$DIRA(LKH,GL),$$BAIT(LKH,GL) S KTV=$$BAIT(LKH,GL)_"/"_$$DIRA(LKH,GL)_" "_KTV Q KTV
 I $$BAIT(LKH,GL) S KTV=$$BAIT(LKH,GL)_" "_KTV Q KTV
 Q $$SPA^%L1FRM(KTV)
 ;
KTVM(LKH,GL) ;
 N KTV D GL
 I $G(LKH)="" Q ""
 I '($$D1(LKH,GL)#2) Q ""
 S KTV=$$KTV(LKH,GL)
 I $$DIRA(LKH,GL),$L($$BAIT(LKH,GL)) S KTV=$$BAIT(LKH,GL)_"/"_$$DIRA(LKH,GL)_" "_KTV G KTVM1
 I $L($$BAIT(LKH,GL)) S KTV=$$BAIT(LKH,GL)_" "_KTV
KTVM1 I $$KOMA(LKH,GL) S KTV=$$KOMA(LKH,GL)_" dnew "_KTV
 I $L($$CITY(LKH,GL)) S KTV=$$CITY(LKH,GL)_" , "_KTV
 Q $$SPA^%L1FRM(KTV)
 ;
KTVMM(LKH,GL) ;
 N KTV D GL S KTV=$$KTVM(LKH,GL) Q:KTV?.P $$MIKUD(LKH,GL)
 I $$MIKUD(LKH,GL) S KTV=$$MIKUD(LKH,GL)_" "_KTV
 Q $$SPA^%L1FRM(KTV)
 ;
CONTACTMAN(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D1(LKH,GL)#2) Q ""
 Q $P($G(@GL@(LKH,1)),"*",21)
 ;
SHLUHA(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D1(LKH,GL)#2) Q ""
 Q $P($G(@GL@(LKH,1)),"*",22)
 ;
CONTACTMAN1(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 Q $P($G(@GL@(LKH,4)),"*",1)
 ;
PRIVATE(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 Q $P($G(@GL@(LKH,4)),"*",6)
 ;
ITRA(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 I $$HBNOW^W4L(LKH) Q $$CBH^W4KLOST(LKH,+$H)
 Q $P(@GL@(LKH,2),"*",4)
 ;
GDCR(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 I $P(@GL@(LKH,2),"*",3)'>0 Q 9999999
 Q +$P(@GL@(LKH,2),"*",3)
 ;
ISCR(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q $S($G(@$$^W4GL("P1PRM")@("ISCRY")):1,1:0)
 I $P(@GL@(LKH,2),"*",2)="k"!($P(@GL@(LKH,2),"*",2)=1) Q 1
 Q 0
 ;
ISCH(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 I $P(@GL@(LKH,2),"*",1)="k"!($P(@GL@(LKH,2),"*",1)=1) Q 1
 Q 0
 ;
IFHBMAIL(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 Q +$P($G(@GL@(LKH,4)),"*",5)
 ;
CADETS(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 Q $P(@GL@(LKH,2),"*",10)
 ;
CADFLT(LKH,GL) ;
 Q $P($$CADETS(LKH,$G(GL)),"^")
 ;
MMCA(LKH,GL) ;
 Q $P($$CADETS(LKH,$G(GL)),"^",2)
 ;
YYCA(LKH,GL) ;
 Q $P($$CADETS(LKH,$G(GL)),"^",3)
 ;
CVV(LKH,GL) ;
 Q $P($$CADETS(LKH,$G(GL)),"^",4)
 ;
TZCA(LKH,GL) ;
 Q $P($$CADETS(LKH,$G(GL)),"^",5)
 ;
DMSH(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 I $P(@GL@(LKH,2),"*",1)="k"!($P(@GL@(LKH,2),"*",1)=1) Q 1
 Q 0
 ;
SHOTEF(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 Q $P(@GL@(LKH,2),"*",14)
 ;
EMAIL(LKH,GL) ;
 I $G(LKH)="" Q ""
 I $$^W4MSD(LKH) Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 N EM S EM=$$SPA^%L1FRM($P(@GL@(LKH,2),"*",22))
 S EM=$TR(EM,"'","")
 S EM=$TR(EM,"""","")
 Q $$FUNC^%UCASE(EM)
 ;
 ;
EMAIL1(LKH,GL) ;
 I $G(LKH)="" Q ""
 I $$^W4MSD(LKH) Q ""
 D GL
 N EM S EM=$$SPA^%L1FRM($P($G(@GL@(LKH,4)),"*",4))
 S EM=$TR(EM,"'","")
 S EM=$TR(EM,"""","")
 Q EM
 ;
COMP(LKH,GL) ;
 I $G(LKH)="" Q ""
 I $L(LKH)<4 Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(LKH,2),"*",23))
 ;
GDAY(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 Q $P(@GL@(LKH,2),"*",24)
 ;
LKMNKD(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 Q $P(@GL@(LKH,1),"*",23)
 ;
LKMBON(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 Q $P(@GL@(LKH,1),"*",24)
 ;
BAR(LKH,GL) ;
 I $G(LKH)="" Q ""
 I $L(LKH)>3 Q 0
 D GL
 N SUGL1 S SUGL1=$$SUGL1(LKH,GL)
 Q (SUGL1["xa"!(SUGL1["BAR"))
 ;
MAM(LKH,DT,GL) ;
 S GL=$G(GL)
 I $$NOMAM(LKH,GL) Q 0
 G MAM1
MAMD(DT) ;
MAM1 I '$G(DT) Q $$PMAM
 I $G(@$$^W4GL("P1PRM")@("MAM"))=0 Q 0
 ;
 I DT<$$^%L1DC("15.06.02",3) Q 17
 I DT<$$^%L1DC("01.03.04",3) Q 18
 I DT<$$^%L1DC("01.09.05",3) Q 17
 I DT<$$^%L1DC("01.07.06",3) Q 16.5
 I DT<$$^%L1DC("01.07.09",3) Q 15.5
 I DT<$$^%L1DC("01.01.10",3) Q 16.5
 I DT<$$^%L1DC("01.09.12",3) Q 16
 I DT<$$^%L1DC("02.06.13",3) Q 17
 I DT<$$^%L1DC("01.10.15",3) Q 18
 I DT<$$^%L1DC("01.01.25",3) Q 17
 G MAM21
MAM2(DT) ;
MAM21 I $D(@$$^W4GL("P1MAM")@(DT)) Q @$$^W4GL("P1MAM")@(DT)
 I $O(@$$^W4GL("P1MAM")@(DT))'="" Q $G(@$$^W4GL("P1MAM")@($O(@$$^W4GL("P1MAM")@(DT))))
 Q $$PMAM
 ;
PMAM(STAM) ;
 N MAM S MAM=$G(@$$^W4GL("P1PRM")@("MAM"))
 I MAM="" S MAM=$G(^|$$^W3MAIN|P1PRM("MAM"))
 Q MAM
 ;
NOMAM(LKH,GL) ;
 I '$G(@$$^W4GL("P1PRM")@("MAM")) Q 1
 I $G(LKH)="" Q ""
 I $L(LKH)<4 Q 0
 Q 0
 D GL
 Q $$IR(LKH,GL)["zli`"
 ;
ASM(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 I $P(@GL@(LKH,2),"*",12)="k"!($P(@GL@(LKH,2),"*",12)=1) Q 1
 ;;I $$DELIS^W4PRM,$$LASTMKR^W3ORDDET(LKH)=10 Q 1
 Q 0
 ;
HBNOW(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D3(LKH,GL)#2) Q ""
 I $P($G(@GL@(LKH,3)),"*",5)="k" Q 1
 Q +$P($G(@GL@(LKH,3)),"*",5)
 Q 0
 ;
BIGTM(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D3(LKH,GL)#2) Q ""
 Q +$P($G(@GL@(LKH,3)),"*",12)
 ;
CHKTZ(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D3(LKH,GL)#2) Q ""
 Q +$P($G(@GL@(LKH,3)),"*",13)
 ;
TMBLIMH(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D3(LKH,GL)#2) Q ""
 Q +$P($G(@GL@(LKH,3)),"*",14)
 ;
ORDLIST(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D3(LKH,GL)#2) Q ""
 I $P($G(@GL@(LKH,3)),"*",10)="" Q 1
 Q $P($G(@GL@(LKH,3)),"*",10)
 ;
ORDCONT(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D3(LKH,GL)#2) Q ""
 I $P($G(@GL@(LKH,3)),"*",11)="" Q 0
 Q $P($G(@GL@(LKH,3)),"*",11)
 ;
MAZAV(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 N MAZAV S MAZAV=$P(@GL@(LKH,2),"*",18)
 I MAZAV="d" Q 0.5
 I +MAZAV=0.5 Q 0.5
 I MAZAV=0 Q 0
 Q 1
 ;
CLOSED(LKH,GL) ;
 I '$$D(LKH,$G(GL)) Q 0
 I $G(LKH),$G(%REM)["192.168.",$G(@$$^W4GL("W4LKHOUT")@(LKH)) Q 1
 I $$MAZAV(LKH,$G(GL))="" Q 0
 I $$MAZAV(LKH,$G(GL))<1 Q 1
 Q 0
 ;
HALL(LKH) I $G(LKH)="" Q ""
 Q +$G(@$$^W4GL("P1HLDRI")@(LKH))
 ;
PELE(LKH,GL) ;
 I $G(LKH)="" Q ""
 I LKH=$$NMBKSK^W4KIOSKO Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(LKH,2),"*",19))
 ;
PELE1(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,4)),"*",3))
 ;
ROLE(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,3)),"*",6))
 ;
DEP(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,3)),"*",7))
 ;
DMSHNIS(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,3)),"*",9))
 ;
ROLE1(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,4)),"*",2))
 ;
MZM(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 Q ($P(@GL@(LKH,2),"*",15)="k")
 ;
 ;
DATPTH(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 Q $P(@GL@(LKH,2),"*",13)
 ;
HESB(LKH,GL) Q:$G(LKH)="" ""
 D GL
 I '($$D1(LKH,GL)#2) Q ""
 Q $P(@GL@(LKH,1),"*",1)
 ;
HNH(LKH,GL) Q:$G(LKH)="" ""  D GL Q:$$SUGL(LKH,GL)="" ""
 N LKHR S LKHR=$$LKHR(LKH)
 I 'LKHR Q $$HN(LKH,GL)
 I $G(@$$^W4GL("P1PRM")@("LKHR"))!'$$HN(LKH,GL) Q $$HN(LKHR,GL)
 Q $$HN(LKH,GL)
 ;
HN(LKH,GL) Q $TR($G(@$$^W4GL("SUGL")@(+$$SUGL(LKH,GL),1))," ","")
 ;
TZ(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,1)),"*",2))
 ;
BAIT(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,1)),"*",3))
 ;
DIRA(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $$SPA^%L1FRM($E($P($G(@GL@(LKH,1)),"*",6),1,7))
 ;
KOMA(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,1)),"*",4))
 ;
TEL(LKH,GL) ;
 Q $$TELB(LKH,$G(GL))
 ;
TELB(LKH,GL) Q:$G(LKH)="" ""
 I LKH=$$NMBKSK^W4KIOSKO Q ""
 D GL N TELB
 S TELB=$$SPA^%L1FRM($S($P($G(@GL@(LKH,1)),"*",7):$P($G(@GL@(LKH,1)),"*",7),$$TELA(LKH,GL):$$TELA(LKH,GL),1:$$PELE(LKH,GL)))
 Q $$RPL^%L1FRM(TELB,"CMNT","")
 ;
TELA(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,1)),"*",8))
 ;
IHZM(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $P($G(@GL@(LKH,2)),"*",8)="k"
 ;
FAX(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,1)),"*",15))
 ;
MODEM(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,1)),"*",19))
 ;
CNISA(LKH,GL) Q:$G(LKH)="" ""
 D GL
 N ST S ST=$P($G(@GL@(LKH,1)),"*",9)
 I $L(ST)>5 S $P(@GL@(LKH,1),"*",9)="",ST=""
 Q ST
 ;
CMNT(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,1)),"*",10))
 ;
CMNTIN(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,1)),"*",12))
 ;
IR(LKH,GL) Q:$G(LKH)="" ""  N IR
 D GL
 S IR=$$CITY(LKH,GL)
 S:IR="" IR=$G(@$$^W4GL("P1PRM")@("IR"))
 Q $$SPA^%L1FRM(IR)
 ;
CITY(LKH,GL) Q:$G(LKH)="" ""  N CITY
 D GL
 S CITY=$P($G(@GL@(LKH,1)),"*",13)
 Q $$SPA^%L1FRM(CITY)
 ;
MIKUD(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,1)),"*",14))
 ;
JOMH(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $P($G(@GL@(LKH,1)),"*",17)
 ;
JOMHBZ(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $P($G(@GL@(LKH,2)),"*",20)
 ;
JOMNS(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $P($G(@GL@(LKH,2)),"*",21)
 ;
MIKZ(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $P($G(@GL@(LKH,1)),"*",18)
 ;
MIKZ1(LKH,GL) D GL I $$MIKZ(LKH,GL) Q $G(^MIKZ($$MIKZ(LKH)))
 Q ""
 ;
AZOR(LKH,GL) Q:$G(LKH)="" ""  N IR,KTV,BAIT
 D GL
 S IR=$$IR(LKH,GL),KTV=$$KTV(LKH,GL),BAIT=$$BAIT(LKH,GL)
 Q $$AZOR^W3AZR("IS",IR,KTV,BAIT)
 ;
AH(LKH,GL) Q:$G(LKH)="" ""
 D GL N HN
 ;;D PUT^%W3DEB("AH^W4L","LKH=LKH & GL=GL")
 I $L(LKH)>3,$$SUGL(LKH,GL)?1N.N S HN=$$HNH(LKH,GL) Q HN
 N LKHR
 S LKHR=$$LKHR(LKH)
 I $L(LKH)>3,LKHR Q $P($G(@GL@(LKHR,2)),"*",7)
 Q $P($G(@GL@(LKH,2)),"*",7)
 ;
MHKV(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $P($G(@GL@(LKH,2)),"*",11)
 Q ""
 ;
TLUSH(LKH,GL) Q:$G(LKH)="" ""
 D GL
 I $P($G(@GL@(LKH,2)),"*",17) Q $P($G(@GL@(LKH,2)),"*",17)
 I $G(@$$^W4GL("P1EZL")@(LKH)) Q $P($G(@GL@(@$$^W4GL("P1EZL")@(LKH),2)),"*",17)
 Q ""
 ;
TRHMDL(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $P($G(@GL@(LKH,2)),"*",16)
 Q ""
 ;
SUGL(LKH,GL) Q:$G(LKH)="" ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(LKH,2),"*",5))
 ;
SUGL1(LKH,GL) Q:$G(LKH)="" ""
 D GL
 I LKH>999 Q:$$SUGL(LKH,GL)="" ""  Q $G(@$$^W4GL("SUGL")@(+$$SUGL(LKH,GL)))
 Q:'$$SUGL(LKH,GL) ""
 Q $G(@$$^W4GL("SUGS")@(+$$SUGL(LKH,GL)))
 ;
SUGS(LKH,GL) D GL N SUGS S SUGS=+$$SUGL(LKH,GL)
 S:'SUGS SUGS=1
 Q SUGS
 ;
CAREMOTE(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 Q $P($G(@GL@(LKH,4)),"*",7)
 ;
SUGOTH(LKH,GL) I $G(LKH)="" Q 0
 I $L(LKH)>3 Q 0
 D GL
 N SUGL1 S SUGL1=$$SUGL1(LKH,GL)
 Q $$^W4OTH(SUGL1)
 ;
INTERES(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $P($G(@GL@(LKH,3)),"*",2)
 ;
HAGAA(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $P($G(@GL@(LKH,3)),"*",1)
 ;
LKHR(LKH) Q:$G(LKH)="" ""
 Q $$SPA^%L1FRM($G(@$$^W4GL("P1EZL")@(LKH)))
 ;
LKHR1(LKH,GL) Q:$G(LKH)="" ""
 D GL
 N LKHR S LKHR=$$LKHR(LKH) I LKHR="" Q ""
 Q $$LKH(LKHR,GL)
 ;
MAINCUST(LKH,GL)
 N LKHR S LKHR=$$LKHR(LKH)
 I LKHR="" Q ""
 Q LKHR_";~;"_$$LKHR1(LKH)
 ;
PSW(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,3)),"*",3))
 ;
PUT(LKH,RKV,PRZ,GL) ;
PUT1
 I $G(GL)="" D GL
 S RKV=$TR(RKV,"*\","X/")
 I RKV="-" Q  ; -- 22/05/11 *** LEV
 I PRZ="LKH" D  Q
 .N FILE,STRING
 .S FILE="^[$$^W3MAIN]LKH",STRING=LKH D KF^%L1SCSV
 .S @GL@(LKH)=RKV S FILE="^[$$^W3MAIN]LKH",STRING=LKH D SF^%L1SCSV
 I PRZ="HESB" S $P(@GL@(LKH,1),"*",1)=RKV Q
 I PRZ="TZ",RKV'="" S $P(@GL@(LKH,1),"*",2)=RKV Q
 I PRZ="KTV" S $P(@GL@(LKH,1),"*",5)=RKV D SF("^[$$^W3MAIN]LKH",LKH,RKV,1) Q
 I PRZ="TELB" S $P(@GL@(LKH,1),"*",7)=RKV D LKHT(RKV,LKH) Q
 I PRZ="TELA" S $P(@GL@(LKH,1),"*",8)=RKV D LKHT(RKV,LKH) Q
 I PRZ="KOMA" S $P(@GL@(LKH,1),"*",4)=RKV Q
 I PRZ="DIRA" S $P(@GL@(LKH,1),"*",6)=RKV Q
 I PRZ="BAIT" S $P(@GL@(LKH,1),"*",3)=RKV D SF("^[$$^W3MAIN]LKH",LKH,$$INV^%L1FRM(RKV),1) Q
 I PRZ="CNISA" S $P(@GL@(LKH,1),"*",9)=RKV Q
 I PRZ="CMNT" S $P(@GL@(LKH,1),"*",10)=RKV Q
 I PRZ="CMNTIN" S $P(@GL@(LKH,1),"*",12)=RKV Q
 I PRZ="IR" S $P(@GL@(LKH,1),"*",13)=RKV Q
 I PRZ="MIKUD" S $P(@GL@(LKH,1),"*",14)=RKV Q
 I PRZ="FAX" S $P(@GL@(LKH,1),"*",15)=RKV D LKHT(RKV,LKH) Q
 I PRZ="JOMH" S $P(@GL@(LKH,1),"*",17)=RKV Q
 I PRZ="CONTACTMAN" S $P(@GL@(LKH,1),"*",21)=RKV Q
 I PRZ="SHLUHA" S $P(@GL@(LKH,1),"*",22)=RKV Q
 I PRZ="LKMNKD" S $P(@GL@(LKH,1),"*",23)=+RKV D  Q
 .N HZ,H,NKD,NKDHZ,BON,HZ,DZ
 .S DZ=$$^W4DZ
 .D PRS^%L1FRM(RKV,"NKD~NKDHZ~BON~HZ~H","~")
 .S @GL@(LKH,"LKMNKD",DZ,+HZ)=NKDHZ_"*"_BON_"*"_H
 ;
 I PRZ="LKMBON" S $P(@GL@(LKH,1),"*",24)=RKV Q
 I PRZ="ISCH" S $P(@GL@(LKH,2),"*",1)=RKV Q
 I PRZ="ISCR" S $P(@GL@(LKH,2),"*",2)=RKV Q
 I PRZ="GDCR" S $P(@GL@(LKH,2),"*",3)=RKV Q
 I PRZ="GDAY" S $P(@GL@(LKH,2),"*",24)=RKV Q
 I PRZ="ITRA" S $P(@GL@(LKH,2),"*",4)=RKV Q
 I PRZ="SUGL" S $P(@GL@(LKH,2),"*",5)=RKV Q
 I PRZ="CADFLT" S $P(@GL@(LKH,2),"*",10)=RKV Q
 I PRZ="ASM" S $P(@GL@(LKH,2),"*",12)=RKV Q
 I PRZ="DATPTH" S $P(@GL@(LKH,2),"*",13)=RKV Q
 I PRZ="SHOTEF" S $P(@GL@(LKH,2),"*",14)=RKV Q
 I PRZ="TRHMDL" S $P(@GL@(LKH,2),"*",16)=RKV Q
 I PRZ="MAZAV" S $P(@GL@(LKH,2),"*",18)=RKV Q
 I PRZ="PELE" S $P(@GL@(LKH,2),"*",19)=RKV D LKHT(RKV,LKH) Q
 I PRZ="PELE1" S $P(@GL@(LKH,4),"*",3)=RKV D LKHT(RKV,LKH) Q
 I PRZ="JOMHBZ" S $P(@GL@(LKH,2),"*",20)=RKV Q
 I PRZ="JOMNS" S $P(@GL@(LKH,2),"*",21)=RKV Q
 I PRZ="EMAIL" S $P(@GL@(LKH,2),"*",22)=$$FUNC^%UCASE(RKV) Q
 I PRZ="EMAIL1" S $P(@GL@(LKH,4),"*",4)=$$FUNC^%UCASE(RKV) Q
 I PRZ="CONTACTMAN1" S $P(@GL@(LKH,4),"*",1)=RKV Q
 I PRZ="ROLE1" S $P(@GL@(LKH,4),"*",2)=RKV Q
 I PRZ="IFHBMAIL" S $P(@GL@(LKH,4),"*",5)=RKV Q
 I PRZ="COMP" S $P(@GL@(LKH,2),"*",23)=RKV Q
 I PRZ="PSW" S $P(@GL@(LKH,3),"*",3)=RKV Q
 I PRZ="HBNOW" S $P(@GL@(LKH,3),"*",5)=RKV Q
 I PRZ="ROLE" S $P(@GL@(LKH,3),"*",6)=RKV Q
 I PRZ="DEP" S $P(@GL@(LKH,3),"*",7)=RKV Q
 I PRZ="DMSHNIS" S $P(@GL@(LKH,3),"*",9)=RKV Q
 I PRZ="ORDLIST" S $P(@GL@(LKH,3),"*",10)=RKV Q
 I PRZ="ORDCONT" S $P(@GL@(LKH,3),"*",11)=RKV Q
 I PRZ="BIGTM" S $P(@GL@(LKH,3),"*",12)=RKV Q
 I PRZ="CHKTZ" S $P(@GL@(LKH,3),"*",13)=RKV Q
 I PRZ="TMBLIMH" S $P(@GL@(LKH,3),"*",14)=RKV Q
 I PRZ="PRIVATE" S $P(@GL@(LKH,4),"*",6)=RKV Q
 I PRZ="CAREMOTE" S $P(@GL@(LKH,4),"*",7)=RKV Q
 Q
 ;
PUT2(LKH,PRZ,GL) ;
 I PRZ["=" N PRZ1,PRZ2,I S PRZ1=PRZ F I=1:1:$L(PRZ1,"<>") D
 .S PRZ2=$P(PRZ1,"<>",I),PRZ=$P(PRZ2,"="),RKV=$P(PRZ2,"=",2,20) I PRZ'?.P D PUT1
 Q
 ;
SF(FILE,STRING,SSS,NRFR) ;--- INPUT: FILE,STRING,RZD
 ;---- OUTPUT:  S FILEi
 N IN,IN1,I,JJ
 Q:STRING=""
 Q:'$D(@(FILE_"(STRING)"))  I SSS'="" D
 .D KF(FILE,STRING,SSS,NRFR)
 .F I=1:1:$L(SSS," ") S IN=$P(SSS," ",I) I IN'="" D
 ..S IN1="" F JJ=1:1:$L(IN) S IN1=$E(IN,JJ)_IN1
 ..S @(FILE_"i"_NRFR_"(IN1,STRING)")=""
 Q
KF(FILE,STRING,RFRS,NRFR) ;
 ;--- INPUT: FILE,STRING,RZD
 ;---- OUTPUT:  K FILEi
 N IN,IN1,I,JJ Q:STRING=""
 F I=1:1:$L(RFRS," ") S IN=$P(RFRS," ",I) I IN'="" D
 .S IN1="" F JJ=1:1:$L(IN) S IN1=$E(IN,JJ)_IN1
 .Q:IN1=""  K @(FILE_"i"_NRFR_"(IN1,STRING)")
 ;K STRINGOLD
 Q
 ;
LKHT(TEL,LKH) ;
 Q:$G(TEL)=""
 N TEL1 S TEL1=$TR(TEL,"-","") Q:TEL1=""
 S @$$^W4GL("KLLKTH")@(TEL1,LKH)=""
 Q
 ;
GL ;
 D GL^W3L
 Q
 ;
ITRAYOM(LK,DT)
 I $G(LK)=""!($G(DT)="") Q ""
 Q +$G(@$$^W4GL("W4ITRAYOM")@(LK,DT))
 ;
TLMTN(NMB) ;
 I $G(NMB)="" Q 0
 N SUGS1 S SUGS1=$$SUGL1(NMB)
 I SUGS1["dpzn",SUGS1["yelz"!(SUGS1["xaey")!(SUGS1["oetew") Q 1
 Q 0
 ;
PROTECT(LKH) ;
 I $G(LKH)="" Q 0
 N LKH1 S LKH1=$$LKH(LKH)
 I LKH1["qeaiq" Q 1
 I LKH1["SODEXO" Q 1
 I LKH1["qia oz" Q 1
 I LKH1["qiapz" Q 1
 Q 0
 ;
MULTYADR(LKH) ; 
 I '$$MULTYADR^W4PRM Q 0
 I $$GETP^%W1PRM("PWRLNKID")'="" Q 0
 N GL,OK D GL S OK=0
 I $D(@GL@(LKH,"A"))>9 D
 .N IND S IND=$O(@GL@(LKH,"A","")) Q:IND=""
 .I $O(@GL@(LKH,"A",IND))'="" S OK=1 Q
 .N CITY,STREET,HOME,FLAT
 .D PRS^%L1FRM(IND,"CITY\STREET\HOME\FLAT","\")
 .I $$SP(CITY)'=$$SP($$IR^W4L(LKH)) S OK=1 Q
 .I $$SP(STREET)'=$$SP($$KTV^W4L(LKH)) S OK=1 Q
 .I $$SP(HOME)'=$$SP($$BAIT^W4L(LKH)) S OK=1 Q
 .I $$SP(FLAT)'=$$SP($$DIRA^W4L(LKH)) S OK=1 Q
 Q OK 
 ;
SP(TX) ; 
 Q $$SPA^%L1FRM(TX) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
