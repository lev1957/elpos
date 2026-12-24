%W1PCREP ; [ 08.11.21 08:29 ] [ 31.05.17 12:50 ] [ 05.01.13 09:45 ] 
 N (JB,%ARG,%REM)
 D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN")) D PUT^%W1PRM("PCFIRST",1)
 D KILL^%W1PRM("CURSORT") ; -- 8.11.21
 D PUT^%W1PRM("REPNAME",$$REPNAME^%W1PCS)
 ;
 N GLPRM S GLPRM=$$^%W1GLPRM
 K @GLPRM@("SIK")
 N N S N="" F  S N=$O(%ARG(N)) Q:N=""  D
 .I N?1"SIK"1N.N D
 ..S @GLPRM@("SIK",$E(N,4,10))=$S(%ARG(N)="on":1,1:0)
 ;;M ^AA("W1PCREP","SIK")=@GLPRM@("SIK")
 ;
 N MI,K S K=0
 S N="" F  S N=$O(@GLPRM@("MIUN",N)) Q:N=""  D
 .S MI(K)=$G(^(N))
 ;
 K @GLPRM@("CT")
 N N S N="" F  S N=$O(%ARG(N)) Q:N=""  D
 .I N?1"CT"1N.N D
 ..S @GLPRM@("CT",$E(N,3,5))=%ARG(N)
 Q
 
 
 
