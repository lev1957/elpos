W4BDKPAR(PAR,KAM) ; [ 19.01.23 19:12 ] [ 01.04.21 11:22 ] [ 09.12.20 08:13 ] 
 Q:'$D(PAR)  Q:PAR=""
 N MYDVN S MYDVN=$$^W4MYDVN
 I '$D(@$$^W4GL("PAR")@(PAR)) S %SC("ER")=1 Q
 I $$NL^W4PRTVW(PAR),KAM>0 D PRTNO(PAR) D RESTKOT Q
 N SUG S SUG=$$SUG^W4P(PAR)
 I $D(@$$^W4GL("P1PARPOS")@(PAR)),MYDVN,"\"_@$$^W4GL("P1PARPOS")@(PAR)_"\"'[("\"_MYDVN_"\") S %MSG=" zxg` dcnrl crein "_PAR_" hixt " G EBDKP
 I $$NOMSL^W4THUM(PAR),$$^W4MSL($G(NMB)) S %MSG=" dcrqnl crein "_PAR_" hixt " G EBDKP
 I $$NOMSD^W4THUM(PAR),'$$^W4MSL($G(NMB)) S %MSG=" migelynl crein "_PAR_" hixt " G EBDKP
 I $D(@$$GLTHUM@^W4THUM@(PAR)) G BDTAW
 I $D(@$$^W4GL("P1PARMSL"))>9,$G(NMB),$$^W4MSL(NMB),SUG,'$D(@$$^W4GL("P1PARMSL")@(SUG)) S %MSG=" dcrqnl crein "_PAR_" hixt " G EBDKP
 I $D(@$$^W4GL("P1PARMSL"))>9,$G(NMB),'$$^W4MSL(NMB),SUG,$D(@$$^W4GL("P1PARMSL")@(SUG)) S %MSG=" migelynl crein "_PAR_" hixt " G EBDKP
BDTAW I $D(@$$^W4GL("P1PARTAW"))>9,$G(NMB),'$$^W4MSL(NMB),SUG,'$G(@$$^W4PRM@("TAWKVZ")),$$^W4DLPK(NMB),'$D(@$$^W4GL("P1PARTAW")@(SUG)),$G(@$$^W4PRM@("ONLY")) D  G EBDKP
 .S %MSG=$S($D(@$$^W4GL("P1PARMSL")@(SUG)):" migelynl ",1:" libx ogleyl ")_" wx crein "_PAR_" hixt "
 I $D(@$$^W4GL("P1PARTAW"))>9,$G(NMB),'$$^W4MSL(NMB),SUG,'$G(@$$^W4PRM@("TAWKVZ")),'$$^W4DLPK(NMB),$D(@$$^W4GL("P1PARTAW")@(SUG)) S %MSG=" xidn ogleyl wx crein "_PAR_" hixt " G EBDKP
 I $D(@$$^W4GL("P1PARTAW"))>9,$G(NMB),'$$^W4MSL(NMB),SUG,$G(@$$^W4PRM@("TAWKVZ")),$$TAW^W4DLPK(NMB),'$D(@$$^W4GL("P1PARTAW")@(SUG)),$G(@$$^W4PRM@("ONLY")) D  G EBDKP
 .S %MSG=$S($D(@$$^W4GL("P1PARMSL")@(SUG)):" migelynl ",1:" libx ogleyl ")_" wx crein "_PAR_" hixt "
 I $D(@$$^W4GL("P1PARTAW"))>9,$G(NMB),'$$^W4MSL(NMB),SUG,$G(@$$^W4PRM@("TAWKVZ")),'$$TAW^W4DLPK(NMB),$D(@$$^W4GL("P1PARTAW")@(SUG)) S %MSG=" xidn ogleyl wx crein "_PAR_" hixt " G EBDKP
 N OKNL S OKNL=$$BDKNL(PAR) I OKNL,KAM>0 S %MSG=" ( "_OKNL_" dlah ) dry itl lerp "_PAR_" hixt " G EBDKP
 K PRSIS
 I $D(@$$^W4GL("P1EZRI")@(PAR))!$D(@$$^W4GL("P1EZ")@(PAR))!$D(@$$^W4GL("P1EZK")@(PAR))!$D(@$$^W4GL("P1SETAI")@(PAR))!$D(@$$^W4GL("P1EZAI")@(PAR))!$D(@$$^W4GL("P1EZTI")@(PAR)),'$$MH^W4P(PAR),'$G(@$$^W4PRM@("MH0")),'$$SUGOTH^W4L(NMB)
 .S PRSIS="" S %MSG="SIS2" Q
 I $D(@$$^W4GL("P1SETPI")@(PAR)),$G(@$$^W4PRM@("NOSETP")) D  G EBDKP
 .S %MSG=$O(@$$^W4GL("P1SETPI")@(PAR,""))_" 'qn dxiknl mihixt hq jxc wx xeknl ozip df hixt "
 I $D(@$$^W4GL("P1TFR"))=11,$G(@$$^W4GL("P1TFR")),'$D(@$$^W4GL("P1TFRI")@(PAR)),('$D(@$$^W4GL("P1EZ")@(PAR))&'$D(@$$^W4GL("P1EZK")@(PAR)))!$G(@$$^W4PRM@("TSFTFR")) D  Q
 .S %MSG="<ENTER>. hixtza `vnp `l hixt " S %SC("ER")=1
 I $G(@$$^W4GL("PL")@("NAME"))'="ZADA",$D(@$$^W4GL("P1TFRM")@(MYDVN))=11,$G(@$$^W4GL("P1TFRM")@(MYDVN)),'$D(@$$^W4GL("P1TFRIM")@(MYDVN,PAR)),'$D(@$$^W4GL("P1EZ")@(PAR)),'$D(@$$^W4GL("P1EZK")@(PAR)) D  Q
 .S %MSG="<ENTER>. hixtza `vnp `l hixt " S %SC("ER")=1
 I $D(@$$^W4GL("P1EZA")@(PAR)),$$MANA^W4PRM S $P(%MBG("OU"),"\",8)=1
 D PRTEND(PAR,KAM) I $G(%SC("ST"))=1!$D(%SC("ER")) Q
TSTP N KUP S KUP=$$PRINTIG^W3PRMDP(PAR) Q:KUP["L"
 I KUP'?1N.N.E,$E(KUP)'="L",$E(KUP)'="C",HZSCR'="P1HZTA",HZSCR'="P1HZT1" D ERMDP^W4HZMPC(PAR) S %SC("ST")=1.1 Q
 I KUP?1"0".E,PAR,PAR'=$G(@$$^W4PRM@("SHEMZ")) D  Q
 .Q:KUP'=0
 .S HRP="" I '$$NOLELO^W4PRM S HRP=" ! dqtcd `ll"
 .I $L($G(HZM)),$D(@$$^W4THZ@("SHEMZ")) S HRP=HRP_^("SHEMZ")
 I PAR,PAR=$G(@$$^W4PRM@("SHEMZ")) Q
 I KUP D ^W4MDP(KUP)
 I '$D(%MDP)!'$G(PRINT),$E(KUP)'="L",$E(KUP)'="C",HZSCR'="P1HZTA",HZSCR'="P1T1" D ERMDP^W4HZMPC(PAR) S %SC("ST")=1.1 Q
 I $G(HRP)="" D
 .I $$SHEM^W4P(PAR)["FIRE" S HRP=$$T^%L1TIME($P($H,",",2)) Q
 .I $$SHEM^W4P(PAR)["UP!" S HRP=$$T^%L1TIME($P($H,",",2)) Q
 .I $$SHEM^W4P(PAR)["CLOSED!" S HRP=$$T^%L1TIME($P($H,",",2)) Q
 .I $$SHEM^W4P(PAR)["DOWN!" S HRP=$$T^%L1TIME($P($H,",",2)) Q
 .I $$TAW^W4DLPK(NMB),'$G(@$$^W4PRM@("TAWHZ")),'$$NOLELO^W4PRM S HRP="! dqtcd `ll" Q
 .Q:$$D^W4EZH(PAR)
 .I $$TAW^W4DLPK(NMB),'$G(@$$^W4PRM@("TAWHRKOT")) S HRP=$G(@$$^W4PRM@("TAWHR"),"TAKE AWAY") Q  ;"TAKE AWAY"
 .S HRP=$$HRA^W4P(PAR) Q
 I $G(@$$^W4GL("PL")@("USER"))="MAFINS",$$MANA^W4PRM D
 .N M1,M2,I S M1="1,2,3,4,5,6,7,8,9,10"
 .S M2="-I-,-II-,-III-,-IV-,-V-,-VI-,-VII-,-VIII-,-IX-,-X-"
 .F I=1:1:$L(M1,",") I $$DEP^W4P(PAR)=$P(M1,",",I),$G(HRP)'[$P(M2,",",I) S HRP=$G(HRP)_$P(M2,",",I) Q
 Q
EBDKP ;
 D V^%L1GET S %SC("ER")=1 D RESTKOT
 Q
BDKNL(PAR) N OKNL S OKNL=0 ;; I $D(@$$^W4GL("PARNL")) D
 .N N,MES,ADS,MH,ZM,TM,DAY,MEJ,ADJ,MET,ADT,A,D
 .S ZM=$P($H,",",2)\60 D ^W4IN
 .S DAY=$$^%L1DC(P1DZ,8),OKNL=0
 .S N="" F  S N=$O(@$$^W4GL("PARNL")@(N)) Q:N=""  S A=$G(^(N))  I $D(@$$^W4GL("PARNL")@(N,PAR)) D  Q:OKNL
 ..D PRS^%L1FRM(A,"MET\ADT\MEJ\ADJ","\")
 ..I DAY<MEJ!(DAY>ADJ) Q
 ..S MES=MET*60+$P(MET,":",2),ADS=ADT*60+$P(ADT,":",2)
 ..I ADS<MES S ADS=ADS+(24*60)
 ..I ZM<(6*60) S ZM=ZM+(24*60)
 ..I ZM'<MES,ZM'>ADS S OKNL=N Q
 Q OKNL
PRTNO(PAR) ;
 Q
PRTEND(PAR,KAM) ;
 S %MSG=""
 Q:'KAM
 I '$D(P1DZ) D ^W4IN
 I KAM<-$G(@$$^W4PRM@("KOLMAX"),99)!(KAM>$G(@$$^W4PRM@("KOLMAX"),99)),PAR'=0 S %MSG=" ! icn dlecb zenk "  S %SC("ER")=1 Q
 N A0,A,A1,A2,%TO,%ZMSL,%OLDTO,TSHL,SOAD
 S A2=0
 S A0="" I $L($G(HZM)),$D(@$$^W4THZ) S A0=^(HZM)
 S TSHL=$$TSHL^W3HZMSTP(JB),SOAD=$$SOAD^W3HZMST(JB) S:'SOAD SOAD=1
 I $G(@$$^W4GL("ENDSET")@(PAR)) S A2=$$SUMP2(PAR,0) D PRTEND2 Q:$D(%SC("ST"))
 I $G(@$$^W4GL("PRTEND")@(P1DZ,PAR))'?1N.N,'$D(@$$^W4GL("PRTMBS")@(PAR)),'$D(@$$^W4GL("PRTMBH")@(PAR)) Q
 S A1=$$SUMP(PAR,1)
PRTEND1 I (A1+KAM)>1&(TSHL>0)!(A1+KAM<-1&(TSHL<0)),$D(@$$^W4GL("PRTMBH")@(PAR)) S %MSG=" `nqiq yiwdl yi xey`l ! dpnfda mrt wx oinfdl xzen df hixt " S %SC("ER")=1 D RESTKOT Q
 I (A1+KAM)>SOAD&(SOAD>0)!(A1+KAM<SOAD&(SOAD<0)),$D(@$$^W4GL("PRTMBS")@(PAR)) S %MSG=" `nqiq yiwdl yi xey`l ! dpnfda creq lkl mrt wx oinfdl xzen df hixt " S %SC("ER")=1 D RESTKOT Q
 Q:$G(@$$^W4GL("PRTEND")@(P1DZ,PAR))'?1N.N  Q:KAM<0  S A=^(PAR),A1=$$SUMP(PAR,0)
 I KAM+A1>A D  D RESTKOT S %SC("ST")=1 Q
 .I A-A1>0 S %MSG=" zepn wx "_(A-A1)_" wx ex`yp : "_$$SHEM^W4P(PAR)_" "_PAR Q
 .S %MSG=" ! zepn ex`yp `l - "_$$SHEM^W4P(PAR)_" "_PAR Q
 Q
PRTEND2 Q:KAM<0  S A=$G(@$$^W4GL("PRTEND")@(P1DZ,"S"_^ENDSET(PAR))) Q:A'?1N.N
 I KAM+A2>A D  S %SC("ST")=1 Q
 .I A-A2>0 S %MSG=" zepn wx "_(A-A2)_" wx ex`yp " Q
 .S %MSG=" ! zepn ex`yp `l " Q
 Q
RESTKOT ;
 Q
SUMP(PAR,PR) ;
 ;--- HISHUV LELO SHURA NOHAHIT
 ;-- PR=1 - KOL HA PRITIM B HAZMANA
 ;-- PR=0 - RAK PRITIM HADASHIM
 N I S SUMP=0 F I=1:1 Q:'$D(@$$^W4THZ1@(I))  S:I'=SH&($P(^(I),"\")=PAR)&(PR!(^(I)'["\@@")) SUMP=SUMP+$P(@$$^W4THZ1@(I),"\",5) D
 .N N S N="" F  S N=$O(@$$^W4THZ1@(I,N)) Q:N=""  D
 ..I 'PR,^(N)["\@@" Q
 ..I N=PAR S SUMP=SUMP+$P(^(N),"\",3) Q
 ..I $P(N,"-",3)=PAR S SUMP=SUMP+$P(^(N),"\",2)
 Q SUMP
SUMP2(PAR,PR) ;
 ;--- HISHUV LELO SHURA NOHAHIT
 ;-- PR=1 - KOL HA PRITIM B HAZMANA
 ;-- PR=0 - RAK PRITIM HADASHIM
 N I,SUMP,PARI S SUMP=0 F I=1:1 Q:'$D(@$$^W4THZ1@(I))  D
 .S PARI=$P($G(^(I)),"\") Q:PARI=""  S PARS=$G(^ENDSET(PARI))
 .I I'=SH,PARS,PARS=$G(^ENDSET(PAR)),PR!(@$$^W4THZ1@(I)'["\@@") S SUMP=SUMP+$P(@$$^W4THZ1@(I),"\",5)
 .N N S N="" F  S N=$O(@$$^W4THZ1@(I,N)) Q:N=""  D
 ..I 'PR,^(N)["\@@" Q
 ..I $G(^ENDSET(N))=$G(^ENDSET(PAR)) S SUMP=SUMP+$P(@$$^W4THZ1@(I,N),"\",3) Q
 ..I $P(N,"-",3),$G(^ENDSET($P(N,"-",3)))=$G(^ENDSET(PAR)) S SUMP=SUMP+$P(@$$^W4THZ1@(I,N),"\",2)
 Q SUMP
 
 
 
 
 
 
 
 
 
 
 
 
 
 
