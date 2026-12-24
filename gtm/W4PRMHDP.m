W4PRMHDP ; [ 17.06.19 17:50 ] [ 30.04.13 12:52 ] [ 08.03.12 05:52 ] 
GET ;
 D SC("W4PRMHDP")
 Q
 ;
SC(%SCRN) ;
 N PRM,A,I
 F I="HSVZ","HSVZC","HSVOLD" D
 .S @I=$G(@$$^W4PRM@(I))
 Q
 ;
SAVE(PARAM) ;
 N (JB,%ARG,%REM,PARAM)
 D PUT^%W3DEB("W4PRMHDP-SAVE","PARAM=PARAM")
 F II=1:1:$L(PARAM,";") D
 .N COUP S COUP=$P(PARAM,";",II)
 .N A,B S A=$P(COUP,"="),B=$P(COUP,"=",2)
 .Q:$E(A)'?1A  S @A=B
 ;
 F I="HSVZ","HSVZC","HSVOLD" D
 .S @$$^W4PRM@(I)=$G(@I)
 ;
 Q 1
 
 
 
