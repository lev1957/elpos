W1RRNET(PROG,SSH) ; [ 29.12.24 12:05 ] [ 31.01.24 06:43 ] [ 30.01.24 21:11 ] 
 N (JB,%ARG,%REM,PROG,SSH)
 I '$G(JB) S JB=$$^%W1SsID("W1RR")
 ;
 I $L($G(SSH)) S SSH=$$FUNC^%LCASE(SSH)
 D GL
 S GLTMP=$$^W4MAIN("TMP")
 S GLRR="^|$$^W3MAIN|W1RR(+$H)"
 ;
 K @GLRR,@GLTMP
 ;
 S $ZT="G ER^W1RRNET"
 S N=1
 ;
CYC S N=$O(@GL@(N)) G:N<1 ENDCYC D SNDRR(N)
 G CYC
ENDCYC ;
 K @GLTMP
 S $ZT="",N=""
 Q
 ;
 ;
SNDRR(N) ;
 ;
 I N<1 S N="" Q
 D GL
 S A=$G(@GL@(N,1))
 S IND=$P(A,"\",7) Q:IND=""
 ;
 S REF=$P(A,"\",2) Q:REF=""  Q:REF'["/w4main.jsp"
 I $L($G(SSH)),IND'[("ssh2"_SSH) Q
 S PAIL=$P(A,"\",4) Q:'PAIL
 S REF=$P(REF,"/",1,$L(REF,"/")-1)_"/w1rr.jsp?JB="_JB_"&PROG="_PROG
 U 0 W !,N_" "_IND
 S FLOU="/home/www2order/w1rr"
 C FLOU:(DELETE)
 S CMD="curl -s -m 25 """_REF_""" -o "_FLOU
 ;
 ZSY CMD
 ;
 I $ZSY U 0 W " -- $ZSY="_$ZSY,! Q
 I '$$EXIST^%L1ZOS(FLOU) U 0 W " -- FLOU NOT EXIST",! Q
 ;
 C FLOU
 ;
 O FLOU:(REWIND:READONLY)
 S OU="",SH=0,END=0
 ;
 N OK S OK=0
 F  U FLOU R ST Q:$ZEOF  D  Q:END
 .;;U 0 W ST,!
 .I ST["<body" D
 ..F  U FLOU R OU Q:$ZEOF  D  Q:END
 ...I OU["</body>"!(OU["</html>") S END=1 Q
 ...I OU["Restored " S OK=1
 I 'OK S ^|$$^W3MAIN|W1RR(+$H,"NOK",PROG,N)=IND
 ;
 C FLOU:(DELETE)
 Q
 ;
 ;
ER ;
 U 0 W N_": "_$ZS,!
 S ^|$$^W3MAIN|W1RR(+$H,"ER",N)=$ZS_"\"_$G(IND)
 G CYC
 ;
 ;
GL ; 
 S GL="^|"""_$$^W3MAIN_"""|NEWCSR1"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
