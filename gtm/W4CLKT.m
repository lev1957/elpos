W4CLKT ; [ 11.10.26 16:30 ] [ 16.08.26 13:23 ] [ 07.03.23 17:58 ] 
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(@$$^W4PRM@("ALLHREQ")) D ^W4CLKS Q
 ;
 K %L1PC
 S %REPN("MEDAT")=MEDAT,%REPN("ADDAT")=ADDAT
 S %REPN("FLSLR")=FLSLR
 S %REPN("DAT","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 S %REPN="W4CLKT"
 I $$DELIS^W4PRM S %REPN="W4CLKT1"
 Q:'$D(JB)
 K @$$^%W1GLPRM
 S @$$^%W1GLPRM@("BEGIN")=1
 M @$$^%W1GLPRM@("REPN")=%REPN
 D PUT^%W1PRM("HRFREP","w4clkt.jsp?JB="_JB)
 Q
 ;
 ;
GET(JB,DAT11,DAT21,FLSLR) ;
 N (JB,%ARG,DAT11,DAT21,FLSLR)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S W4CLKT=""
 ;;S ^AA("W4CLKT-GET","DAT11")=DAT11
 ;;S ^AA("W4CLKT-GET","DAT21")=DAT21
 ;;S ^AA("W4CLKT-GET","FLSLR")=$G(FLSLR)
 D GET^W4CLKTOT
 ;;S ^AA("W4CLKT-GET","FINISH")=$H
 D PUT^%W1PRM("W4CLKT",1)
 Q
 ;
SH ;
 N ST S ST=$G(@GLOB)
 S STRING=$P(ST,"\")
 S STRING1=$P(ST,"\",2)
 I STRING<MESTRING!(STRING>ADSTRING) S OK=0 Q
 S SUG=$$KVZ^W4LEVPR(STRING)
 I SUG<MESUG!(SUG>ADSUG) S OK=0 Q
 S SUG1=$$KVZ1^W4LEVPR(STRING)
 ;;S ^AA("W4CLKT-SH","ST")=ST
 ;;S ^AA("W4CLKT-SH","GLOB")=GLOB
 N J F J=1:1:4 S @("x"_J)=$P(ST,"\",J+2)
 S x5=$P(ST,"\",20) 
 S x6=$P(ST,"\",21) 
 I '$$DELIS^W4PRM D
 .S x7=x1+x2+x3+x4+x5+x6
 I $$DELIS^W4PRM S x4=x4+x5+x6,x5=x1+x2+x3+x4
 ;
 I '$$DELIS^W4PRM D
 .F J=7:1:15 S @("x"_(J+1))=$P(ST,"\",J)
 ;
 I $$DELIS^W4PRM D
 .F J=5:1:15 S @("x"_(J+1))=$P(ST,"\",J+2)
 Q
 ;
 ;
DHOV(OV,MEDAT,ADDAT,FLSLR)
 N TO S TO="w4levtypreport.jsp?JB="_$G(JB)_"&MEDAT="_MEDAT_"&ADDAT="_ADDAT_"&MESTRING="_OV_"&ADSTRING="_OV_"&FLSLR="_$G(FLSLR)
 W " style=""cursor:pointer"
 W """"
 W " onClick=""ShowIfr('ifr','"_TO_"')"" "
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
