W1DFNET ; [ 29.12.24 12:05 ] [ 08.03.24 14:17 ] [ 14.01.24 16:45 ] 
 N (JB,%ARG,%REM)
 I '$G(JB) S JB=$$^%W1SsID("W1DF")
 ;
 S GL="^|"""_$$^W3MAIN_"""|NEWCSR1"
 S GLTMP=$$^W4MAIN("TMP")
 S GLDF="^|$$^W3MAIN|W1DF(+$H)"
 ;
 K @GLDF,@GLTMP
 ;
 S N=1
CYC S N=$O(@GL@(N)) G:N<1 ENDCYC D
 .I N<1 S N="" Q
 .S $ZT="G ER^W1DFNET"
 .S A=$G(^(N,1))
 .S REF=$P(A,"\",2) Q:REF=""  Q:REF'["/w4main.jsp"
 .S PAIL=$P(A,"\",4) Q:'PAIL
 .S IND=$P(A,"\",7) Q:IND=""
 .S REF=$P(REF,"/",1,$L(REF,"/")-1)_"/w1df.jsp"
 .
 .S FLOU="/home/www2order/w1df"_$$^W4MYDVN
 .C FLOU:(DELETE)
 .S CMD="curl -s -m 25 "_REF_" -o "_FLOU
 .;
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
 ....I OU["Filesystem" Q
 ....S SH=SH+1
 ....S @GLTMP@(IND,SH)=OU
 .C FLOU:(DELETE)
 G CYC
ENDCYC ;
 S IND="" F  S IND=$O(@GLTMP@(IND)) Q:IND=""  D
 .S OK=0
 .S N="" F  S N=$O(@GLTMP@(IND,N)) Q:N=""  D  Q:OK
 ..S ST=$G(^(N))
 ..S ST=$$SP1^%L1FRM(ST)
 ..I $P(ST," ",5)>90 S OK=1
 .I OK M @GLDF@(IND)=@GLTMP@(IND)
 ;
 K @GLTMP ; ***
 S $ZT="",N="" Q
 ;
ER ;
 ;
 U 0 W N_": "_$ZS,!
 S ^|$$^W3MAIN|W1DF(+$H,"ER",N)=$ZS_"\"_$G(IND)
 G CYC
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
