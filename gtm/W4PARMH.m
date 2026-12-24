W4PARMH ; -- PROTOCOL SHINUY MAHIRIM [ 11.12.25 12:50 ] [ 10.06.25 14:59 ] [ 
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$G(JB)
 D ^W4IN K %L1PC S SHL=""
 ;
 K %L1PC
 S %REPN="W4PARMH"
 S %REPN("PRTN")=$$^%W1JB
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 Q
 ;
 ;
DT ;
 I DT<METRH S OK=0 Q
 I DT>ADTRH S OK=2 Q
 S TRH=$$^%L1DC(DT,1)
 Q
 ;
PAR ;
 N A S A=$G(@GLOB)
 S x1=$J($P(A,"\",2),2,2)
 S x2=$J($P(A,"\",1),2,2)
 Q
 ;
GL() ; 
 Q $$^W4GL("PARMH") 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
