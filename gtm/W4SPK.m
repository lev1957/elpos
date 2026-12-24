W4SPK ; [ 04.03.24 11:15 ] [ 04.04.23 17:45 ] [ 28.01.19 15:24 ] 
 ;
NAME(SPK,GL) ;
 I $G(SPK)="" Q ""
 I $G(SPK)="-" Q ""
 D GL
 I '($$D(SPK,GL)#2) S SPK=$TR(SPK,"-","")
 I '($$D(SPK,GL)#2) Q ""
 Q $P(@GL@(SPK),"*")
 ;
D(SPK,GL) I $G(SPK)="" Q 0
 D GL
 Q $D(@GL@(SPK))
 ;
D1(SPK,GL) I $G(SPK)="" Q 0
 D GL
 Q $D(@GL@(SPK,1))
 ;
D2(SPK,GL) I $G(SPK)="" Q 0
 D GL
 Q $D(@GL@(SPK,2))
 ;
D3(SPK,GL) I $G(SPK)="" Q 0
 D GL
 Q $D(@GL@(SPK,3))
 ;
DC(SPK,GL) ;
 S GL=$G(GL)
 ;;I $$D(SPK,GL),$$D1(SPK,GL),$$D2(SPK,GL) Q 1
 I $$D(SPK,GL) Q 1
 Q 0
 ;
KTV(SPK,GL) ;
 I $G(SPK)="" Q ""
 D GL
 I '($$D1(SPK,GL)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(SPK,1),"*",5))
 ;
KTV1(SPK,GL) D GL N KTV S KTV=$$KTV(SPK,GL)
 I $$DIRA(SPK,GL),$$BAIT(SPK,GL) S KTV=$$BAIT(SPK,GL)_"/"_$$DIRA(SPK,GL)_" "_KTV G KTV11
 I $$BAIT(SPK,GL) S KTV=$$BAIT(SPK,GL)_" "_KTV
KTV11 ;
 I $L($$IR(SPK,GL)) S KTV=$$IR(SPK,GL)_","_KTV
 Q $$SPA^%L1FRM(KTV)
 ;
KTV2(SPK,GL) ;
 N KTV D GL
 I $G(SPK)="" Q ""
 I '($$D1(SPK,GL)#2) Q ""
 S KTV=$$KTV(SPK,GL)
 I $$DIRA(SPK,GL),$$BAIT(SPK,GL) S KTV=$$BAIT(SPK,GL)_"/"_$$DIRA(SPK,GL)_" "_KTV Q KTV
 I $$BAIT(SPK,GL) S KTV=$$BAIT_" "_KTV
 Q KTV
 ;
KTVM(SPK,GL) ;
 N KTV D GL
 S KTV=$$KTV2(SPK,GL) I KTV="" Q ""
KTVM1 I $$KOMA(SPK,GL) S KTV=$$KOMA(SPK,GL)_" "_$$TV^%W1DICT($$^%W1LNG,"FLOOR")_" "_KTV
 I $L($$CITY(SPK,GL)) S KTV=$$CITY(SPK,GL)_" , "_KTV
 Q $$SPA^%L1FRM(KTV)
 ;
KTVMM(SPK,GL) ;
 N KTV D GL S KTV=$$KTVM(SPK,GL) Q:KTV?.P $$MIKUD(SPK,GL)
 I $$MIKUD(SPK,GL) S KTV=$$MIKUD(SPK,GL)_" , "_KTV
 Q $$SPA^%L1FRM(KTV)
 ;
ITRA(SPK,GL) ;
 I $G(SPK)="" Q ""
 D GL
 I '($$D2(SPK,GL)#2) Q ""
 Q $P(@GL@(SPK,2),"*",4)
 ;
SETITRA(SPK,SUM) ;
 I $G(SPK)="" Q
 N GL D GL
 I '($$D2(SPK,GL)#2) Q
 S $P(@GL@(SPK,2),"*",4)=$P($G(@GL@(SPK,2)),"*",4)+SUM
 Q
 ;
SHOTEF(SPK,GL) ;
 I $G(SPK)="" Q ""
 D GL
 I '($$D2(SPK,GL)#2) Q ""
 Q $P(@GL@(SPK,2),"*",14)
 ;
CONTACTMAN(SPK,GL) ;
 I $G(SPK)="" Q ""
 D GL
 I '($$D2(SPK,GL)#2) Q ""
 Q $P(@GL@(SPK,1),"*",21)
 ;
ROLE(SPK,GL) ;
 I $G(SPK)="" Q ""
 D GL
 I '($$D2(SPK,GL)#2) Q ""
 Q $P($G(@GL@(SPK,3)),"*",6)
 ;
EMAIL(SPK,GL) ;
 I $G(SPK)="" Q ""
 ;;I $L(SPK)<4 Q ""
 D GL
 I '($$D2(SPK,GL)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(SPK,2),"*",22))
 ;
MAM(SPK,DT,GL) Q $$MAM^W4L(SPK,DT,GL)
MAMD(DT) Q $$MAMD^W4L(DT) ;
MAM2(DT) Q $$MAM2^W4L(DT)
 ;
NOMAM(SPK,GL) ;
 I '$G(@$$^W4GL("P1PRM")@("MAM")) Q 1
 I $G(SPK)="" Q ""
 ;;I $L(SPK)<4 Q 0
 D GL
 Q $$IR(SPK,GL)["zli`"
 ;
MAZAV(SPK,GL) ;
 I $G(SPK)="" Q ""
 D GL
 I '($$D2(SPK,GL)#2) Q ""
 I $P(@GL@(SPK,2),"*",18)="d" Q 0.5
 I +$P(@GL@(SPK,2),"*",18)=0.5 Q 0.5
 I $P(@GL@(SPK,2),"*",18)="q" Q 0
 I $P(@GL@(SPK,2),"*",18)=0 Q 0
 Q 1
 ;
PELE(SPK,GL) ;
 I $G(SPK)="" Q ""
 D GL
 I '($$D2(SPK,GL)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(SPK,2),"*",19))
 ;
DATPTH(SPK,GL) ;
 I $G(SPK)="" Q ""
 D GL
 I '($$D2(SPK,GL)#2) Q ""
 Q $P(@GL@(SPK,2),"*",13)
 ;
HESB(SPK,GL) Q:$G(SPK)="" ""
 D GL
 I '($$D1(SPK,GL)#2) Q ""
 Q $P(@GL@(SPK,1),"*",1)
 ;
TZ(SPK,GL) Q:$G(SPK)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(SPK,1)),"*",2))
 ;
BAIT(SPK,GL) Q:$G(SPK)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(SPK,1)),"*",3))
 ;
DIRA(SPK,GL) Q:$G(SPK)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(SPK,1)),"*",6))
 ;
KOMA(SPK,GL) Q:$G(SPK)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(SPK,1)),"*",4))
 ;
TEL(SPK,GL) ;
 Q $$TELB(SPK,$G(GL))
 ;
TELB(SPK,GL) Q:$G(SPK)="" ""
 D GL
 Q $$SPA^%L1FRM($S($P($G(@GL@(SPK,1)),"*",7):$P($G(@GL@(SPK,1)),"*",7),$$TELA(SPK,GL):$$TELA(SPK,GL),1:$$PELE(SPK,GL)))
 ;
TELA(SPK,GL) Q:$G(SPK)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(SPK,1)),"*",8))
 ;
SHLUHA(SPK,GL) Q:$G(SPK)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(SPK,1)),"*",22))
 ;
FAX(SPK,GL) Q:$G(SPK)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(SPK,1)),"*",15))
 ;
AHNIKMAS(SPK,GL) Q:$G(SPK)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(SPK,1)),"*",18))
 ;
NIKMASAD(SPK,GL) Q:$G(SPK)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(SPK,1)),"*",19))
 ;
CNISA(SPK,GL) Q:$G(SPK)="" ""
 D GL
 Q $P($G(@GL@(SPK,1)),"*",9)
 ;
CMNT(SPK,GL) Q:$G(SPK)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(SPK,1)),"*",10))
 ;
IR(SPK,GL) Q:$G(SPK)="" ""  N IR
 D GL
 S IR=$$CITY(SPK,GL)
 S:IR="" IR=$G(@$$^W4GL("P1PRM")@("IR"))
 Q $$SPA^%L1FRM(IR)
 ;
CITY(SPK,GL) Q:$G(SPK)="" ""  N CITY
 D GL
 S CITY=$P($G(@GL@(SPK,1)),"*",13)
 Q $$SPA^%L1FRM(CITY)
 ;
MIKUD(SPK,GL) Q:$G(SPK)="" ""
 D GL
 Q $$SPA^%L1FRM($P($G(@GL@(SPK,1)),"*",14))
 ;
SUGS(SPK,GL) Q:$G(SPK)="" ""
 D GL
 I '($$D2(SPK,GL)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(SPK,2),"*",5))
 ;
SUGS1(SPK,GL) Q:$G(SPK)="" ""
 D GL
 I SPK>$$FIRST Q:'$$SUGS(SPK,GL) ""  Q $G(@$$^W4GL("W4SUGS")@(+$$SUGS(SPK,GL)))
 Q:'$$SUGS(SPK,GL) ""
 Q $G(@$$^W4GL("SUGS")@(+$$SUGS(SPK,GL)))
 ;
PUT(SPK,RKV,PRZ,GL) ;
 S RKV=$TR(RKV,"*\","X/")
PUT1 D GL
 I PRZ="NAME" S @GL@(SPK)=RKV Q
 I PRZ="HESB" S $P(@GL@(SPK,1),"*",1)=RKV Q
 I PRZ="TZ" S $P(@GL@(SPK,1),"*",2)=RKV Q
 I PRZ="BAIT" S $P(@GL@(SPK,1),"*",3)=RKV Q
 I PRZ="KOMA" S $P(@GL@(SPK,1),"*",4)=RKV Q
 I PRZ="KTV" S $P(@GL@(SPK,1),"*",5)=RKV Q
 I PRZ="DIRA" S $P(@GL@(SPK,1),"*",6)=RKV Q
 I PRZ="TELB" S $P(@GL@(SPK,1),"*",7)=RKV Q
 I PRZ="TELA" S $P(@GL@(SPK,1),"*",8)=RKV Q
 I PRZ="CNISA" S $P(@GL@(SPK,1),"*",9)=RKV Q
 I PRZ="CMNT" S $P(@GL@(SPK,1),"*",10)=RKV Q
 I PRZ="IR" S $P(@GL@(SPK,1),"*",13)=RKV Q
 I PRZ="MIKUD" S $P(@GL@(SPK,1),"*",14)=RKV Q
 I PRZ="FAX" S $P(@GL@(SPK,1),"*",15)=RKV Q
 I PRZ="AHNIKMAS" S $P(@GL@(SPK,1),"*",18)=RKV Q
 I PRZ="NIKMASAD" S $P(@GL@(SPK,1),"*",19)=RKV Q
 I PRZ="CONTACTMAN" S $P(@GL@(SPK,1),"*",21)=RKV Q
 I PRZ="SHLUHA" S $P(@GL@(SPK,1),"*",22)=RKV Q
 I PRZ="SUGS" S $P(@GL@(SPK,2),"*",5)=RKV Q
 I PRZ="DATPTH" S $P(@GL@(SPK,2),"*",13)=RKV Q
 I PRZ="SHOTEF" S $P(@GL@(SPK,2),"*",14)=RKV Q
 I PRZ="MAZAV" S $P(@GL@(SPK,2),"*",18)=RKV Q
 I PRZ="PELE" S $P(@GL@(SPK,2),"*",19)=RKV Q
 I PRZ="EMAIL" S $P(@GL@(SPK,2),"*",22)=$$FUNC^%UCASE(RKV) Q
 I PRZ="ROLE" S $P(@GL@(SPK,3),"*",6)=RKV Q
 Q
 ;
PUT2(SPK,PRZ,GL) ;
 I PRZ["=" N PRZ1,PRZ2,I S PRZ1=PRZ F I=1:1:$L(PRZ1,"<>") D
 .S PRZ2=$P(PRZ1,"<>",I),PRZ=$P(PRZ2,"="),RKV=$P(PRZ2,"=",2) I PRZ'?.P D PUT1
 Q
GL ;
 I $G(GL)'="" Q
 S GL=$$^W4GL("W4SPK")
 Q
 ;
TIKITRA(SPK) ;
 N ITRA S ITRA=+$$COMPITRA(SPK)
 ;
 D GL
 I '($$D2(SPK,GL)#2) Q
 S $P(@GL@(SPK,2),"*",4)=ITRA
 Q
 ;
COMPITRA(SPK) ;
 I $G(SPK)="" Q ""
 N W4INP
 S W4INP=$$^W4GL("W4INP")
 N A,N,VD,PY,J,HOV,ZIC,H
 S (HOV,ZIC)=0
 S VD="" F  S VD=$O(@W4INP@(SPK,VD)) Q:VD=""  D
 .I VD'="IHB",VD'="IHBZ",VD'="ITZ" Q
 .S N="" F   S N=$O(@W4INP@(SPK,VD,N)) Q:N=""  D
 ..S A=$G(^(N))
 ..S H=$P(A,"\",6)
 ..I VD="IHBZ"!(VD="ITZ") S H=-H
 ..S HOV=HOV+H
 ..S PY=$P(A,"\",19),ZIC=ZIC+PY
 ..;;F J=1:1:$L(PY,",") S ZIC=ZIC+$P(PY,",",J)
 Q $J(HOV-ZIC,2,2)_"\"_$J(HOV,2,2)_"\"_$J(ZIC,2,2)
 ;
FIRST(STAM) ;
 I $G(@$$^W4PRM@("SPK4DG")) Q 999
 Q ""
 
 
 
 
 
 
 
 
