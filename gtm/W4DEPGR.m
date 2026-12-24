W4DEPGR(%REPN) ;     [ 22.02.13 18:52 ] [ 22.01.13 16:46 ] [ 21.01.13 22:17 ]
 ;;I %REPN="MHRA" S %REPN("MRK")=0
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$G(JB)
 D ^W4IN K %L1PC S SHL=""
 ;
 K %L1PC
 S %REPN("PRTN")=$$^%W1JB
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 D PUT^%W1PRM("HRFREP","w4depgr.jsp?JB="_JB_"&REPN="_%REPN)
 Q
 ;
DAT S DATT=$$^%L1DC(DAT,1)
 I $$^%L1DC(DAT,4)<MEDATT S OK=0 Q
 I $$^%L1DC(DAT,4)>ADDATT S OK=0 Q
 I QUERY["miyceg" D
 .S DATT=$E(DAT,1,2)_"Y-"_$E(DAT,3,4)_"M"
 M MEPARIT("SET")=MEPAR("SET")
 Q
 ;
PAR ;
 S PAR=PARIT
 D PAR1
 I PRT="" S OK=0 Q
 I PRT<MEPAR S OK=0 Q
 I ADPAR,PRT>ADPAR,'$E(PRT) S OK=2 Q
 I ADPAR,PRT>ADPAR S OK=0 Q
 S SUGP=$$SUG^W4P(PRT) I SUGP<MESUGP!(SUGP>ADSUGP) S OK=0 Q
 S MHL=$P($G(@$$^W4GL("PARSUG")@(SUGP,1)),"\")
 I MHL<MEMHL!(MHL>ADMHL) S OK=0 Q
 N GL S GL=$G(@GLOB)
 ;
 I %REPN="MHAL" D  S OK=1 Q
 .Q:'$L(PRT)
 .S (x1,x2,x3,x4,x5,x6)=0
 .S x1=$P(GL,"*",1)
 .S x2=$$MH^W4P(PRT)
 .S x3=$$ALUT(PRT)
 .S x4=$P(GL,"*",2)-$P(GL,"*",4)
 .S x4=$J(x4*100/(100+$$MAMD^W4L($$^%L1DC(DAT,4))),2,2)
 .S x5=$J(x1*x3,2,2)
 .S x6=$S(x5:$J(x4-x5,2,2),1:0)
 ;
 I %REPN="W4MHRB" D  Q
 .S DEL=-($P(GL,"*",5)) ; +$P(GL,"*",6))
 .S x1=DEL
 .S x2=$P(GL,"*",1)
 .S x3=$P(GL,"*",2)
 .S x4=$P(GL,"*",4)
 .S x5=x3-x4
 .S x6=0 I x2 S x6=$J(x5/x2,2,2)
 .S x7=$J(x5*100/(100+$$MAMD^W4L($$^%L1DC(DAT,4))),2,2)
 .S OK=1
 ;
 S x1=$P(GL,"*",1)
 S x2=$P(GL,"*",2)
 S x3=$P(GL,"*",4)
 S x4=x2-x3
 S x6=$J(x4*100/(100+$$MAMD^W4L($$^%L1DC(DAT,4))),2,2)
 S x5=0 I x1 S x5=$J(x2/x1,2,2)
 S OK=1
 Q
 ;
PAR1 S PRT=PAR I $E(PAR,1,2)="A-" S PRT=$P(PAR,"-",2) G PAR10
 N PAR2 I PAR?1N.N1"-"1N.N D  Q
 .S PAR2=$P(PAR,"-",2)
 .S PRT=+$P(PAR,"-"),PRT1=$$SHEM^W4P(PRT)_" "_$G(@$$^W4GL("P1SBR")@(+PAR2))
PAR10 S:PRT="" PRT=" " S PRT1=$$SHEM^W4P(PRT)
 Q
 ;
CP N DT,MRKZ
 S MRKZ=+$$^%L1MRK
 F DT=MEDATT:1:ADDATT D
 .S DAT=$$^%L1DC(DT,2)
 .I $D(@$$^W4GL("PLUTOT")@(DAT,0)) D
 ..M @$$^W4GL("PLUMRK")@(DAT,MRKZ)=@$$^W4GL("PLUTOT")@(DAT,0)
 ;
 S %L1PC("CONTINUE")=""
 Q
 ;
ALUT(MUZAR) ;
 Q:$G(MUZAR)="" ""
 N GLBYM
 S GLBYM="^[^UCI(""MLG"")]YZM"
 N N,ALUT,AHZ S ALUT=0
 S N="" F  S N=$O(@GLBYM@(MUZAR,N)) Q:N=""  D
 .S AHZ=$P(^(N),"\",2) I 'AHZ S AHZ=100
 .S ALUT=ALUT+(^(N)*$$MHAL(N)*100/AHZ)
 Q $J(ALUT,3,3)
 ;
MHAL(PAR) ;
 Q $J($P($G(^[^UCI("MLG")]PARIT(PAR,3)),"*",4),3,3)
