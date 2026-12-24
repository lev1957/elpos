W4MNYNEW(JB,DT1,DT2) ; [ 24.01.22 16:11 ] [ 22.11.21 13:21 ] [ 24.01.21 11:40 ] 
 N (JB,%ARG,%REM,DT1,DT2)
 S DT1=$$^%L1DC(DT1,3)
 S DT2=$$^%L1DC(DT2,3)
 ;
 F DT=DT1:1:DT2 D
 .D MNY(DT)
 Q
 ;
 
 
 
 
 
 
 
 
 
 
 
 
