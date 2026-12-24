W4MAILMS(JB,DT) ; [ 11.05.20 06:25 ] [ 02.05.20 08:07 ] [ 01.05.20 18:25 ] 
 N (JB,%ARG,%REM,DT)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 D OPENFL ; --> FL
 D BODY(JB,DT)
 D CLOSEFL(FL)
 ;
 Q
 ;
 ;
PATH ;
 S PATH=$$FUNC^%LCASE($G(@$$^W4PRM@("MAILZ","PATH")))
 I PATH'="",$E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 Q
 ;
OPENFL ; --> FL
 N PATH D PATH
 S FL=PATH_"MS"_$ZD(DT,"YYMMDD")_".html"
 ;
 C FL:(DELETE)
 O FL:(WRITE:NEWVERSION)
 U FL
 Q
 ;
BODY(JB,DT) ;
 S (DT1,DT2)=DT
 S %REPN="W4DMSD"
 S GLPRM=$$^%W1GLPRM
 K @GLPRM
 S QUERY="mikix`z itl g""ec"
 S @GLPRM@("QUERY")=QUERY
 D SETPRMQ^%W1PC(QUERY)
 D ^%W1PCIN
 ;
 S @GLPRM@("CT",1)=0
 S @GLPRM@("CT",2)=0
 S @GLPRM@("MIUN",1)=1
 S @GLPRM@("MIUN",2)=2
 S @GLPRM@("FLDMIN")="HZM*SHAA"
 S @GLPRM@("REPN")=%REPN
 ;
 S @GLPRM@("VAL","CT1")=0
 S @GLPRM@("VAL","CT2")=0
 S @GLPRM@("VAL","METRHT")=DT1
 S @GLPRM@("VAL","ADTRHT")=DT2
 F J=1:1:11 D
 .S @GLPRM@("VAL","MEx"_J)=-99999999
 .S @GLPRM@("VAL","ADx"_J)=99999999
 ;
 D ^%W1PCP
 S %W1PC1("FL")=FL
 U FL
 W "<html><body><div align=""center"" dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(11)_""">",!
 D ^%W1PC1
 W "</div></body></html>",!
 Q
 ;
CLOSEFL(FL) ;
 N PATH C FL
 S PATH=$$FUNC^%LCASE($G(@$$^W4PRM@("MAILZ","PATH")))
 I PATH'="",$E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 S KOT="Restaurants-Day-Report-"_$ZD(DT,"DD.MM.YY")
 D CMD^W4MAILZ(FL,KOT)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
