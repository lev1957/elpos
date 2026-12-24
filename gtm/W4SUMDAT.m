W4SUMDAT(DAT1,DAT2,JB,P1X) ; [ 17.09.25 04:52 ] [ 28.08.22 09:35 ] [ 18.01.22 13:02 ] 
 N (JB,%ARG,%REM,DAT1,DAT2,JB,P1X)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 D PUT^%W1PRM("W4SUM",0)
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 ;
 I $$GETP^%W1PRM("CSRPRINT")'="" D
 .D PUT^%W1PRM("P1TOT",DAT1_"-"_DAT2)
 ;
 D ^W4IN
 D ^W4SUMZRO
 ;
 D 100^W4TOT
 ;
 I $L($G(P1X)),$E(P1X)?1U,P1X["," D
 .S P1X($P(P1X,","))=$P(P1X,",",2,25)
 ;
 D KILL^%W1PRM("COMPDAT")
 F DT=DT1:1:DT2 D
 .S DAT=$ZD(DT,"YYMMDD")
 .D PUT^%W1PRM("COMPDAT",$ZD(DT,"DD.MM.YY"))
 .D ^W4SUM
 .H .1
 ;
 F DT=DT1:1:DT2 D
 .S DAT=$ZD(DT,"YYMMDD")
 .D 101^W4TOT
 ;
 D V2G^W4SUMZRO
 ;
 D PUT^%W1PRM("W4SUM",1)
 ;
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
