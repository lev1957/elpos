W3ANSITS ; [ 29.09.21 15:22 ] [ 11.07.21 15:27 ] [ 26.05.21 09:45 ] 
 ;
 N (JB,%ARG,%REM)
 M ^AA("W3ANSITS","ARG")=%ARG
 I '$G(%ARG("MSD")) D ERR("NOTREST") Q
 ;
 S MSD=$P(%ARG("MSD"),",")
 S MSDR=$G(%ARG("MSDR"))
 ; 
 I 'MSDR D ERR("NOTMSDR") Q
 ;
 S DIR="/tmp/"
 S FL=DIR_"w4it4web."_MSDR_"-"_MSD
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
 
 
 
 
 
 
