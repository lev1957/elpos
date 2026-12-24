W4HSBRKZ(GLB,PR) ;; --- GLB -> ^VRM1($J)   [ 19.01.26 05:30 ] [ 18.01.26 19:47 ] [ 10.01.26 20:48 ] 
 ;-- PR="Q" --> LEFI KAMUT
 N (JB,%ARG,%REM,GLB,PR,HZM)
 D ^W4IN
 K @$$^W4MAIN("VRM0"),@$$^W4MAIN("VRM1")
 N PAR,SUG,PAR1,MH,KAM,TSF,SUM,HRP,CA,PARV,AH,NMPAR
 I $G(PR)="Q" G RKZQ
 I $G(PR)="Q1" G RKZQ1
 ;
 F N1=1:1 Q:'$D(@GLB@(N1))  D
 .D G^W4SCV(HZSCR,^(N1))
 .S NMPAR=$P($G(@GLB@(N1)),"\",3)
 .Q:PAR'>0  Q:$D(@$$^W4GL("P1BLRD")@(PAR))
 .S MH=$J(MH,2,2)
 .S PARMH=PAR_"^"_MH
 .
 .I SUM!$$HINAM!$$OTH($G(HRP)),$E($G(@GLB@(N1+1)))'="-" D
 ..I '$D(@$$^W4MAIN("VRM0")@("P",PARMH)) D
 ...S @$$^W4MAIN("VRM0")@("S",N1)="^"_MH
 ..S @$$^W4MAIN("VRM0")@("P",PARMH)=$G(@$$^W4MAIN("VRM0")@("P",PARMH))+KAM
 .;
 .I SUM!$$HINAM!$$OTH($G(HRP)),$E($G(@GLB@(N1+1)))="-" D
 ..N AH S AH=$P(^(N1+1),"\")
 ..N PARMHAH S PARMHAH=PAR_"^"_MH_AH
 ..I '$D(@$$^W4MAIN("VRM0")@("P",PARMHAH)) D
 ...S @$$^W4MAIN("VRM0")@("S",N1)="^"_MH_AH
 ...S @$$^W4MAIN("VRM0")@("S",N1+1)=""
 ..S @$$^W4MAIN("VRM0")@("P",PARMHAH)=$G(@$$^W4MAIN("VRM0")@("P",PARMHAH))+KAM
 .
 .
 .;-------------------------------- TOSAFOT BETASHLUM
 .I TSF!$$HINAM,$E($G(@GLB@(N1+1)))'="-" D
 ..S N2="" F  S N2=$O(@GLB@(N1,N2)) Q:N2=""  D
 ...N MHT S MHT=$P($G(^(N2)),"\",2)
 ...N QN2 S QN2=$$DEFCT($G(@GLB@(N1)),$G(@GLB@(N1,N2)))
 ...I $D(^(N2))<10 D  Q
 ....Q:'MHT&'$$HINAM  ;-- TOSAFOT HINAM
 ....S @$$^W4MAIN("VRM0")@("P",PARMH,N2)=$G(@$$^W4MAIN("VRM0")@("P",PARMH,N2))+QN2
 ....I '$D(@$$^W4MAIN("VRM0")@("T",PARMH,N2)) D  Q
 .....S @$$^W4MAIN("VRM0")@("T",PARMH,N2)=@GLB@(N1,N2)
 ....I $D(@$$^W4MAIN("VRM0")@("T",PARMH,N2)) D
 .....S $P(@$$^W4MAIN("VRM0")@("T",PARMH,N2),"\",$$POS(N2))=$P(@$$^W4MAIN("VRM0")@("T",PARMH,N2),"\",$$POS(N2))+$P(@GLB@(N1,N2),"\",$$POS(N2))
 ...
 ...S CMT30=1,NM3="",CD3=""
 ...S N3="" F  S N3=$O(@GLB@(N1,N2,N3)) Q:N3=""  D
 ....N ST3 S ST3=$G(^(N3)) Q:ST3?.P
 ....N MH3 S MH3=$P(ST3,"\",7)
 ....I $P(ST3,"\"),'MH3,MHT D
 .....S $P(^(N3),"\",7)=MHT,MH3=MHT,ST3=^(N3) ;-- NEW
 ....S MH3=$P(ST3,"\",7)
 ....S NM3="",CD3=""
 ....N CMT3 I $P(ST3,"\") D
 .....S CMT3=$P(ST3,"\",3)
 .....N QN3 S QN3=$S($G(QN2)<0:-1,1:1)
 .....I 'CMT3,$G(QN2) S $P(^(N3),"\",3)=QN3,CMT3=QN3,ST3=^(N3) ;-- NEW
 .....S CMT30=CMT3,CD3=$P(ST3,"\"),NM3=$P(ST3,"\",2)
 ....I $P(ST3,"\",4) D
 .....;;S CMT3=CMT30,CD3=$P(ST3,"\",4),NM3=$P(ST3,"\",5)
 .....S CMT3=$P(ST3,"\",3),CD3=$P(ST3,"\",4),NM3=$P(ST3,"\",5)
 ....I 'MH3,'$$HINAM Q  ; -- MAHIR
 ....Q:'CD3
 ....S @$$^W4MAIN("VRM0")@("P",PARMH,CD3)=$G(@$$^W4MAIN("VRM0")@("P",PARMH,CD3))+CMT3
 ....I '$D(@$$^W4MAIN("VRM0")@("T",PARMH,CD3)) D  Q
 .....N HNT S HNT=$G(@GLB@(N1,N2,N3,"HNT")) I HNT S MH3=HNT
 .....S @$$^W4MAIN("VRM0")@("T",PARMH,CD3)=NM3_"\"_MH3_"\"_CMT3
 ....I $D(@$$^W4MAIN("VRM0")@("T",PARMH,CD3)) D
 .....S $P(@$$^W4MAIN("VRM0")@("T",PARMH,CD3),"\",3)=$P(@$$^W4MAIN("VRM0")@("T",PARMH,CD3),"\",3)+CMT3
 .;
 .I TSF!$$HINAM,$E($G(@GLB@(N1+1)))="-" D
 ..N AH S AH=$P(^(N1+1),"\")
 ..N PARMHAH S PARMHAH=PARMH_AH
 ..
 ..S N2="" F  S N2=$O(@GLB@(N1,N2)) Q:N2=""  D
 ...N MHT S MHT=$P($G(^(N2)),"\",2)
 ...Q:'MHT&'$$HINAM ; -- MAHIR
 ...S @$$^W4MAIN("VRM0")@("P",PARMHAH,N2)=$G(@$$^W4MAIN("VRM0")@("P",PARMHAH,N2))+$$DEFCT(@GLB@(N1),@GLB@(N1,N2))
 ...I '$D(@$$^W4MAIN("VRM0")@("T",PARMHAH,N2)) D  Q
 ....S @$$^W4MAIN("VRM0")@("T",PARMHAH,N2)=@GLB@(N1,N2)
 ...I $D(@$$^W4MAIN("VRM0")@("T",PARMHAH,N2)) D
 ....S $P(@$$^W4MAIN("VRM0")@("T",PARMHAH,N2),"\",$$POS(N2))=$P(@$$^W4MAIN("VRM0")@("T",PARMHAH,N2),"\",$$POS(N2))+$P(@GLB@(N1,N2),"\",$$POS(N2))
 ...
 ...S CMT30=1,NM3=""
 ...S N3="" F  S N3=$O(@GLB@(N1,N2,N3)) Q:N3=""  D
 ....N ST3 S ST3=$G(^(N3)) Q:ST3?.P
 ....N MH3 S MH3=$P(ST3,"\",7)
 ....I $P(ST3,"\"),'MH3,MHT D
 .....S $P(^(N3),"\",7)=MHT,MH3=MHT,ST3=^(N3) ;-- NEW
 ....S MH3=$P(ST3,"\",7)
 ....S NM3="",CD3=""
 ....N CMT3 I $P(ST3,"\") D
 .....S CMT3=$P(ST3,"\",3)
 .....N QN3 S QN3=$S($G(QN2)<0:-1,1:1)
 .....I 'CMT3,$G(QN2) S $P(^(N3),"\",3)=QN3,CMT3=QN3,ST3=^(N3) ;-- NEW
 .....S CMT30=CMT3,CD3=$P(ST3,"\"),NM3=$P(ST3,"\",2)
 ....I $P(ST3,"\",4) D
 .....S CMT3=CMT30,CD3=$P(ST3,"\",4),NM3=$P(ST3,"\",5)
 ....I 'MH3&'$$HINAM Q  ; -- MAHIR
 ....Q:'CD3
 ....S @$$^W4MAIN("VRM0")@("P",PARMHAH,CD3)=$G(@$$^W4MAIN("VRM0")@("P",PARMHAH,CD3))+CMT3
 ....I '$D(@$$^W4MAIN("VRM0")@("T",PARMHAH,CD3)) D  Q
 .....N HNT S HNT=$G(@GLB@(N1,N2,N3,"HNT")) I HNT S MH3=HNT
 .....S @$$^W4MAIN("VRM0")@("T",PARMHAH,CD3)=NM3_"\"_MH3_"\"_CMT3
 ....I $D(@$$^W4MAIN("VRM0")@("T",PARMHAH,CD3)) D
 .....S $P(@$$^W4MAIN("VRM0")@("T",PARMHAH,CD3),"\",3)=$P(@$$^W4MAIN("VRM0")@("T",PARMHAH,CD3),"\",3)+CMT3
 ;
 ; ----------------------------------------------------
 ;
 ;
 N PARV,AH,CA,MAC1,MAC2,N1,N2,MH,SUMS,SUMT
 ;
 F N1=1:1 Q:'$D(@GLB@(N1))  D
 .D G^W4SCV(HZSCR,^(N1)) S MH=$J(MH,2,2) Q:PAR=""
 .
 .I PAR>0,'$D(@$$^W4GL("P1BLRD")@(PAR)),$D(@$$^W4MAIN("VRM0")@("S",N1)) D  Q
 ..S PARV=PAR,AH=0
 ..I $L($G(@$$^W4MAIN("VRM0")@("S",N1))) D
 ...N MHAH S MHAH=$G(^(N1))
 ...S PARV=PAR_MHAH,AH=$P(MHAH,"-",2)
 ...I $P($P(MHAH,"-"),"^",2)="" S AH=0
 ..
 ..S CA=$G(@$$^W4MAIN("VRM0")@("P",PARV)) Q:'CA  ;--- BDIKA IM ^VRM0 KAJAM
 ..
 ..K @$$^W4MAIN("VRM1")@(N1)
 ..S MAC1=$E(GLB,1,$L(GLB)-1)_",N1)",MAC2=$$BG^W4MAIN("VRM1")_"N1)"
 ..D ^%S1GC1
 ..
 ..I AH D
 ...S MAC1=$E(GLB,1,$L(GLB)-1)_",N1+1)"
 ...S MAC2=$$BG^W4MAIN("VRM1")_"N1+1)" D ^%S1GC1
 ..
 ..S N2="" F  S N2=$O(@$$^W4MAIN("VRM1")@(N1,N2)) Q:N2=""  D
 ...I '$P(^(N2),"\",2)!'$P(^(N2),"\",$$POS(N2)) K ^(N2) ;-- RAK TOSAFOT BTASHLUM
 ..
 ..S $P(@$$^W4MAIN("VRM1")@(N1),"\",5)=CA S SUMS=CA*MH
 ..
 ..;---- TOSAFOT
 ..S N2="",SUMT=0
 ..F  S N2=$O(@$$^W4MAIN("VRM0")@("P",PARV,N2)) Q:N2=""  D
 ...S MHT=$P(@$$^W4MAIN("VRM0")@("T",PARV,N2),"\",2)
 ...I 'MHT,'$$HINAM K @$$^W4MAIN("VRM1")@(N1,N2) Q  ;- RAK TOSAFOT BTASHLUM
 ...S CT=@$$^W4MAIN("VRM0")@("P",PARV,N2)
 ...I 'CT K @$$^W4MAIN("VRM1")@(N1,N2) Q
 ...S SUMT=SUMT+(MHT*CT)
 ...S @$$^W4MAIN("VRM1")@(N1,N2)=$G(@$$^W4MAIN("VRM0")@("T",PARV,N2))
 ...I @$$^W4MAIN("VRM1")@(N1,N2)'["\+\" D
 ....S $P(@$$^W4MAIN("VRM1")@(N1,N2),"\",$$POS(N2))=CT
 ..
 ..S SUMS=SUMS+SUMT
 ..S $P(@$$^W4MAIN("VRM1")@(N1),"\",6)=SUMT
 ..S $P(@$$^W4MAIN("VRM1")@(N1),"\",7)=SUMS
 ..I AH S $P(@$$^W4MAIN("VRM1")@(N1+1),"\",7)=-SUMS*AH*.01
 ..K @$$^W4MAIN("VRM0")@("P",PARV) ;-- LESAYEM IM PARIT ZE
 .;
 .I $L(PAR),$$PAR0(PAR)!($E(PAR)="M")!$D(@$$^W4GL("P1BLRD")@(PAR)),SUM!$$HINAM!$$OTH($G(HRP)) D
 ..S MAC1=$E(GLB,1,$L(GLB)-1)_",N1)",MAC2=$$BG^W4MAIN("VRM1")_"N1)" D ^%S1GC1
 ..I $E($G(@GLB@(N1+1)))="-",$P(^(N1+1),"\",7) D
 ...S MAC1=$E(GLB,1,$L(GLB)-1)_",N1+1)",MAC2=$$BG^W4MAIN("VRM1")_"N1+1)" D ^%S1GC1
 .Q
 ;
 K @$$^W4MAIN("VRM0")
 Q
 ;
 ;
DEFCT(ST,ST2) ;
 N CT,SUGPZ S SUGPZ=$$SUG^W4PIZZA($P(ST,"\",3))
 S CT=$P(ST2,"\",3)
 I SUGPZ,'CT S CT=$L($P(ST2,"\",3,6),"+")-1
 Q CT
 ;
RKZQ ;------------ RIKUZ LEFI KAMUT
 F N1=1:1 Q:'$D(@GLB@(N1))  D
 .D G^W4SCV(HZSCR,^(N1))
 .Q:$G(PAR)=""
 .I $$PAR0(PAR)!($E(PAR)="M")!$D(@$$^W4GL("P1BLRD")@(PAR))!$$OTH(HRP) D  Q
 ..S @$$^W4MAIN("VRM0")@("P",PAR_"-"_N1)=$G(@$$^W4MAIN("VRM0")@("P",PAR_"-"_N1))+KAM
 ..S @$$^W4MAIN("VRM0")@("N",PAR_"-"_N1)=$P($G(@GLB@(N1)),"\",3)
 .
 .Q:PAR'>0
 .
 .I $D(@GLB@(N1))<10 D  Q
 ..S @$$^W4MAIN("VRM0")@("P",PAR)=$G(@$$^W4MAIN("VRM0")@("P",PAR))+KAM
 ..S @$$^W4MAIN("VRM0")@("N",PAR)=$P($G(@GLB@(N1)),"\",3)
 .;
 .I $D(@GLB@(N1))>10,'$$^W4EZAT(PAR) D  Q
 ..S A=$G(@GLB@(N1))
 ..S CODP=$P(A,"\")
 ..S N2="" F  S N2=$O(@GLB@(N1,N2)) Q:N2=""  S CODP=CODP_"^"_N2
 ..S @$$^W4MAIN("VRM0")@("P",CODP)=$G(@$$^W4MAIN("VRM0")@("P",CODP))+$P(A,"\",5)
 ..S @$$^W4MAIN("VRM0")@("N",CODP)=$P($G(@GLB@(N1)),"\",3)
 ..
 ..S N2="" F  S N2=$O(@GLB@(N1,N2)) Q:N2=""  D
 ...S ST=$G(^(N2))
 ...S KAMT=$P(ST,"\",3)
 ...S @$$^W4MAIN("VRM0")@("P",CODP,N2)=$G(@$$^W4MAIN("VRM0")@("P",CODP,N2))+KAMT
 ...S @$$^W4MAIN("VRM0")@("N",CODP,N2)=$P($G(@GLB@(N1,N2)),"\")
 .
 .I $D(@GLB@(N1))>10,$$^W4EZAT(PAR) D RKZA(GLB,N1)
 Q
 ;
RKZA(GLB,N1) ;
 N N2,ST,CODP,KAMT,I
 S N2="" F  S N2=$O(@GLB@(N1,N2)) Q:N2=""  D
 .;
 .I $D(@GLB@(N1,N2))<10 D  Q
 ..S ST=$G(^(N2))
 ..S CODP=$S(N2["A-":$P(N2,"-",3),1:N2)
 ..S KAMT=$P(ST,"\",$S(N2["A-":2,1:3))
 ..S @$$^W4MAIN("VRM0")@("P",CODP)=$G(@$$^W4MAIN("VRM0")@("P",CODP))+KAMT
 ..S @$$^W4MAIN("VRM0")@("N",CODP)=$P($G(@GLB@(N1,N2)),"\")
 .
 .I $D(@GLB@(N1,N2))>9 D
 ..S ST=$G(^(N2)),BG=1,EC=0,CODP=""
CYC3 ..S I=BG-1 F  S I=$O(@GLB@(N1,N2,I)) Q:I=""  D:I  Q:EC
 ...N A S A=$G(^(I))
 ...I I=BG S CODP=$P(A,"\") Q
 ...I '$P(A,"\"),$P(A,"\",4) S CODP=CODP_"^"_$P(A,"\",4)
 ...;
 ...I $P(A,"\"),I>BG D EC3 S EC=1,BG=I Q
 ..I EC S EC=0 G CYC3
 ..D EC3
 Q
 ;
 ;
EC3 ;
 Q:CODP=""
 S KAMT=$P($G(@GLB@(N1,N2,BG)),"\",3)
 ;
 S @$$^W4MAIN("VRM0")@("P",CODP)=$G(@$$^W4MAIN("VRM0")@("P",CODP))+KAMT
 S @$$^W4MAIN("VRM0")@("N",CODP)=$P($G(@GLB@(N1,N2,BG)),"\",2)
 S I1=BG F  S I1=$O(@GLB@(N1,N2,I1)) Q:I1=""  Q:I1'<I&I  S A1=$G(@GLB@(N1,N2,I1)) D
 .S CT=$P(A1,"\",4) Q:CT=""
 .S @$$^W4MAIN("VRM0")@("P",CODP,CT)=$G(@$$^W4MAIN("VRM0")@("P",CODP,CT))+$S(KAMT>0:1,KAMT<0:-1,1:0)
 .S @$$^W4MAIN("VRM0")@("N",CODP,CT)=$P(A1,"\",5)
 Q
 ;
POS(N2) Q 3
 ;
RKZQ1 ;------------ RIKUZ LEFI KAMUT
 N N1,N2,I
 S VRM0=$$^W4MAIN("VRM0")
 S @VRM0=HZM
 ;
 F N1=1:1 Q:'$D(@GLB@(N1))  I ^(N1)'["\@@" D
 .D G^W4SCV(HZSCR,^(N1))
 .Q:PAR=""
 .I $$ZAHI^W4PRM,'$$BASAR(PAR) G RKZQ11 ; -- 29.12.25
 .S MDP=$$PRINT(PAR)
 .
 .I $$PAR0(PAR)!($E(PAR)="M")!$D(@$$^W4GL("P1BLRD")@(PAR))!$$OTH(HRP) D  Q
 ..S @VRM0@(MDP,"P",PAR_"-"_N1)=$G(@VRM0@(MDP,"P",PAR_"-"_N1))+KAM
 ..S @VRM0@(MDP,"N",PAR_"-"_N1)=$P($G(@GLB@(N1)),"\",3)
 ..N RSD S RSD=$P($G(@GLB@(N1)),"\",9)
 ..I $L(RSD) D
 ...N J F J=1:1:$L(RSD,",") S @VRM0@(MDP,"S",PAR_"-"_N1,+$P(RSD,",",J))=""
 .
 .Q:PAR'>0
 .
 .S @VRM0@(MDP,"P",PAR)=$G(@VRM0@(MDP,"P",PAR))+KAM
 .S @VRM0@(MDP,"N",PAR)=$P($G(@GLB@(N1)),"\",3)
 .N RSD S RSD=$P($G(@GLB@(N1)),"\",9)
 .I $L(RSD) D
 ..N J F J=1:1:$L(RSD,",") S @VRM0@(MDP,"S",PAR,+$P(RSD,",",J))=""
 .
RKZQ11 .I $D(@GLB@(N1))>10,'$$^W4EZAT(PAR) D  Q
 ..S A=$G(@GLB@(N1))
 ..S N2="" F  S N2=$O(@GLB@(N1,N2)) Q:N2=""  I ^(N2)'["\@@" D
 ...S ST=$G(^(N2))
 ...S CODP=$S($E(N2,1,2)="A-":$P(N2,"-",3),1:N2)
 ...I $P(CODP,"-") S CODP=$P(CODP,"-")
 ...;
 ...I $$ZAHI^W4PRM,'$$BASAR(CODP) Q
 ...S MDP=$$PRINT(CODP)
 ...S KAMT=$P(ST,"\",3)
 ...S @VRM0@(MDP,"P",CODP)=$G(@VRM0@(MDP,"P",CODP))+KAMT
 ...S @VRM0@(MDP,"N",CODP)=$P($G(@GLB@(N1,N2)),"\")
 .;
 .I $D(@GLB@(N1))>10,$$^W4EZAT(PAR) D
 ..S N2="" F  S N2=$O(@GLB@(N1,N2)) Q:N2=""  I ^(N2)'["\@@" D
 ...
 ...I $D(@GLB@(N1,N2))<10 D  Q
 ....S ST=$G(^(N2))
 ....S CODP=$S(N2["A-":$P(N2,"-",3),1:N2),MDP=$$PRINT(CODP)
 ....I $P(CODP,"-") S CODP=$P(CODP,"-")
 ....I $$ZAHI^W4PRM,'$$BASAR(CODP) Q
 ....S KAMT=$P(ST,"\",$S(N2["A-":2,1:3))
 ....S @VRM0@(MDP,"P",CODP)=$G(@VRM0@(MDP,"P",CODP))+KAMT
 ....S @VRM0@(MDP,"N",CODP)=$P(ST,"\")
 ...
 ...I $D(@GLB@(N1,N2))>9 D
 ....S ST=$G(^(N2)),KAMT=""
 ....S I="" F  S I=$O(@GLB@(N1,N2,I))  Q:I=""  D:I
 .....N A S A=$G(^(I)) Q:A["\@@"
 .....I $P(A,"\") S BG=I,CODP=$P(A,"\"),MDP=$$PRINT(CODP),KAMT=$P(A,"\",3) D EC31 ; -- WAS EC3 ; 27/04/20
 .....I '$P(A,"\"),$P(A,"\",4) S CODP=$P(A,"\",4),MDP=$$PRINT(CODP) D EC31
 ;
 N N S N=0 F  S N=$O(@VRM0@(N)) Q:N=""  D
 .I N,$D(@VRM0@(0)) M @VRM0@(N)=@VRM0@(0)
 .Q  ; -- 05.01.26
 .N PAR,PRINT
 .S PAR="" F  S PAR=$O(@VRM0@(N,"P",PAR)) Q:PAR=""  D
 ..S PRINT=$$PRINT(PAR,1) I PRINT["&" D
 ...N I,NP F I=1:1:$L(PRINT,"&") D
 ....S NP=+$P(PRINT,"&",I) I NP,NP'=N,'$D(@VRM0@(NP,"P",PAR)) D
 .....M @VRM0@(NP,"P",PAR)=@VRM0@(N,"P",PAR)
 .....M @VRM0@(NP,"N",PAR)=@VRM0@(N,"N",PAR)
 Q
 ;
 ;
EC31 ;
 ;
 I $$ZAHI^W4PRM,'$$BASAR(CODP) Q
 I $P(A,"\") S KAMT=$P(A,"\",3)
 I '$G(KAMT) S KAMT=1
 S @VRM0@(MDP,"P",CODP)=$G(@VRM0@(MDP,"P",CODP))+KAMT
 S @VRM0@(MDP,"N",CODP)=$P(A,"\",2)
 Q
 ;
EC310 ;
 I $$ZAHI^W4PRM,'$$BASAR(CODP) Q
 S @VRM0@(MDP,"P",CODP)=$G(@VRM0@(MDP,"P",CODP))+$S($G(KAMT)>0:1,$G(KAMT)<0:-1,1:0)
 S @VRM0@(MDP,"N",CODP)=$P(A,"\",5)
 Q
 ;
BASAR(PAR) ;
 N BSR
 ;;S BSR=",1,5,6,7,8,9,10,11,12,13,14,15,16,17,18,25,53,54,55,56,57,59,60,61,63,64,65,66,82,83,84,85,89,102,1001,9003"
 S BSR="7,12,14,17,19,20"
 N KV S KV=","_$$SUG^W4P(PAR)_","
 I (","_BSR_",")[KV Q 1
 Q 0
 ;
PAR0(PAR) ;
 I $G(PAR)=0 Q 1
 I $E($G(PAR),1,2)="0-" Q 1
 I $E(PAR)="M" Q 1
 Q 0
 ;
HINAM(STAM) ;
 Q ($G(@$$^W4PRM@("HSBRKZ"))'=1)
 ;
OTH(HRP) ;
 I $$^W4OTH(HRP) Q 1
 I HRP["[[",HRP["]]" Q 1
 Q 0
 ;
PRINT(PAR,PR) ;
 N PRN S PRN=$$PRINTIG^W3PRMDP(PAR) 
 I $G(NMB) S PRN=$$^W4DEFMDP(PRN,NMB) 
 I '$G(PR) S PRN=+PRN 
 Q PRN 
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
