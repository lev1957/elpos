W3RSTGAS ; [ 13.11.23 06:41 ] [ 12.11.23 17:31 ] [ 24.07.23 06:39 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;;M ^AA("W3RSTGAS","ARG")=%ARG
 I '$G(%ARG("MSD")) D ERR("NOTREST") Q
 ;
 S MSD=$P(%ARG("MSD"),",")
 S MSDR=$G(%ARG("MSDR"))
 ; 
 I 'MSDR D ERR("NOTMSDR") Q
 ;
 S DIR="/tmp/"
 S FL=DIR_"w4rstgnt"_MSDR_"-"_MSD
 ;
 ;;S ^AA("W3RSTGAS","FL")=FL
 ;;S ^AA("W3RSTGAS","FLEX")=$$EXIST^%L1ZOS(FL)
 ;
 I $$EXIST^%L1ZOS(FL) D
 .O FL:(REWIND:READONLY)
 .F  U FL R A Q:$ZEOF  D
 ..;;S ^AA("W3RSTGAS","A")=A
 ..U 0 W A,!
 .C FL
 .ZSY "rm "_FL
 Q
 ;
 ;
ERR(PRM) ;
 D ERR^W3ANSIT($G(PRM))
 Q
 
 
 
 
 
 
 
 
 
 
 
 
