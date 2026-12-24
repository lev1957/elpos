W3MSH ; [ 01.03.11 01:40 ] [ 27.02.11 13:18 ] [ 26.02.11 23:59 ]
 N (%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^%L1TS
CYC ;
 ;
 D GL
 K @GL
 S %W1LNG="H"
 ;
 S DAT=$ZD($H,"YYMMDD")
 L +^W3MSH(DAT):2
 S K=0
 S ENDSMB=4
 S port=0,delim=$C(10)
 S timeout=3
 S dev="server$"_$j
 Open dev:(ZLISTEN=port_":TCP":DELIMITER=$c(10,58,13,10,58,27,95):ATTACH="server"):timeout:"SOCKET"
 U dev
 S ^DIMA($J,0)=$KEY
 Write /LISTEN(1)
 ;;set %ZNSock="",%ZNFrom=""
 WRITE /WAIT(timeout)
 I $KEY]"" S ^DIMA($J,2)=$KEY
 S ^DIMA="OK"
 S ^DIMA("KEY")=$KEY
 ;;S %ZNSock=$p($KEY,"|",2)
 S A=""
 ;;U dev:(SOCKET=%ZNSock)
 R *A:3
 S ^DIMA("A")=A
 W "OK",A,!
 C dev
 Q
 I $C(A)=">" D  S ST=""
 D SETST
 ;
 I $L(ST) D SETST
 ;
 L -^W3MSH(DAT)
 ;
 D ^W3MSHORD
 ;
 K @GL
 ;
 W RES
 Q
 ;
DCD(A) ;
 Q $TR(A,TS1,TSS)
 ;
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
 S GL="^[$$^W3MAIN]TMPMSH(MYDVN,UR)"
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
 S LI=$O(^W3MSH(DAT,999999),-1)+1
 ;S ^W3MSH(DAT,LI)=$E(ST1,1,800)
 ;S LI=LI+1
 ;S C=""
 ;F J=1:1:$L(ST1) S C=C_$A(ST1,J)_" "
 ;S ^W3MSH(DAT,LI)=$E(C,1,800)
 S B=$$DCD(ST1)
 S K=K+1,@GL@(K)=B
 S ^W3MSH(DAT,LI)=B
 Q
