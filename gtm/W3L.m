W3L ; [ 11.07.23 12:12 ] [ 02.08.21 13:24 ] [ 09.02.21 11:05 ] 
SHIVUK(LKH) Q 0
LKH(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D(LKH,GL)#2) Q ""
 Q $P(@GL@(LKH),"*")
 ;
PRATI(LKH,GL)
 N NAME S NAME=$$SPA^%L1FRM($$LKH(LKH,$G(GL)))
 I $$^%W1DIR="RTL" Q $P(NAME," ",$L(NAME," "))
 Q $P(NAME," ")
 ;
SHORT(LKH,GL)
 S GL=$G(GL)
 N NAME S NAME=$$SPA^%L1FRM($$LKH(LKH,GL))
 N LAST S LAST=$P(NAME," ",$S($$^%W1DIR="RTL":1,1:$L(NAME," ")))
 Q $S($$^%W1DIR="RTL":$E(LAST,$L(LAST)),1:$E(LAST))_" "_$$PRATI(LKH,GL)
 ;
D(LKH,GL) I $G(LKH)="" Q 0
 D GL
 Q $D(@GL@(LKH))
D1(LKH,GL) I $G(LKH)="" Q 0
 D GL
 Q $D(@GL@(LKH,1))
D2(LKH,GL) I $G(LKH)="" Q 0
 D GL
 Q $D(@GL@(LKH,2))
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
 I $$DIRA(LKH,GL),$$BAIT(LKH,GL) S KTV=$$BAIT(LKH,GL)_"/"_$$DIRA(LKH,GL)_" "_KTV G KTVM1
 I $$BAIT(LKH,GL) S KTV=$$BAIT(LKH,GL)_" "_KTV
KTVM1 I $$KOMA(LKH,GL) S KTV=$$KOMA(LKH,GL)_" dnew "_KTV
 I $L($$IR(LKH,GL)) S KTV=$$IR(LKH,GL)_","_KTV
 Q $$SPA^%L1FRM(KTV)
 ;
KTVMM(LKH,GL) ;
 N KTV D GL S KTV=$$KTVM(LKH,GL) Q:KTV?.P $$MIKUD(LKH,GL)
 I $$MIKUD(LKH,GL) S KTV=$$MIKUD(LKH,GL)_" "_KTV
 Q $$SPA^%L1FRM(KTV)
 ;
ITRA(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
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
 I $P(@GL@(LKH,2),"*",1)="l"!($P(@GL@(LKH,2),"*",1)=0) Q 0
 Q 1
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
 Q $$SPA^%L1FRM($P(@GL@(LKH,2),"*",22))
 ;
COMP(LKH,GL) ;
 I $G(LKH)="" Q ""
 I $$^W4MSD(LKH) Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(LKH,2),"*",23))
 ;
BAR(LKH,GL) ;
 I $G(LKH)="" Q ""
 I $L(LKH)>3 Q 0
 D GL
 N SUGL1 S SUGL1=$$SUGL1(LKH,GL)
 Q (SUGL1["xa"!(SUGL1["BAR"))
 ;
MAM(LKH,DT,GL) ;
 I $$NOMAM(LKH,GL) Q 0
 G MAM1
MAMD(DT) ;
MAM1 I '$G(DT) Q @$$^W4GL("P1PRM")@("MAM")
 I DT<$$^%L1DC("15.06.02",3) Q 17
 I DT<$$^%L1DC("01.03.04",3) Q 18
 I DT<$$^%L1DC("01.09.05",3) Q 17
 I DT<$$^%L1DC("01.07.06",3) Q 16.5
 G MAM21
MAM2(DT) ;
MAM21 I $D(@$$^W4GL("P1MAM")@(DT)) Q @$$^W4GL("P1MAM")@(DT)
 I $O(@$$^W4GL("P1MAM")@(DT))'="" Q $G(@$$^W4GL("P1MAM")@($O(@$$^W4GL("P1MAM")@(DT))))
 Q @$$^W4GL("P1PRM")@("MAM")
 ;
NOMAM(LKH,GL) ;
 I '$G(@$$^W4GL("P1PRM")@("MAM")) Q 1
 I $G(LKH)="" Q ""
 I $$^W4MSD(LKH) Q 0
 D GL
 Q $$IR(LKH,GL)["zli`"
 ;
ASM(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 Q ($P(@GL@(LKH,2),"*",12)="k")
 ;
MAZAV(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 I $P(@GL@(LKH,2),"*",18)="d" Q 0.5
 Q $P(@GL@(LKH,2),"*",18)'="q"
 ;
PELE(LKH,GL) ;
 I $G(LKH)="" Q ""
 D GL
 I '($$D2(LKH,GL)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(LKH,2),"*",19))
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
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,1)),"*",6))
 ;
KOMA(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,1)),"*",4))
 ;
TELB(LKH,GL) Q:$G(LKH)="" ""
 Q $$TELB^W4L(LKH,$G(GL))
 ;
 D GL
 Q $$SPA^%L1FRM($S($P($G(@GL@(LKH,1)),"*",7):$P($G(@GL@(LKH,1)),"*",7),1:$$PELE(LKH,GL)))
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
 Q $P($G(@GL@(LKH,1)),"*",9)
 ;
CMNT(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,1)),"*",10))
 ;
AGREE(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $P($G(@GL@(LKH,3)),"*",4)
 ;
IR(LKH,GL) Q:$G(LKH)="" ""  N IR
 D GL
 S IR=$P($G(@GL@(LKH,1)),"*",13)
 S:IR="" IR=$G(@$$^W4GL("P1PRM")@("IR"))
 Q $$SPA^%L1FRM(IR)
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
AH(LKH,GL) Q:$G(LKH)="" ""
 D GL
 D PUT^%W3DEB("AH^P1L","LKH=LKH & GL=GL")
 I $L(LKH)>3,$$SUGL(LKH,GL)?1N.N Q $$HNH(LKH,GL)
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
 Q:$$SUGL(LKH,GL)="" ""
 Q $G(@$$^W4GL("SUGS")@(+$$SUGL(LKH,GL)))
 ;
SUGS(LKH,GL) D GL Q +$$SUGL(LKH,GL)
 ;
SUGOTH(LKH,GL) I $G(LKH)="" Q 0
 I $L(LKH)>3 Q 0
 D GL
 N SUGL1 S SUGL1=$$SUGL1(LKH,GL)
 Q $$^P1OTH(SUGL1)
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
PSW(LKH,GL) Q:$G(LKH)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(LKH,3)),"*",3))
 ;
PUT(LKH,RKV,PRZ,GL) ;
 D GL
 S RKV=$TR(RKV,"*\","X/")
PUT1 D GL I PRZ="LKH" D  Q
 .N FILE,STRING
 .S FILE="^[$$^W3MAIN]LKH",STRING=LKH D KF^%L1SCSV
 .S @GL@(LKH)=RKV S FILE="^[$$^W3MAIN]LKH",STRING=LKH D SF^%L1SCSV
 I PRZ="KTV" S $P(@GL@(LKH,1),"*",5)=RKV D SF("^[$$^W3MAIN]LKH",LKH,RKV,1) Q
 I PRZ="TELB" S $P(@GL@(LKH,1),"*",7)=RKV D LKHT(RKV,LKH) Q
 I PRZ="TELA" S $P(@GL@(LKH,1),"*",8)=RKV D LKHT(RKV,LKH) Q
 I PRZ="KOMA" S $P(@GL@(LKH,1),"*",4)=RKV Q
 I PRZ="DIRA" S $P(@GL@(LKH,1),"*",6)=RKV Q
 I PRZ="BAIT" S $P(@GL@(LKH,1),"*",3)=RKV D SF("^[$$^W3MAIN]LKH",LKH,$$INV^%L1FRM(RKV),1) Q
 I PRZ="CNISA" S $P(@GL@(LKH,1),"*",9)=RKV Q
 I PRZ="CMNT" S $P(@GL@(LKH,1),"*",10)=RKV Q
 I PRZ="IR" S $P(@GL@(LKH,1),"*",13)=RKV Q
 I PRZ="MIKUD" S $P(@GL@(LKH,1),"*",14)=RKV Q
 I PRZ="FAX" S $P(@GL@(LKH,1),"*",15)=RKV D LKHT(RKV,LKH) Q
 I PRZ="DATPTH" S $P(@GL@(LKH,2),"*",13)=RKV Q
 I PRZ="TRHMDL" S $P(@GL@(LKH,2),"*",16)=RKV Q
 I PRZ="ISCR" S $P(@GL@(LKH,2),"*",2)=RKV Q
 I PRZ="ISCH" S $P(@GL@(LKH,2),"*",1)=RKV Q
 I PRZ="GDCR" S $P(@GL@(LKH,2),"*",3)=RKV Q
 I PRZ="PELE" S $P(@GL@(LKH,2),"*",19)=RKV D LKHT(RKV,LKH) Q
 I PRZ="JOMH" S $P(@GL@(LKH,1),"*",17)=RKV Q
 I PRZ="JOMHBZ" S $P(@GL@(LKH,2),"*",20)=RKV Q
 I PRZ="JOMNS" S $P(@GL@(LKH,2),"*",21)=RKV Q
 I PRZ="PSW" S $P(@GL@(LKH,3),"*",3)=RKV Q
 I PRZ="EMAIL" S $P(@GL@(LKH,2),"*",22)=$$FUNC^%UCASE(RKV) Q
 I PRZ="COMP" S $P(@GL@(LKH,2),"*",23)=RKV Q
 I PRZ="AGREE" D  Q
 .I $G(RKV)="k"!($G(RKV)="Y")!($G(RKV)="y") S RKV=1
 .S $P(@GL@(LKH,3),"*",4)=+RKV
 Q
PUT2(LKH,PRZ,GL) ;
 I PRZ["=" N PRZ1,PRZ2,I S PRZ1=PRZ F I=1:1:$L(PRZ1,"<>") D
 .S PRZ2=$P(PRZ1,"<>",I),PRZ=$P(PRZ2,"="),RKV=$P(PRZ2,"=",2) I PRZ'?.P D PUT1
 Q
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
LKHT(TEL,LKH) ;
 Q:$G(TEL)=""
 S @$$^W4GL("KLLKTH")@(TEL,LKH)=""
 Q
 ;
GLA(STAM) ;
 Q $$^W4GL("LKHA")
 ;
GLL(STAM) ;
 N GL
 D GL
 Q GL
 ;
GL ;
 I $G(GL)'="" Q
 I $$ONLINE^W4DLVCSR S GL="^[$$^W3MAIN]LKH" Q
 S GL=$$^W4GL("LKH")
 Q
CHECKCODE(LKH) ;
 I $$D(LKH) Q 1
 I $$D("03"_LKH) Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
