W1RSTG ; [ 05.04.26 21:35 ] [ 28.03.26 16:20 ] [ 
 N (JB)
 S $ZGBLDIR="/home/gtmuser/app/mumps/mumps.gld"
 S $ZDIR="/home/gtmuser/app/mumps/"
 ;
 S A=$ZCMD
 S MEDAT=$P(A," "),ADDAT=$P(A," ",2)
 S DT1=$$^%L1DC(MEDAT,3)
 S DT2=$$^%L1DC(ADDAT,3)
 I '$G(JB) S JB=$$^%W1SsID("W1RSTG")
 F DT=DT1:1:DT2 D ^W4RSTGSN(JB,DT) W $ZD(DT,"DD.MM.YY"),! H 3
 Q
 
 
 
 
 
 
