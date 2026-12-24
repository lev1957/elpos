W4DPMH(DAT1,DAT2,JB) ;                           [ 13.02.25 14:57 ] [ 05.04.22 08:11 ] [ 05.12.21 22:58 ] 
 N (JB,%ARG,%REM,DAT1,DAT2)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
BG ;
 ;
 D ^W4IN,VRM K @VRM
 S HNHALL=1
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 D PUT^%W1PRM("W4DPMHDT1",DT1)
 D PUT^%W1PRM("W4DPMHDT2",DT2)
 ;
 F DT=DT1:1:DT2 S HZM="" F  S HZM=$O(@$$^W4REF@(DT,HZM)) Q:HZM=""  D
 .I $$^W4HZMH(HZM) Q
 .I $$I^W4PIZUL(HZM) Q
 .D T ; --> T
 .S DAT=$ZD(DT,"YYMMDD") D FRMVRM(HZM)
 ;
 K %L1PC
 S %REPN("MEDATT")=$$^%L1DC(DAT1,3),%REPN("ADDATT")=$$^%L1DC(DAT2,3) ; --- NE ISP-T MEDAT,ADDAT !!!!
 S %REPN("MEDATT","VIEW")=1
 S %REPN("ADDATT","VIEW")=1
 ;;S %REPN("DAT","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 S %REPN="W4DPMH"
 D PUT^%W1PRM("W4DPMH",1)
 Q:'$D(JB)
 K @$$^%W1GLPRM
 S @$$^%W1GLPRM@("BEGIN")=1
 M @$$^%W1GLPRM@("REPN")=%REPN
 D PUT^%W1PRM("HRFREP","w4dpmh.jsp?JB="_JB)
 ;
END Q
 ;
 ;
DAT S DATT=$$^%L1DC(DAT,1)
 I 'MEMH1 S MEMH1=-999
 Q
 ;
PAR ;
 D PAR1
 I PAR<MEPARIT S OK=0 Q
 I ADPARIT,PAR>ADPARIT S OK=0 Q
 S SUGP=$$SUG^W4P(PAR) I SUGP<MESUGP!(SUGP>ADSUGP) S OK=0 Q
 S MHL=+$P($G(@$$^W4GL("PARSUG")@(SUGP,1)),"\")
 I MEMHL,MHL<MEMHL S OK=0 Q
 I ADMHL,MHL>ADMHL S OK=0 Q
 Q
 ;
MH ;
 Q
 ;
HZM N GL S GL=$G(@GLOB)
 S x1=$P(GL,"*",7) ; --- BIT YAZU Q
 S x2=$P(GL,"*",9) ; --- BIT YAZU S
 S x3=$P(GL,"*",1) ; --- KAMUT
 N MH S MH=$P(GL,"*",3)
 ;
 N AHMAM S AHMAM=$$MAMD^W4L($$^%L1DC(DAT,4))
 N PRTIP S PRTIP=$$GETP^%W1PRM("W4DPMHTIP")
 S x4=$P(GL,"*",4) ; -- HNHP
 S x5=$P(GL,"*",5); -- HNH
 S x6=$P(GL,"*",10); -- TIP+SHER
 I 'PRTIP S (x5,x6)=0
 S x7=$P(GL,"*",2)-x4
 S x7=x7-x5+x6
 S x8=$J(x7*100/(100+AHMAM),2,2)
 ;
 I MEMH1,MH<MEMH1 S OK=0 Q
 I ADMH1,MH>ADMH1 S OK=0 Q
 ;;S MH1=MH  ;$TR($J(MH,2,2),".","_")
 S MH1=$TR($J(MH,2,2),".","_")
 S MH1=$P(MH1,"_",2)_"_"_$P(MH1,"_",1) ; -- 05/12/21
 S OK=1
 Q
 ;
 ;
PAR1 Q:$G(PARIT)=""  S PAR=PARIT I $E(PARIT,1,2)="A-" S PAR=$P(PARIT,"-",3) G PAR10
 I PARIT?1N.N1"-"1N.N D  Q
 .S PAR=$P(PARIT,"-")
 .S PARIT1=$$SHEM^W4P(PAR)_" "_$G(@$$^W4GL("P1SBR")@($P(PARIT,"-",2)))
PAR10 S PARIT1=$$SHEM^W4P(PAR)
 Q
 ;
 ;
FRMVRM(HZM) N N1,PAR,RF,PLU1,HNHD
 S PLU1=""
 N TIP S TIP=$$TIP^W4HZMST(HZM)
 N DT S DT=$$^%L1DC($$DATK^W4HZMST(HZM),3)
 ;
 S HNHD=$$HNH^W4HZMST(HZM)
 S TSFMH=$$DMSH^W4HZMST(HZM)
 I $$^W4TIPPD S TSFMH=TSFMH+TIP
 ;
 F N1=1:1 Q:'$D(@$$^W4ORD@(HZM,N1))  D
 .S PAR=$P($G(@$$^W4ORD@(HZM,N1)),"\") Q:PAR=""  S RF=^(N1)
 .Q:'$$CDPAR(PAR)
 .D PLU2 D
 ..N N S N="" F  S N=$O(@$$^W4ORD@(HZM,N1,N)) Q:N=""  D
 ...N PAR,RF S RF=$G(^(N)),PAR=N D:$D(@$$^W4ORD@(HZM,N1,N))<10 PLU3 D
 ....S N3="" F  S N3=$O(@$$^W4ORD@(HZM,N1,N,N3)) Q:N3=""  D SUM3($G(^(N3)))
 Q
 ;
 ;
PLU2 ;--- ITEM LEVEL
 N COL,PRC,SUM,ST,SUG,N,NEXT,CD
 Q:PAR=""
 I '$$CDPAR(PAR) Q
 S SUG=$P(RF,"\",2),COL=$P(RF,"\",5)
 S PRC=$P(RF,"\",4),SUM=$J(PRC*COL,2,2)
 ;;S MIN=$S($TR(SUG," ","")[">":1,1:0)
 S MIN=$$EX2KITCH^W4HZMST(HZM,N1)
 S HNHP=0,AHP=0
 S CD=$P($G(@$$^W4ORD@(HZM,N1+1)),"\")
 I CD["-",CD["%" S AHP=+$E(CD,2,10)
 S HNHP=SUM*AHP*.01
 D HNHC
 S COLP=COL D PLT
 Q
 ;
PLU3 ;--  ADDS LEVEL 1
 N ST0,COL,PRC,SUM,PARO,SUMHN S ST0=$P(RF,"\",2,25)
 S (HNHP,HNHC)=0
 S PRC=$P(ST0,"\")
 S COL=+$P(ST0,"\",2) S SUM=PRC*COL
 I $G(AHP) S HNHP=SUM*AHP*.01
 D HNHC
 D PLT
 Q
 ;
 ;
SUM3(ST) ;-- ADDS LEVEL 2
 N PAR,SUMHN S HNHP=0,HNHC=0
 I $P(ST,"\") D  Q
 .S PAR=$P(ST,"\")
 .S (COL,COL0)=$P(ST,"\",3)
 .S PRC=$P(ST,"\",7)
 .S SUM=COL*PRC
 .I $G(AHP) S HNHP=SUM*AHP*.01
 .D HNHC
 .D PLT
 ;
 S PAR=$P(ST,"\",4)
 S COL=$P(ST,"\",3)
 S PRC=$P(ST,"\",7)
 S SUM=COL*PRC
 I $G(AHP) S HNHP=SUM*AHP*.01
 D HNHC
 D PLT
 Q
 ;
 ;
PLT ;
 N ST Q:'$$CDPAR(PAR)
 S PAR=$$EZD(PAR) Q:PAR=""
 S ST=$G(@VRM@(DAT,MRK,PAR,$J(PRC,2,2),HZM))
 D SUMST
 S @VRM@(DAT,MRK,PAR,$J(PRC,2,2),HZM)=ST
 Q
 ;
SUMST ;
 S $P(ST,"*",1)=$P(ST,"*",1)+COL
 S $P(ST,"*",2)=$P(ST,"*",2)+SUM
 S $P(ST,"*",3)=PRC
 S $P(ST,"*",4)=$P(ST,"*",4)+HNHP
 S $P(ST,"*",5)=$P(ST,"*",5)+HNHC
 S $P(ST,"*",10)=$P(ST,"*",10)+TSFMHP
 I SUM<0 D
 .S $P(ST,"*",6)=$P(ST,"*",6)-COL ; BITULIM COL
 .I $G(MIN) S $P(ST,"*",7)=$P(ST,"*",7)-COL ; BITULIM SHE YAZU (COL)
 .S $P(ST,"*",8)=$P(ST,"*",8)-SUM ; BITULIM SUM
 .I $G(MIN) S $P(ST,"*",9)=$P(ST,"*",9)-SUM ; BITULIM SHE YAZU (SUM)
 Q
 ;
 ;
T ;
 N A,I,SUM,HRA,PAR,NMP
 S (T,T1,T2,T3,T4)=0
 F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 .S A=$G(^(I)) S PAR=$P(A,"\") Q:PAR=""
 .S SUM=$P(A,"\",7),HRA=$TR($P(A,"\",8),".","")
 .S NMP=$TR($P(A,"\",3),".","")
 .S T=T+SUM ; -- SHUM LIFNEY ANAHOT
 .I HRA'["TAW",HRA'["SEQ",HRA'["SEC" S T1=T1+SUM
 .I HRA["TAW" S T2=T2+SUM
 .I NMP'["נימ ריחמ דע"!(I<$O(@$$^W4MAIN("THZ1")@(9999),-1)) S T4=T4+SUM
 .I $P(A,"\")'="",'$D(@$$^W4GL("PRTBH")@(PAR)) S T3=T3+SUM ; -- FOR HNH
 Q
 ;
HNHC ;
 I '$$CDPAR(PAR) Q
 S HNHC=0,TSFMHP=0
 I T,$G(HNHD) S HNHC=HNHD*((SUM-HNHP)/T) ;
 I T S TSFMHP=TSFMH*((SUM-HNHP)/T) ;
 Q
 ;
VRM ;
 D ^%W1PCVRM
 Q
 ;
EZD(PAR) ; 
 I $G(PAR)="" Q ""
 I $G(@$$^W4GL("W4EZD")@(PAR)) Q ^(PAR) 
 I $G(@$$^W4GL("W4EZD")@($P(PAR,"-"))) Q ^($P(PAR,"-")) 
 Q PAR 
 ;
CDPAR(PAR) ; 
 I $TR(PAR,".","")?1N.N Q 1 
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
