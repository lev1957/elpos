W1VERDAT ; [ 07.08.25 12:01 ] [ 29.12.24 12:05 ] [ 07.01.24 16:31 ] 
 S GL="^|"""_$$^W3MAIN_"""|NEWCSR1"
 K ^|$$^W3MAIN|W1VERDAT(+$H)
 ;
 S $ZT="G ER^W1VERDAT"
 S N=1
CYC S N=$O(@GL@(N)) G:N<1 END D
 .I N<1 S N="" Q
 .S A=$G(^(N,1))
 .S REF=$P(A,"\",2) Q:REF=""  Q:REF'["/w4main.jsp"
 .I $P(A,"\",4)'=1 Q
 .S REF=$P(REF,"/",1,$L(REF,"/")-1)_"/w1flp.jsp"
 .S FLOU="/home/www2order/w4spxflp"
 .;;I $$EXIST^%L1ZOS(FLOU) ZSY "rm "_FLOU
 .C FLOU:(DELETE)
 .S CMD="curl -k -s -m 25 -d'FL=/home/gtmuser/W.R' "_REF_" -o "_FLOU
 .;
 .ZSY CMD
 .I '$$EXIST^%L1ZOS(FLOU) S ^|$$^W3MAIN|W1VERDAT(+$H,"ER",N)="FLOU NOTEXIST" Q
 .I $$SIZE^%L1ZOS(FLOU)<10 S ^|$$^W3MAIN|W1VERDAT(+$H,"ER",N)="FLOU 0" Q
 .I $ZSY S ^|$$^W3MAIN|W1VERDAT(+$H,"ER",N)="ZSY="_$ZSY Q
 .I $ZSY=0 D
 ..U 0 W N,!
 ..O FLOU:(REWIND:READONLY)
 ..S OU="",OK=0
 ..F  U FLOU R ST Q:$ZEOF  D  Q:$L(OU)
 ...I ST["<body" D
 ....R OU I $P(OU,"^",3) D
 .....S $P(@GL@(N,1),"\",3)=$ZD($P(OU,"^",3),"DD.MM.YY") S OK=1
 ..C FLOU:(DELETE)
 ..I 'OK S ^|$$^W3MAIN|W1VERDAT(+$H,"ER",N)="OK=0" Q
 G CYC
END ;
 S $ZT="",N="" Q
 ;
ER ;
 U 0 W N_": "_$ZS,!
 S ^|$$^W3MAIN|W1VERDAT(+$H,"ER",N)=$ZS
 G CYC
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
