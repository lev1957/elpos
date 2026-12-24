W1EXFL ; [ 29.12.24 12:05 ] [ 22.03.24 20:38 ] [ 08.03.24 14:17 ] 
 N (JB,%ARG,%REM,WHAT,WHERE)
 R !!,"SEARCH :",WHAT Q:WHAT=""
 R !,"WHERE :",WHERE
 W !!
 ;
 I '$G(JB) S JB=$$^%W1SsID("W1EXFL")
 ;
 S GL="^|"""_$$^W3MAIN_"""|NEWCSR1"
 S GLTMP=$$^W4MAIN("TMP")
 S GLEXFL="^|$$^W3MAIN|W1EXFL(+$H)"
 ;
 K @GLEXFL,@GLTMP
 ;
 S N=1
CYC S N=$O(@GL@(N)) G:N<1 ENDCYC D
 .I N<1 S N="" Q
 .S $ZT="G ER^W1EXFL"
 .S A=$G(^(N,1))
 .S REF=$P(A,"\",2) Q:REF=""  Q:REF'["/w4main.jsp"
 .S PAIL=$P(A,"\",4) Q:'PAIL
 .S IND=$P(A,"\",7) Q:IND=""
 .I $G(WHERE)'="",IND'[("ssh2"_WHERE) Q
 .S REF=$P(REF,"/",1,$L(REF,"/")-1)_"/w1exfl.jsp?FILE="_WHAT
 .
 .S FLOU="/home/www2order/w1exfl"_$$^W4MYDVN
 .C FLOU:(DELETE)
 .S CMD="curl -s -m 25 "_REF_" -o "_FLOU
 .
 .ZSY CMD
 .
 .Q:$ZSY
 .Q:'$$EXIST^%L1ZOS(FLOU)
 .Q:$$SIZE^%L1ZOS(FLOU)<100
 .
 .U 0 W N_" "_IND,!
 .C FLOU
 .
 .O FLOU:(REWIND:READONLY)
 .S OU="",SH=0,END=0
 .F  U FLOU R ST Q:$ZEOF  D  Q:END
 ..I ST["<body" D
 ...F  U FLOU R OU Q:$ZEOF  D  Q:END
 ....I OU["</body>"!(OU["</html>") S END=1 Q
 ....S SH=SH+1
 ....S @GLTMP@(IND,SH)=OU
 ....I OU["No such file or directory" S @GLTMP@(IND)=0 S END=1 Q
 ....I OU[$TR(WHAT,"*","") D
 .....I $G(@GLTMP@(IND))'=0 S @GLTMP@(IND)=1
 .....S END=1
 .C FLOU:(DELETE)
 G CYC
 ;
ENDCYC ;
 S @GLEXFL=WHAT
 S IND="" F  S IND=$O(@GLTMP@(IND)) Q:IND=""  I $G(^(IND))=1 D
 .M @GLEXFL@(IND)=@GLTMP@(IND)
 ;
 K @GLTMP ; ***
 S $ZT="",N="" Q
 ;
ER ;
 ;
 U 0 W N_": "_$ZS,!
 S ^|$$^W3MAIN|W1EXFL(+$H,"ER",N)=$ZS_"\"_$G(IND)
 G CYC
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
