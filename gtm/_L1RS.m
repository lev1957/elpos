%L1RS ;DJM;ROUTINE SAVE; [ 20.07.26 18:07 ] [ 05.03.21 12:43 ] [ 21.05.03 17:01 ] 
SELECT ;
 I $D(^%L1SAVE($J,"NAME")) S NAME=^("NAME"),ANS=2 K %ZR G S21
 U $P R !!,"SAVE DATE - 1, SAVE SET - 2 , SAVE NORMAL - 3 : ",ANS Q:ANS=""
 I ANS'=1,ANS'=2,ANS'=3 W *7," ???" G SELECT
 I ANS=3 K %ZR G RO1
 G:ANS=2 S2
 ;
 F  R !!,"HOW MANY DAYS:",NDAY Q:NDAY=""  Q:NDAY?1N.N  W *7," ???"
 G:NDAY="" SELECT
 S N=$H-NDAY-1 K %ZR S %ZR=0
 F  S N=$O(^%ERGS(N)) Q:N=""  S N1="" F  S N1=$O(^%ERGS(N,N1)) Q:N1=""  D
 .I $E(N1)'="^",N1'["." S %ZR(N1)=""
RO S N1="" F  S N1=$O(%ZR(N1)) Q:N1=""  S %ZR=%ZR+1
 U $P W !!?30,$$^%L1ZU(0),!!
 I $D(%ZR)>9 S %ZR0=$G(%ZR) S %ZR="?D" D help^%RSEL W ! S %ZR=%ZR0
 Q:'$D(%ZR)
RO1 U $P W !
 D
 .       n ctrap,exp s ctrap=$C(3),exc="zg "_$zl_":EXIT^%RO"
 .       i '$d(%zdebug) n $et s $et="zg "_$zl_":ERR^%RO" u $p:(ctrap=$c(3):exc="zg "_$zl_":EXIT^%RO")
 .       n ename,fl,l,lc,out,r,rn,rf,src,x,y,t1,%ZC,%ZD,%ZH
 .       s (fl,lc,r)=0,out=1
 .       d main
 Q
 ;
S2 K %ZR
 R !!,"  NAME :",NAME
 S %ZE=".m"
 D init^%RSEL
 I NAME="?" D  G S2
 .S (N,N0)="%RS" F I=1:1  S N=$O(^SHP(N)) Q:N=""  Q:N'[N0  W !,$P(N,N0,2)," ",$G(^(N)) I '(I#18) R "<>",Y Q:Y="."
 I '$D(^SHP("%RS"_NAME)) W *7," -- NOT EXIST !!! " G S2
S21 S N="" F  S N=$O(^SHP("%RS"_NAME,N)) Q:N=""  S %ZR=$G(^(N)) Q:%ZR=""  S rd=0 D work^%RSEL
 G RO
 ;
main
        s %ZR="" d CALL^%RSEL
        i %ZR=0 w !,"No routines selected" q
        f  d  q:$l(%ZD)
        . r !,"Output device: <terminal>: ",%ZD,!
        . i '$l(%ZD) s %ZD=$p q
        . i $E(%ZD)="." S %ZD="/home/gtmuser/ppj-transfer/"_$E(%ZD,2,255)
        . i %ZD="^" q
        . i %ZD="?" d  q
         . . w !!,"Select the device you want for output"
         . . w !,"If you wish to exit enter a carat (^)",!
         . . s %ZD=""
        . W "%ZD="_%ZD,!
        . i $zparse(%ZD)="" w "  no such device" s %ZD="" q
        . o %ZD:(newversion:recordsize=2**20:exception="g noopen"):0
        . i '$t  w !,%ZD," is not available" s %ZD="" q
        . q
noopen  . w !,$p($ZS,",",2,999),! c %ZD s %ZD=""
        q:%ZD="^"
        i 'fl d
        . r !,"Header Label: ",%ZH
        . r !,"Strip comments <No>?: ",%ZC
        . i $l(%ZC),"\YES"[("\"_$tr(%ZC,"yes","YES")) s %ZC=0
        . e  s %ZC=1
        w !
        d work^%RO
        q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
