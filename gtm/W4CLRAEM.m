W4CLRAEM ; [ 27.06.19 17:38 ] [ 
 N (JB,%ARG)
 S DIR=$$WEBL^W3MAIN
 I $E(DIR,$L(DIR))'="/" S DIR=DIR_"/"
 S MSD=$$GETP^%W1PRM("MSD")
 I 'MSD S MSD=1
 S DIR=DIR_MSD_"/"
 S FILE="w4aem"
 ZSY "ls "_DIR_"AEM* > "_FILE
 C FILE O FILE:(REWIND:READONLY)
 ;
 F  U FILE R A Q:$ZEOF  D
 .S A=$P(A,"/",$L(A,"/"))
 .U 0
 .S DAT=$E(A,4,9)
 .I $E(A,1,3)="AEM",DAT?6N D
 ..S DT=$$^%L1DC(DAT,4)
 ..I $H-DT>90 D
 ...ZSY "rm "_DIR_A
 ;
 C FILE
 Q
 
 
 
 
 
