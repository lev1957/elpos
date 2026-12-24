W4CLPLU(%L1D1,%L1D2) ;    [ 11.05.23 14:58 ] [ 06.04.23 04:34 ] [ 19.02.23 08:45 ] 
 N (JB,%ARG,%REM,%L1D1,%L1D2,P3S)
 D ^W4IN
 ;
 N GLPLU S GLPLU=$$^W4GL("PLUTOT")
 ;
 F DT=%L1D1:1:%L1D2 D
 .S DAT=$ZD(DT,"YYMMDD")
 .;;D PUT^%W1PRM("COMPDAT",DAT)
 .S DAT1=$E(DAT,1,4)
 .
 .S N="" F  S N=$O(@GLPLU@(DAT,MRK,N)) Q:N=""  D
 ..S A=$G(^(N))
 ..S COL=$P(A,"*"),SUM=$P(A,"*",2)
 ..S SUMHN=$P(A,"*",4),MIN=$P(A,"*",5)
 ..S ST=$G(@GLPLU@(DAT1,MRK,N))
 ..D MINST
 ..S @GLPLU@(DAT1,MRK,N)=ST
 ..S COL=COL-MIN
 ..I $$MLY^W4PRM,'$$NEWMLY^W3PRM D
 ...D ^W4MLY(MRK,DAT,N,-COL,$S('COL:SUM,1:SUM/COL),-SUMHN)
 .
 .K @GLPLU@(DAT,MRK)
 ;
 S N=%L1D1-1
 N P1DZ S P1DZ=$$^W4DZ
 I N>(P1DZ-1) S N=P1DZ-1
 ;
 ;
 F  S N=$O(@$$^W4GL("P1H")@(N)) Q:N=""  Q:N>%L1D2  D
 .;;S DTHZ=N
 .;;S DAT=$ZD(DTHZ,"YYMMDD")
 .S HZM="" F  S HZM=$O(@$$^W4GL("P1H")@(N,HZM)) Q:HZM=""  D
 ..S A=$G(@$$^W4GL("P1MLZ")@(HZM))
 ..K @$$^W4GL("P1MLZ")@(HZM)
 ..S:A @$$^W4GL("P1MLZ")@(HZM)=A
 ..;;D PLU1^W4HZMPC
 ..N W4MLREST S W4MLREST="C"
 ..N DTHZ S DTHZ=N D PLU11^W4HZMPC
 Q
 ;
MINST ;
 S $P(ST,"*",1)=$P(ST,"*",1)-COL
 S $P(ST,"*",2)=$P(ST,"*",2)-SUM
 S $P(ST,"*",4)=$P(ST,"*",4)-$G(SUMHN)
 S $P(ST,"*",5)=$P(ST,"*",5)-MIN
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
