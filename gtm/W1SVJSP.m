W1SVJSP(ST,ER) ; [ 17.06.26 10:50 ] [ 22.10.25 10:46 ] [ 20.10.25 16:46 ] 
 N (ST,ER)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S PROG=$P(ST,"<<>>")
 S TX=$P(ST,"<<>>",2,2000)
 ;
 S FILE=PROG
 ;;S ^AA("W1SVJSP","FILE")=FILE
 ;
 D RED1(FILE); --> S000($P) - OLD VERSION
 ;
 O FILE:(WRITE:NEWVERSION:REWIND)
 U FILE
 F I=1:1:$L(TX,"$10$") D
 .S T=$P(TX,"$10$",I)
 .S T=$TR(T,$C(13,10,27,8,9),"")
 .S T=$$CNWEB^%L1FRM(T)
 .W T,!
 .S ^S222($J,I)=T
 ;
 C FILE
 ;
 D SVCHN(FILE)
 Q
 ;
 ;
SVCHN(%PR) ;
 ;
 N DIR,%PROG,DIR,%L1DIR
 ;
 S %PROG=%PR
 I %PR["/" S %PROG=$P(%PR,"/",$L(%PR,"/"))
 S %PROG=$P(%PROG,".")_".jsp"
 S %L1DIR=$$DIR^%L1ED(%PR)
 K ^UTILITY($J),^TMPS111($J)
 M ^UTILITY($J,1,"[ NEW ]")=^S222($J)
 M ^UTILITY($J,2,"[ OLD ]")=^S000($P)
 S ^UTILITY($J,1)="[ NEW ]"
 S ^UTILITY($J,2)="[ OLD ]" D ^%L2RCMP
 S DIR=$ZGBLDIR I %L1DIR="/usr/local/mumps/" S DIR="/usr/local/mumps/mumps.gld"
 M ^[DIR]%ERGS(+$H,%PROG,$P($H,",",2))=^TMPS111($J)
 S ^[DIR]%ERGS(+$H,%PROG)=$$^%L1ZU(0)
 ;K ^S000($P),^S222($J),^TMPS111($J)
 Q
 ;
 ;
RED1(%PR) ;
 K ^S000($P)
 I '$$EXIST^%L1ZOS(%PR) Q
 S $ZT="g RNOOPEN"
 S %L1DIR=$$PATHJSP^%L1WEBJS
 I $L(%L1DIR),%PR'["/" D
 .I $E(%L1DIR,$L(%L1DIR))'="/" S %L1DIR=%L1DIR_"/"
 .S %PR=%L1DIR_%PR
 c %PR
 o %PR:(readonly:record=2048:rewind)
 S $ZT="g REOF"
 N I,X S I=0
 f  u %PR r X S I=I+1,^S000($P,I)=$TR(X,$C(9)," ")
REOF ;
 c %PR Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
