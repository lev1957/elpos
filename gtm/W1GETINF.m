W1GETINF ; [ 29.12.24 12:05 ] [ 06.09.24 04:43 ] [ 08.03.24 18:56 ] 
 N (JB,%ARG,%REM,WHAT,SSH)
 I $L($G(SSH)) S SSH=$$FUNC^%LCASE(SSH)
 I '$G(JB) S JB=$$^%W1SsID("W1GETINF")
 ;
ZCMD R !!,"WATH :",WHAT Q:WHAT=""
 R !!,"TO <ALL>:",SSH I SSH="^" G ZCMD
 W !!,"RESULTS IN ^W1GETINF(+$H)",!!
 ;
 I $L($G(SSH)) S SSH=$$FUNC^%LCASE(SSH)
 S GL="^|"""_$$^W3MAIN_"""|NEWCSR1"
 S GLGI="^|$$^W3MAIN|W1GETINF(+$H)"
 ;
 S N=1
 S NOM=$O(@GLGI@(99999),-1)+1
 K @GLGI@(NOM)
 S @GLGI@(NOM)=WHAT
 ;
CYC S N=$O(@GL@(N)) G:N<1 ENDCYC D
 .I N<1 S N="" Q
 .S $ZT="G ER^W1GETINF"
 .S A=$G(^(N,1))
 .S REF=$P(A,"\",2) Q:REF=""  Q:REF'["/w4main.jsp"
 .S IND=$P(A,"\",7) Q:IND=""
 .;
 .I $L($G(SSH)),IND'[("ssh2"_SSH) Q
 .S PAIL=$P(A,"\",4) Q:'PAIL
 .S REF=$P(REF,"/",1,$L(REF,"/")-1)_"/w1getinf.jsp"
 .
 .S FLPRM="/home/www2order/w1getinf"_$$^W4MYDVN_".prm"
 .C FLPRM:(DELETE)
 .O FLPRM:(WRITE:NEWVERSION) U FLPRM
 . W "PRM="_WHAT
 .C FLPRM
 .S FLOU="/home/www2order/w1getinf"_$$^W4MYDVN
 .C FLOU:(DELETE)
 .S CMD="curl -s -m 25 -k -d@"_FLPRM_" '"_REF_"' -o "_FLOU
 .;
 .ZSY CMD
 .
 .Q:$ZSY
 .Q:'$$EXIST^%L1ZOS(FLOU)
 .
 .U 0 W N_" "_IND,!
 .C FLOU
 .
 .O FLOU:(REWIND:READONLY)
 .S OU="",SH=0,END=0
 .F  U FLOU R ST Q:$ZEOF  D  Q:END
 ..I ST["<body" D
 ...F  U FLOU R OU Q:$ZEOF  D  Q:END
 ....;
 ....I OU["</body>"!(OU["</html>") S END=1 Q
 ....I OU["<Success>1</Success>" D
 .....S SH=SH+1
 .....S @GLGI@(NOM,IND)=1
 .C FLOU:(DELETE)
 G CYC
ENDCYC ;
 ;
 S $ZT="",N="" Q
 ;
ER ;
 ;
 U 0 W N_": "_$ZS,!
 S ^|$$^W3MAIN|W1GETINF(+$H,"ER",N)=$ZS_"\"_$G(IND)
 G CYC
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
