W4DMZPR(MEDAT,ADDAT) ; DOCH HAZMANOT; [ 19.03.21 11:39 ] [ 29.11.17 11:10 ] [ 27.11.17 13:41 ] 
 N (%ARG,JB,%REM,MEDAT,ADDAT,%REPN)
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 D ^W4IN
 D VRM K @VRM
 N D1,D2 ;
 S D1=$$^%L1DC(MEDAT,3),D2=$$^%L1DC(ADDAT,3)
 ;
 N NN
 F NN=D1:1:D2 I $D(@$$^W4REF@(NN)) D
 .N N1 S N1="" F  S N1=$O(@$$^W4REF@(NN,N1)) Q:N1=""  D
 ..S HZM=N1,SSUM=0 N MZ,PAR
 ..S %SCRN=HZSCR D GA^W4SCREF(HZSCR,$$^W4ORD_"(HZM)")
 ..Q:$$^W4MSL(NMB)
 ..I '$G(@$$^W4PRM@("MLZ")) K @$$^W4GL("P1MLZ")@(HZM) D PLU1
 ..
 ..S MZ="" F  S MZ=$O(@$$^W4GL("P1MLZ")@(HZM,MZ)) Q:MZ=""  D
 ...S PAR="" F  S PAR=$O(@$$^W4GL("P1MLZ")@(HZM,MZ,PAR)) Q:PAR=""  D
 ....N COLP,SUMP,A
 ....S COLP=$P($G(^(PAR)),"*"),SUMP=$P($G(^(PAR)),"*",2)
 ....S HNHP=$P($G(^(PAR)),"*",4)
 ....S SUGP=+$$SUG^W4P(PAR)
 ....S A=$G(@VRM@(MZ,SUGP,PAR))
 ....S $P(A,"*",1)=$P(A,"*",1)+COLP
 ....I $E(PAR,1,2)'="A-" S $P(A,"*",2)=$P(A,"*",2)+HNHP
 ....S $P(A,"*",3)=$P(A,"*",3)+SUMP
 ....S @VRM@(MZ,SUGP,PAR)=A
 ;
 K %L1PC
 S %REPN("MEDAT")=MEDAT,%REPN("ADDAT")=ADDAT
 S %REPN("DAT","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 S %REPN="W4MZPR"
 I $$^W4MTAW S %REPN="W4CSPR"
 Q:'$D(JB)
 K @$$^%W1GLPRM
 S @$$^%W1GLPRM@("BEGIN")=1
 M @$$^%W1GLPRM@("REPN")=%REPN
 D PUT^%W1PRM("HRFREP","w4dmzpr.jsp?JB="_JB)
 Q
 ;
PLU1 D PLU1^W4HZMPC
 Q
 ;
PAR N A S A=$G(@GLOB)
 S x1=$P(A,"*",1),x2=$P(A,"*",2),x3=$P(A,"*",3)-x2
 S PAR1=$$SHEM^W4P(PAR)
 Q
 ;
VRM ;
 D ^%W1PCVRM
 Q
 
 
 
 
