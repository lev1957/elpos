W4PRMD ; [ 28.10.21 15:27 ] [ 21.08.20 15:47 ] [ 17.03.20 13:37 ] 
GET ;
 N II,PRM
 D PRMH
 F II=1:1:$L(PRMH,"\") D
 .S PRM=$P(PRMH,"\",II) I $L(PRM) D
 ..S @("X"_PRM)=$G(@$$^W4PRM@("X",PRM))
 ..S @("Z"_PRM)=$G(@$$^W4PRM@("Z",PRM))
 ;
 S @$$^W4PRM@("TOTNA")=1
 I $G(@$$^W4PRM@("TIPNO")) S @$$^W4PRM@("TIPNT")=1
 I $G(@$$^W4PRM@("TIPNT"))="" S @$$^W4PRM@("TIPNT")=1
 I '$D(@$$^W4PRM@("DOCHL")) S @$$^W4PRM@("DOCHL")=1
 ;
 F II="ZBIG","DOCHL","DOCHP","ZM","SGKVZ","Z2SHVA","TIPPS","TAWMSD","DMGRA","ZXBIT","ZDTLM","ZAUTOALW" D
 .S @II=$G(@$$^W4PRM@(II))
 ;
 S ZAUTO=$G(@$$^W4PRM@("ZAUTO"))
 ;
 S NSET=$G(@$$^W4PRM@("DOCHP","NSET"))
 S MIUN=$G(@$$^W4PRM@("DOCHP","SORT"))
 S DOCHY='$G(@$$^W4PRM@("NODOCHY"))
 S MLZZ='$G(@$$^W4PRM@("NOMLZZ"))
 S NOPCAUTO='$G(@$$^W4PRM@("NOPCAUTO"))
 ;
 S TIPNT=$S($G(@$$^W4PRM@("TIPNO")):3,$G(@$$^W4PRM@("TIPNT")):2,1:1)
 Q
 ;
 ;
SAVE(PARAM) ;
 N (JB,%ARG,%REM,PARAM)
 D PUT^%W3DEB("W4PRMD-SAVE","PARAM=PARAM")
 F II=1:1:$L(PARAM,";") D
 .N COUP S COUP=$P(PARAM,";",II)
 .N A,B S A=$P(COUP,"="),B=$P(COUP,"=",2)
 .Q:$E(A)'?1A  S @A=B
 ;
 D PRMH
 N II F II=1:1:$L(PRMH,"\") D
 .S PRM=$P(PRMH,"\",II) I $L(PRM) D
 ..S @$$^W4PRM@("X",PRM)=$G(@("X"_PRM))
 ..S @$$^W4PRM@("Z",PRM)=$G(@("Z"_PRM))
 ;
 F II="ZBIG","DOCHL","DOCHP","ZM","SGKVZ","Z2SHVA","TAWMSD","DMGRA","ZXBIT","ZDTLM","ZAUTOALW" D
 .S @$$^W4PRM@(II)=$G(@II)
 ;
 S @$$^W4PRM@("ZAUTO")=ZAUTOhr
 ;
 S @$$^W4PRM@("NOMLZZ")='$G(MLZZ)
 S @$$^W4PRM@("NODOCHY")='$G(DOCHY)
 S @$$^W4PRM@("NOPCAUTO")='$G(NOPCAUTO)
 S @$$^W4PRM@("DOCHP","NSET")=$G(NSET)
 S @$$^W4PRM@("DOCHP","SORT")=$G(MIUN)
 ;
 ;;S ^AA("TIPPD")=$$^W4TIPPD
 ;;S ^AA("TIPNT")=TIPNT
 D  ; -- W4TIPPD - WAS ; TIPNT - NOW --------------
 .I $$^W4TIPPD D  G SAVE1
 ..I TIPNT'=1 D  ; - RANSHE VHODIL SCHAS NET
 ...N LAST S LAST=$O(@$$^W4PRM@("NOTIP",""),-1)
 ...S @$$^W4PRM@("NOTIP",+$H_"-99999")=$H_$S(TIPNT=3:"\NO",1:"")
 ...;;I $P(LAST,"-",2)=($H-1) K @$$^W4PRM@("NOTIP",LAST)
 .;
 .I '$$^W4TIPPD D
 ..I TIPNT=1 D  Q  ; --- RANSHE NE VHODIL SCHAS VHODIT
 ...N LAST S LAST=$O(@$$^W4PRM@("NOTIP",""),-1) Q:LAST=""
 ...K @$$^W4PRM@("NOTIP",LAST)
 ...I $P(LAST,"-")'<$H Q
 ...S @$$^W4PRM@("NOTIP",$P(LAST,"-")_"-"_($H-1))=$H
 ..
 ..;-------------- RANSHE NE VHODIL I SHAS NE VHODIT ----------
 ..I TIPNT=3,$$^W4TIPMIN D  Q  ; --- RANSHE POKAZYVAL SCHAS NET
 ...N LAST S LAST=$O(@$$^W4PRM@("NOTIP",""),-1) Q:LAST=""
 ...K @$$^W4PRM@("NOTIP",LAST)
 ...I $P(LAST,"-")<$H D
 ....S @$$^W4PRM@("NOTIP",$P(LAST,"-")_"-"_($H-1))=$H
 ...S @$$^W4PRM@("NOTIP",+$H_"-99999")=$H_"\NO"
 ..
 ..I TIPNT=2,$$TIPNO^W4TIPPD D  Q  ; --- RANSHE NE POKAZYVAL SCHAS DA
 ...N LAST S LAST=$O(@$$^W4PRM@("NOTIP",""),-1) Q:LAST=""
 ...K @$$^W4PRM@("NOTIP",LAST)
 ...I $P(LAST,"-")<$H D
 ....S @$$^W4PRM@("NOTIP",$P(LAST,"-")_"-"_($H-1))=$H_"\NO"
 ...S @$$^W4PRM@("NOTIP",+$H_"-99999")=$H
 .
SAVE1 .I TIPNT=1 S @$$^W4PRM@("TIPNT")=0,@$$^W4PRM@("TIPNO")=0 Q
 .I TIPNT=2 S @$$^W4PRM@("TIPNT")=1,@$$^W4PRM@("TIPNO")=0 Q
 .S @$$^W4PRM@("TIPNT")=0,@$$^W4PRM@("TIPNO")=1 Q
 ;
 S @$$^W4PRM@("TIPPS")=$$INVH^%L1FRM(TIPPS)
 Q 1
 ;
PRMH ;
 S PRMH="HZM\HSB\LKH"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
