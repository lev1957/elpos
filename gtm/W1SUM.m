W1SUM ; [ 29.03.26 02:13 ] [ 28.03.26 16:46 ] [ 
 N (JB)
 S $ZGBLDIR="/home/gtmuser/app/mumps/mumps.gld"
 S $ZDIR="/home/gtmuser/app/mumps/"
 ;
 I '$G(JB) S JB=$$^%W1SsID("W1SUM")
 S A=$ZCMD
 S MEDAT=$P(A," ")
 S ADDAT=$P(A," ",2)
 ;
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 ;
 D SUM^W4HSVDT(MEDT,ADDT,1)
 Q
 
 
 
 
 
 
 
