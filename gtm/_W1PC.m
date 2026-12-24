%W1PC(%REPN) ;                                [ 19.03.25 14:11 ] [ 18.03.25 10:31 ] [ 16.03.25 18:15 ] 
 ;INPUT :%REPN - REPORT CODE
 ;       %REPN(... - REPORT PARAMETERS
 ;
 ;       %L1PC("SHEIL") - PROG FOR SHEILTA
 ;       %L1PC("SHEIL1") - DOP. ZAPROSY
 ;
 ;       ^rep(%REPN,"MIUN","PROG") - PROGR. VMESTO PROC. MIUN ( -> ^TREPK(%L3MYDVN))
 ;       ^rep(%REPN,"SIX") - GORIZ. COMM. FOR SIKUMIM
 ;
 ; I $D(^rep(%REPN,0,A,"OUT")),$D(^rep(%REPN,0,A,"M2")) X ^("M2") S OUTFL=@^rep(%REPN,0,A,"OUT") D SAVFL Q
 ; I $D(^rep(%REPN,0,A,"OUT")),$D(^rep(%REPN,0,A,"FILE")) D  Q
 ; .N FILE S FILE=^rep(%REPN,0,A,"FILE") S OUTFL=$G(@FILE@(INFL)) D SAVFL
 ;-------------------------------------------------------------------
BG ;
 K (%REPN,%L1PC,MAS,JB,%ARG,%REM)
 I %REPN["m" S %REPN=$P(%REPN,"m")
 Q
 ;
ISQUERY(STAM) ;
 I $G(%REPN)="" S %REPN=$G(@$$^%W1GLPRM("REPN")) I %REPN="" Q "NOREPN"
 D GLREP
 I $D(@GLREP@("QUERY")),$O(@GLREP@("QUERY",$O(@GLREP@("QUERY",""))))'="" Q 1
 Q 0
 ;
QUERYMN ;
 N GLREP D GLREP
 K MN N N,I S I=0
 I $G(NEWMENU),'$$NEWMENU^W4PRM K NEWMENU
 ;
 I '$G(NEWMENU) D
 .S I=I+1,MN(I)=$$^%W1DICT("BACK")
 ;
 S MA(I)=$$GET^W4STACK("REPBACK",1) ;;$$GETP^%W1PRM("REPBACK")
 I $$US^W4PRSMNU D
 .S MA(I)="Back()"
 ;
 S N="" F  S N=$O(@GLREP@("QUERY",N)) Q:N=""  D
 .S I=I+1,MN(I)=$$SPA^%L1FRM(N)
 .I MN(I)?1N.N." "."-".E D
 ..S MN(I)=$$CLR(MN(I))
 .S MA(I)="w1query.jsp?JB="_JB_"&QUERY="_$$CLWEB^%L1FRM(N)_"&FIRST=1"
 ;
 N ZERO S ZERO=1
 I '$$NEWMENU^W4PRM!$D(NONEWMENU) D
 .D WMN^%W1WEBMN(.MN,.MA,"",1)
 ;
 I $$NEWMENU^W4PRM,'$D(NONEWMENU) D
 .N MN1 M MN1=MN
 .N CUR,ZERO S CUR=0,ZERO=0
 .N MENU S MENU="-"
 .I $L($G(%ARG("REPN"))) S MENU="-^"_$$REPNAME^W4REP($G(%ARG("REPN")))
 .D BODYMENU^%W2WEBMN(MENU,1)
 ;
 Q
 ;
SETPRMQ(QUERY) ;
 I $G(QUERY)="" Q
 I $G(%REPN)="" Q
 M %REPN=@$$^%W1GLPRM@("REPN")
 D GLREP
 N I F I="MIUN","SIK0","CT","FLD0" D
 .S @GLREP@(I)=$G(@GLREP@("QUERY",QUERY,I))
 Q
 ;
V0 ;
 D ^%W1PCIN
 D SHEIL ; ----- VISV. SHEIL.
 D SAVE^%W1PCIN(JB)
 ;
 I $$KBVRT^W4PRM D ^W4KBABC
 Q
 ;
KAV S %STRING=""
 F JJ=1:1:3 S %STRING=%STRING_"-----------------------------------*"
 D SAVST S PRSUM=1
 Q
 ;
SHEIL D SHEIL^%W1PCS
 Q
 ;
LPT ;
  S %EROP=0 I $$^%L1DISP(USTR) Q
  S %DEV="USTR" D ^%L1LPT
  Q
 ;
SHEIL2 D SHEIL2^%W1PCS ;
 Q
SHEIL3 D SHEIL3^%W1PCS
 Q
 ;
SAVST S MONE=$O(@$$^W4MAIN("TREPK")@(999999),-1)+1
 S @$$^W4MAIN("TREPK")@(MONE)=%STRING
 S @$$^W4MAIN("TREPK")=MONE
 Q
GLREP ;
 S GLREP=$$^%W1GLREP
 Q
 ;
INIT ;
 K (JB,%ARG,%REM,%REPN)
 I '$G(%ARG("NOKILLPRM")) K @$$^%W1GLPRM
 K @$$^W4MAIN("TREP")
 K @$$^W4MAIN("TREPK")
 K @$$^W4MAIN("TMPREP")
 K @$$^W4MAIN("TMPREPB")
 Q
 ;
CLR(MN) ;
 N J F J=1:1 Q:$E(MN,J)'?1N&($E(MN,J)'=" ")&($E(MN,J)'="-")
 S MN=$E(MN,J,255)
 Q MN
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
