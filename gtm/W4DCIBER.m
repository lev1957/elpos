W4DCIBER(MEDAT,ADDAT) ; [ 11.04.24 05:22 ] [ 10.12.23 09:48 ] [ 
 N (JB,%ARG,%REM,MEDAT,ADDAT,%REPN)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^W4IN
 S D1=$$^%L1DC(MEDAT,3),D2=$$^%L1DC(ADDAT,3)
 ;
 S %REPN="W4DCIBER"
 S %REPN("PRTN")=$$^%W1JB
 S %REPN("METRH")=D1,%REPN("ADTRH")=D2
 S %REPN("METRH","VIEW")=1,%REPN("ADTRH","VIEW")=1
 S %REPN("DAT","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 ;
 D PUT^%W1PRM("HRFREP","w4dciber.jsp?JB="_JB)
END Q
 ;
NP ;
 N I
 ;;S ^AA("W4DCIBER-DT","GLOB",DT)=GLOB
 ;;S ^AA("W4DCIBER-DT","@GLOB",DT)=$G(@GLOB)
 F I=1:1:4 X "S x"_I_"="""_$P($G(@GLOB),"*",I+1)_""""
 Q
 
 
 
 
 
 
 
 
 
 
 
 
