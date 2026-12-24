W1GAP ; [ 29.03.26 02:10 ] [ 28.03.26 19:58 ] [ 
 N (JB)
 S $ZGBLDIR="/home/gtmuser/app/mumps/mumps.gld"
 S $ZDIR="/home/gtmuser/app/mumps/"
 ;
 I '$G(JB) S JB=$$^%W1SsID("W1SUM")
 S A=$ZCMD
 S MEDAT=$P(A," ")
 S ADDAT=$P(A," ",2)
 ;
 S DT1=$$^%L1DC(MEDAT,3)
 S DT2=$$^%L1DC(ADDAT,3)
 ;
 F DT=DT1:1:DT2 U 0 W $ZD(DT,"DD.MM.YY"),! D ^W4GAPN(1,DT,DT,1)
 Q
 
