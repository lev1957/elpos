W3R ; PARAMETRIM LAKOHOT (PIZZERIA)                       [ 06.08.25 14:10 ] [ 08.04.24 16:36 ] [ 02.10.23 07:01 ] 
UCI(MSD) ;
 I $$MM^W4PRM Q $$^W3MAIN
 I $G(MSD)="" Q $$^W3MAIN
 Q $$TV^%W1UCI(MSD)
 ;
SHIVUK(LKH) Q 0
MSD(MSD,GL) ;
 I $G(MSD)="" Q ""
 N GL D GL
 Q $$SPA^%L1FRM($P($G(@GL@(MSD)),"~"))
 ;
MSDU(MSD)
 I $G(MSD)="" Q ""
 Q $$H2U^%L1FRM($$MSD(MSD))
 ;
D(MSD) I $G(MSD)="" Q 0
 N GL D GL
 Q $D(@GL@(MSD))
 ;
D1(MSD,GL) I $G(MSD)="" Q 0
 N GL D GL
 Q $D(@GL@(MSD,1))
 ;
D2(MSD,GL) I $G(MSD)="" Q 0
 N GL D GL
 Q $D(@GL@(MSD,2))
 ;
MSDN(MSD,GL) ;
 I $$^W4ELPOS,'$$MSDR^W4PRM,$G(MSD)<2 Q $$NAME^W3MSDG(MSD)
 I $G(MSD)="" Q ""
 N GL D GL
 Q $P($G(@GL@(MSD)),"~")
 ;
STREET(MSD)
 Q $$KTV(MSD)
 ;
KTV(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(MSD,1),"~",1))
 ;
KTV1(MSD) N GL D GL N KTV S KTV=$$KTV(MSD)
 I $$BAIT(MSD) S KTV=$$BAIT(MSD)_" "_KTV
KTV11 ;
 I $L($$IR(MSD)) S KTV=$$IR(MSD)_","_KTV
 Q $$SPA^%L1FRM(KTV)
 ;
EMAIL(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(MSD,1),"~",8))
 ;
SMTP(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $G(^[$$UCI(MSD)]W3PRM("SMTP"))
 ;
USER(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $G(^[$$UCI(MSD)]W3PRM("USER"))
 ;
PSWMAIL(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $G(^[$$UCI(MSD)]W3PRM("PSWMAIL"))
 ;
MAILSERVER(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $G(^[$$UCI(MSD)]W3PRM("MAILSERVER"))
 ;
LOGO(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $G(^[$$UCI(MSD)]W3PRM("LOGO"))
 ;
HDMAIL(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $G(^[$$UCI(MSD)]W3PRM("HDMAIL"))
 ;
SITE(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 N SITE S SITE=$$SPA^%L1FRM($P(@GL@(MSD,1),"~",10))
 ;;N HTTP S HTTP=$P(SITE,"//")
 ;;S SITE="https://"_$P(SITE,"//",2,20)
 Q SITE
 ;
PRICE(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(MSD,1),"~",11))
 ;
GOOGLE(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(MSD,1),"~",15))
 ;
MHMIN(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $J($G(^[$$UCI(MSD)]P1PRM("MSLMHMIN")),2,2)
 ;;Q $$SPA^%L1FRM($P(@GL@(MSD,1),"~",16))
 ;
ENGLISHNAME(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $$SPA^%L1FRM($P($G(@GL@(MSD,1)),"~",13))
 ;
MAZAV(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 I $P($G(@GL@(MSD,1)),"~",14)="d" Q 0.5
 Q $P($G(@GL@(MSD,1)),"~",14)'="q"
 ;
MAP(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 N MAP S MAP=$$SPA^%L1FRM($P(@GL@(MSD,1),"~",17))
 I 'MAP S MAP=1
 Q MAP
 ;
COORD(MSD) ;
 I $$^W4ELPOS,'$$MSDR^W4PRM Q $TR($$CENTER^W4MAPPRM(1),";",",")
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(MSD,1),"~",18))
 ;
PELE(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $$SPA^%L1FRM($P(@GL@(MSD,1),"~",19))
 ;
DATPTH(MSD) ;
 I $G(MSD)="" Q ""
 N GL D GL
 I '($$D1(MSD)#2) Q ""
 Q $P(@GL@(MSD,1),"~",20)
 ;
BAIT(MSD) Q:$G(MSD)="" ""
 N GL D GL
 Q $$SPA^%L1FRM($P($G(@GL@(MSD,1)),"~",21))
 ;
TEL(MSD) Q:$G(MSD)="" ""
 N GL D GL
 Q $$SPA^%L1FRM($P($G(@GL@(MSD,1)),"~",2))
 ;
TELMSD(MSD)
 Q:$G(MSD)="" ""
 N GL D GL
 N TEL1 S TEL1=$$TEL(MSD)
 N TEL2 S TEL2=$$PELE(MSD)
 I TEL1=""&(TEL2="") Q ""
 I TEL1="" Q TEL2
 I TEL2="" Q TEL1
 Q TEL1_"/"_TEL2
 ;
FAX(MSD) Q:$G(MSD)="" ""
 N GL D GL
 Q $$SPA^%L1FRM($P($G(@GL@(MSD,1)),"~",3))
 ;
FAXMSD(MSD) ;
 N GK D GL
 N BR S BR=" <BR> " 
 N ST S ST=$$FAX(MSD)
 S ST=ST_BR_$$EMAIL(MSD)
 N SND S SND=$$SND2MAIL(MSD)
 I SND=0 S ST=ST_BR_$$^%W1DICT("FAX")
 I SND=1 S ST=ST_BR_$$^%W1DICT("EMAIL")
 I SND=2 S ST=ST_BR_$$^%W1DICT("FAXANDMAIL")
 Q ST
 ;
MODEM(MSD) Q:$G(MSD)="" ""
 N GL D GL
 Q $$SPA^%L1FRM($P($G(@GL@(MSD,1)),"~",22))
 ;
DESCR(MSD) Q:$G(MSD)="" ""
 N GL D GL
 Q $$SPA^%L1FRM($G(@GL@(MSD,4)))
 ;
MSG(MSD) Q:$G(MSD)="" ""
 N GL D GL
 Q $$SPA^%L1FRM($G(@GL@(MSD,5)))
 ;
IR(MSD) Q:$G(MSD)="" ""  N IR
 N GL D GL
 S IR=$P($G(@GL@(MSD,1)),"~",24)
 Q $$SPA^%L1FRM(IR)
 ;
MIKUD(MSD) Q:$G(MSD)="" ""
 N GL D GL
 Q $$SPA^%L1FRM($P($G(@GL@(MSD,1)),"~",25))
 ;
AZOR(MSD) Q:$G(MSD)="" ""  N AZOR,KTV,BAIT
 N GL D GL
 S AZOR=$P($G(@GL@(MSD,1)),"~",26)
 Q $$SPA^%L1FRM(AZOR)
 ;
KKIND(MSD) Q:$G(MSD)="" ""
 N GL D GL
 I '($$D2(MSD)#2) Q ""
 N ST S ST=$$SPA^%L1FRM($G(@GL@(MSD,2)))
 Q $P(ST,"~")
 ;
COND(MSD) Q:$G(MSD)="" ""
 N GL D GL
 N ST S ST=$$SPA^%L1FRM($G(@GL@(MSD,2)))
 Q $P(ST,"~",2)
 ;
HACHANA(MSD) Q:$G(MSD)="" ""
 N GL D GL
 N ST S ST=$$SPA^%L1FRM($G(@GL@(MSD,2)))
 Q $P(ST,"~",3)
 ;
ZIC(MSD) Q:$G(MSD)="" ""
 N GL D GL
 N ST S ST=$$SPA^%L1FRM($G(@GL@(MSD,2)))
 Q $P(ST,"~",4)
 ;
FAXCOPY(MSD) Q:$G(MSD)="" ""
 N GL D GL
 N ST S ST=$$SPA^%L1FRM($G(@GL@(MSD,2)))
 Q $P(ST,"~",5)
 ;
AMALA(MSD) Q:$G(MSD)="" ""
 N GL D GL
 N ST S ST=$$SPA^%L1FRM($G(@GL@(MSD,2)))
 Q $P(ST,"~",6)
 ;
AMALACA(MSD) Q:$G(MSD)="" ""
 N GL D GL
 N ST S ST=$$SPA^%L1FRM($G(@GL@(MSD,2)))
 Q $P(ST,"~",7)
 ;
FAXKIND(MSD) Q:$G(MSD)="" ""
 N GL D GL
 N ST S ST=$$SPA^%L1FRM($G(@GL@(MSD,2)))
 Q $P(ST,"~",8)
 ;
MAKOR(MSD) Q:$G(MSD)="" ""
 N GL D GL
 N ST S ST=$$SPA^%L1FRM($G(@GL@(MSD,2)))
 Q $P(ST,"~",9)
 ;
CODUSA(MSD) Q:$G(MSD)="" ""
 N GL D GL
 N ST S ST=$$SPA^%L1FRM($G(@GL@(MSD,1)))
 Q $P(ST,"~",23)
 ;
ARMFAX(MSD) Q:$G(MSD)="" ""
 Q $$FAXKIND(MSD)-1
 ;
KKIND1(MSD) Q:$G(MSD)="" ""
 N GL D GL
 Q:'$$KKIND(MSD) ""  Q $G(@$$^W4GL("KKIND")@(+$$KKIND(MSD)))
 ;
COUNTRY(MSD) Q:$G(MSD)="" ""
 N COUNTRY,OK D
 .N N S OK="" S N="" F  S N=$O(^[$$^W3MAIN]W3MSDR(N)) Q:N=""  D  Q:OK
 ..I $D(^[$$^W3MAIN]W3MSDR(N,MSD)) S COUNTRY=$$COUNTRY^W3MSDR(N) S OK=COUNTRY
 I '$L(OK) Q "IS"
 Q OK
 ;
LNG(MSD) Q:$G(MSD)="" ""
 S CNT=$$COUNTRY(MSD)
 I CNT="" Q $G(%W1LNG,"H")
 N LNG S LNG=$$LNG^W3CNTRY(CNT)
 Q $S(LNG="":"H",1:LNG)
 ;
PSW(MSD) Q:$G(MSD)="" ""
 N GL D GL
 Q $$SPA^%L1FRM($P($G(@GL@(MSD,1)),"~",12))
 ;
KASHER(MSD)
 Q:$G(MSD)="" ""
 N GL D GL
 Q $$SPA^%L1FRM($P($G(@GL@(MSD,1)),"~",27))
 ;
FAXALW(MSD)
 Q:$G(MSD)="" ""
 N GL D GL
 Q +$G(@GL@(MSD,6))
 ;
SND2MAIL(MSD) ;
 I '$$MM^W4PRM Q 0
 Q $$FAXALW(MSD)
 ;
PIC(MSD) ;
 N PATH,PATHL,TYPE,NOPIC
 S PATH=$$WEB^W3MAIN
 S PATHL=$$WEBL^W3MAIN
 S TYPE="jpg"
 ;
 S NOPIC="w3pic."_TYPE
 ;
 S PICNAME="w3pic"_MSD_"."_TYPE
 S FLPIC=PATH_PICNAME
 S FLPICL=PATHL_PICNAME
 I $$^%L1ZOS(10,FLPICL)<0 Q PATH_NOPIC
 Q FLPIC
 ;
DP(MSD,N) Q:$G(MSD)="" ""
 N GL D GL
 N OU S OU=$$SPA^%L1FRM($P($G(@GL@(MSD,1)),"~",N))
 I OU="00:00-00:00" Q ""
 Q OU
DPF(MSD,N) N A S @("A=$$DP"_N_"("_MSD_")")
 Q $$SPA^%L1FRM($P(A,"-"))
DPU(MSD,N) N A S @("A=$$DP"_N_"("_MSD_")")
 Q $$SPA^%L1FRM($P(A,"-",2))
 ;
DP1(MSD) Q $$DP(MSD,4)
DP2(MSD) Q $$DP(MSD,28)
DP3(MSD) Q $$DP(MSD,29)
DP4(MSD) Q $$DP(MSD,30)
DP5(MSD) Q $$DP(MSD,5)
DP6(MSD) Q $$DP(MSD,6)
DP7(MSD) Q $$DP(MSD,7)
 ;
DAY1F(MSD) Q $$DPF(MSD,1)
DAY1U(MSD) Q $$DPU(MSD,1)
DAY2F(MSD) Q $$DPF(MSD,2)
DAY2U(MSD) Q $$DPU(MSD,2)
DAY3F(MSD) Q $$DPF(MSD,3)
DAY3U(MSD) Q $$DPU(MSD,3)
DAY4F(MSD) Q $$DPF(MSD,4)
DAY4U(MSD) Q $$DPU(MSD,4)
DAY5F(MSD) Q $$DPF(MSD,5)
DAY5U(MSD) Q $$DPU(MSD,5)
DAY6F(MSD) Q $$DPF(MSD,6)
DAY6U(MSD) Q $$DPU(MSD,6)
DAY7F(MSD) Q $$DPF(MSD,7)
DAY7U(MSD) Q $$DPU(MSD,7)
 ;
 ;
PUT(MSD,RKV,PRZ) ;
 N GL D GL
 S RKV=$TR(RKV,"*\~","X/-")
 S RKV=$$SPA^%L1FRM(RKV)
 ;
PUT1 N GL D GL I PRZ="MSD" D  Q
 .N FILE,STRING
 .S FILE="^[$$^W3MAIN]W3MSD",STRING=MSD D KF^%L1SCSV
 .S @GL@(MSD)=RKV S FILE="^[$$^W3MAIN]W3MSD",STRING=MSD
 ;
 I PRZ="STREET" S $P(@GL@(MSD,1),"~",1)=RKV Q
 I PRZ="TEL" S $P(@GL@(MSD,1),"~",2)=RKV Q
 I PRZ="FAX" S $P(@GL@(MSD,1),"~",3)=RKV Q
 I PRZ="EMAIL" S $P(@GL@(MSD,1),"~",8)=$$BIG(RKV) Q
 I PRZ="SITE" S $P(@GL@(MSD,1),"~",10)=RKV Q
 I PRZ="PRICE" S $P(@GL@(MSD,1),"~",11)=RKV Q
 I PRZ="PSW" S $P(@GL@(MSD,1),"~",12)=RKV Q
 I PRZ="ENGLISHNAME" S $P(@GL@(MSD,1),"~",13)=$$BIG(RKV) Q
 I PRZ="GOOGLE" S $P(@GL@(MSD,1),"~",15)=RKV Q
 ;;I PRZ="MHMIN" S $P(@GL@(MSD,1),"~",16)=$J(RKV,2,2) Q
 I PRZ="MAP" S $P(@GL@(MSD,1),"~",17)=RKV Q
 I PRZ="COORD",RKV S $P(@GL@(MSD,1),"~",18)=RKV Q
 I PRZ="MHMIN" S @$$^W4PRM@("MSLMHMIN")=$J(RKV,2,2) Q
 I PRZ="PELE" S $P(@GL@(MSD,1),"~",19)=RKV Q
 I PRZ="DATPTH" S $P(@GL@(MSD,1),"~",20)=RKV Q
 I PRZ="BAIT" S $P(@GL@(MSD,1),"~",21)=RKV Q
 I PRZ="IR" S $P(@GL@(MSD,1),"~",24)=RKV Q
 I PRZ="AZOR" S $P(@GL@(MSD,1),"~",26)=RKV Q
 I PRZ="KASHER" S $P(@GL@(MSD,1),"~",27)=RKV Q
 I PRZ="SNDTO" S @GL@(MSD,6)=RKV Q
 ;
 I PRZ="DAY1F" D SETDAY(RKV,4,1)
 I PRZ="DAY1U" D SETDAY(RKV,4,2)
 I PRZ="DAY2F" D SETDAY(RKV,28,1)
 I PRZ="DAY2U" D SETDAY(RKV,28,2)
 I PRZ="DAY3F" D SETDAY(RKV,29,1)
 I PRZ="DAY3U" D SETDAY(RKV,29,2)
 I PRZ="DAY4F" D SETDAY(RKV,30,1)
 I PRZ="DAY4U" D SETDAY(RKV,30,2)
 I PRZ="DAY5F" D SETDAY(RKV,5,1)
 I PRZ="DAY5U" D SETDAY(RKV,5,2)
 I PRZ="DAY6F" D SETDAY(RKV,6,1)
 I PRZ="DAY6U" D SETDAY(RKV,6,2)
 I PRZ="DAY7F" D SETDAY(RKV,7,1)
 I PRZ="DAY7U" D SETDAY(RKV,7,2)
 ;
 I PRZ="KKIND" S $P(@GL@(MSD,2),"~",1)=RKV Q
 I PRZ="COND" S $P(@GL@(MSD,2),"~",2)=RKV Q
 I PRZ="HACHANA" S $P(@GL@(MSD,2),"~",3)=RKV Q
 I PRZ="ZIC" S $P(@GL@(MSD,2),"~",4)=RKV Q
 I PRZ="FAXCOPY" S $P(@GL@(MSD,2),"~",5)=RKV Q
 I PRZ="AMALA" S $P(@GL@(MSD,2),"~",6)=RKV Q
 I PRZ="AMALACA" S $P(@GL@(MSD,2),"~",7)=RKV Q
 I PRZ="FAXKIND" S $P(@GL@(MSD,2),"~",8)=RKV Q
 I PRZ="MAKOR" S $P(@GL@(MSD,2),"~",9)=RKV Q
 I PRZ="CODUSA" S $P(@GL@(MSD,1),"~",23)=RKV Q
 ;
 I PRZ="DESCR" S @GL@(MSD,4)=RKV Q
 I PRZ="FAXALW" S @GL@(MSD,6)=RKV Q
 Q
 ;
 ;
SETDAY(RKV,NOM,FU) ;
 N GL D GL
 N A S A=$P($G(@GL@(MSD,1)),"~",NOM)
 S $P(A,"-",FU)=RKV
 S $P(@GL@(MSD,1),"~",NOM)=A
 Q
 ;
PUT2(MSD,PRZ) ;
 N GL D GL
 I PRZ["=" N PRZ1,PRZ2,I S PRZ1=PRZ F I=1:1:$L(PRZ1,"<>") D
 .S PRZ2=$P(PRZ1,"<>",I),PRZ=$P(PRZ2,"="),RKV=$P(PRZ2,"=",2) I PRZ'?.P D PUT1
 Q
 ;
GL ;
 I $G(GL)="" S GL="^[$$^W3MAIN]W3MSD"
 Q
 ;
BIG(RKV) ;
 I $$^%W1LNG="H" Q $$FUNC^%UCASE(RKV)
 Q RKV
 ;
MRKLST(MSDR) ;
 N SNIF S SNIF="0^"_$$^%W1DICT("CHOICEBRANCH")_"~"
 I $G(MSDR)="" Q ""
 N N S N="" F  S N=$O(^[$$^W3MAIN]W3MSDR(MSDR,N)) Q:N=""  I N D
 .I $D(NOMAIN),N=MSDR,'$$ONESNIF^W4PLGN(MSDR) Q
 .N NM S NM=$$MSDN(N)
 .S SNIF=SNIF_N_"^"_$$H2U^%L1FRM(NM)_"~"
 Q $E(SNIF,1,$L(SNIF)-1)
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
