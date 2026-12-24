W4PRMWEB ; [ 11.10.26 02:34 ] [ 13.09.18 14:40 ] [ 07.09.18 17:19 ] 
GET ;
 S SCR="W4PRMWEB"
 D PRMH ; -->PRMH
 D SC(PRMH,SCR)
 Q
 ;
SC(PRMH,%SCRN) ;
 N II,PRM
 F II=1:1:$L(PRMH,"\") D
 .S PRM=$P(PRMH,"\",II) I $L(PRM) D
 ..N PRM1 S PRM1=$E(PRM) I PRM1="'" S PRM=$E(PRM,2,25)
 ..I PRM="TBIS" S @PRM=$G(@$$^W4PRM@("WEB","10BIS")) Q
 ..I PRM1="'" S @PRM='$G(@$$^W4PRM@("WEB",PRM)) Q
 ..S @PRM=$G(@$$^W4PRM@("WEB",PRM))
 Q
 ;
 ;
SAVE(PARAM) ;
 N (JB,%ARG,%REM,PARAM)
 D PUT^%W3DEB("W4PRMWEB-SAVE","PARAM=PARAM")
 S SCR=$P(PARAM,";")
 S PARAM=$P(PARAM,";",2,255)
 ;
 F II=1:1:$L(PARAM,";") D
 .N COUP S COUP=$P(PARAM,";",II)
 .N A,B S A=$P(COUP,"="),B=$P(COUP,"=",2)
 .Q:$E(A)'?1A  S @A=B
 ;
 N II,PRM,PRMH D PRMH
 ;
 F II=1:1:$L(PRMH,"\") S PRM=$P(PRMH,"\",II) I $L(PRM) D
 .N PRM1 S PRM1=$E(PRM) I PRM1="'" S PRM=$E(PRM,2,25)
 .I PRM="TBIS" S @$$^W4PRM@("WEB","10BIS")=$G(@PRM) Q
 .I PRM1="'" S @$$^W4PRM@("WEB",PRM)='$G(@PRM) Q
 .S @$$^W4PRM@("WEB",PRM)=$G(@PRM)
 ;
 S @$$^W4PRM@("WEB","SRVADDR")=$$SITE^W3MAIN
 Q 1
 ;
 ;
PRMH ;
 S PRMH="MSD\PSW\MKBL\TBIS\CIBUS\CPHON\MSH\FOOD\"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
