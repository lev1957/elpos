W3CIB ; [ 25.02.12 15:06 ] [ 26.04.11 17:12 ] [ 21.04.11 17:51 ]
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^%L1TS
CYC ;
 ;
 D GL
 K @GL
 S %W1LNG="H"
 ;
 S DAT=$ZD($H,"YYMMDD")
 L +^W3CIB(DAT):2
 S K=0
 S ENDSMB=4
 ;
 S ^LLL($J)=0
 U 0 S ST=""
 ;
 F  R *A:1 Q:A>-1
 ;
 S ST=$C(A)
 F  R *A:1 Q:A=ENDSMB  Q:A=-1  D
 .S ST=ST_$C(A)
 .I $C(A)=">" D  S ST=""
 ..D SETST
 ;
 S ^LLL($J)=.1
 I $L(ST) D SETST
 ;
 S ^LLL($J)=.2
 L -^W3CIB(DAT)
 ;
 S ^LLL($J)=1
 ;
 D ^W3CIBORD
 ;
 S ^LLL($J)=2_";"_$G(RES)_";"_$H
 K @GL
 ;
 S RES=RES_$C(13)
 U $P:(NOWRAP:NOWRAP)
 W RES,!,#
 Q
 ;
DCD(A) ;
 N J,B,CHR
 S B="",J=0
DCDC S J=J+1 I J>$L(A) G DCDE
 S CHR=$A(A,J)
 I CHR'=215 D  G DCDC
 .S B=B_$C(CHR)
 S J=J+1 I J>$L(A) G DCDE
 S CHR=$A(A,J)
 S B=B_$C(CHR-16)
 G DCDC
DCDE ;
 Q B
 ;
GL ;
 S GL="^[$$^W3MAIN]TMPCIB(MYDVN,UR)"
 S MYDVN=$J ;$$^%L3MYDVN
 S UR=1
 Q
SETST ;
 I ST="" Q
 N ST1
 S ST1=ST
 I ST["<" S ST1=$P(ST,"<") D SETST1 S ST1="<"_$P(ST,"<",2,200)
 D SETST1
 Q
SETST1 ;
 I ST1="" Q
 N B,C,LI,J
 S LI=$O(^W3CIB(DAT,999999),-1)+1
 S B=$$DCD(ST1)
 S B=$TR(B,$C(13,10),"")
 S K=K+1,@GL@(K)=B
 S ^W3CIB(DAT,LI)=B
 Q
