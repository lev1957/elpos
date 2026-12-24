W3NTSNAS ; [ 17.06.26 11:03 ] [ 05.05.25 09:10 ] [ 13.11.23 06:41 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;;M ^AA("W3NTSNAS","ARG")=%ARG
 I '$G(%ARG("MSD")) D ERR("NOTREST") Q
 ;
 S MSD=$P(%ARG("MSD"),",")
 S MSDR=$G(%ARG("MSDR"))
 ; 
 I 'MSDR D ERR("NOTMSDR") Q
 ;
 S DIR="/tmp/"
 S FL=DIR_"w4netsnd"_MSDR_"-"_MSD
 ;
 I $$EXIST^%L1ZOS(FL) D
 .O FL:(REWIND:READONLY)
 .F  U FL R A Q:$ZEOF  D
 ..U 0 W A,!
 .C FL
 .ZSY "rm "_FL
 Q
 ;
 ;
ERR(PRM) ;
 D ERR^W3ANSIT($G(PRM))
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
