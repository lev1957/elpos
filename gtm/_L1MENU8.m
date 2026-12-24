%L1MENU8 ; SUBROUTINE %L1MENU1  [ 04/17/94  1:05 PM ]
  S %S00="36,30,27,21,18,12,9,3",%LL=7
VRM ;
  S %STR(1)=MENU(90),%VERT=%L1M1("VRT"),%SM=36 D ^%L1SHA            ; 01
  S %VERT=%L1M1("VRT")+6,%SM0=$P(%S00,",",$S(%L1M1("KOL")<9:%L1M1("KOL"),1:8))      ; 02
  F NUM=1:1:$S(%L1M1("KOL")<9:%L1M1("KOL"),1:8) S %STR(1)=MENU(NUM),%SM=NUM-1*9+%SM0 D ^%L1SHA
  S %SM0=$P(%S00,",",$S(%L1M1("KOL")<17:%L1M1("KOL")-8,1:8))                ; 03
  I %L1M1("KOL")>8 S %VERT=%L1M1("VRT")+12 F NUM=9:1:$S(%L1M1("KOL")<17:%L1M1("KOL"),1:16) S %STR(1)=MENU(NUM),%SM=NUM-9*9+%SM0 D ^%L1SHA
  S %SM0=$P(%S00,",",%L1M1("KOL")-16)                               ; 04
  I %L1M1("KOL")>16 S %VERT=%L1M1("VRT")+18 F NUM=17:1:%L1M1("KOL") S %STR(1)=MENU(NUM),%SM=NUM-17*9+%SM0 D ^%L1SHA
LIN ;
  S %VERT=%L1M1("VRT")+3,$E(^VRM2($J,%VERT),40)=V21
  F I=%VERT+1:1:%L1M1("KOL")-1\8*6+%VERT+3 S:$D(^(I)) ^(I)=$E(^(I),1,38)_" "_V1_" "_$E(^(I),39,80) S $E(^(I),39,41)=" "_V1_" "
  I %L1M1("KOL")#2=0 F I=I+1:1:I+3 I $D(^(I)) S ^(I)=$E(^(I),1,38)_"   "_$E(^(I),39,80)
  I %L1M1("KOL")>8 S $E(^(%VERT+2),8,72)=$TR($J(" ",72-7)," ",G1)
  I %L1M1("KOL")>16 S $E(^(%VERT+8),8,72)=$TR($J(" ",72-7)," ",G1)
  I %L1M1("KOL")#8'=1 D
  .S STA=$S(%L1M1("KOL")#8=2:34,%L1M1("KOL")#8=3:31,%L1M1("KOL")#8=4:25,%L1M1("KOL")#8=5:22,%L1M1("KOL")#8=6:16,%L1M1("KOL")#8=7:13,1:7)
  .S $E(^(%VERT+2+(%L1M1("KOL")-1\8*6)),STA,80-STA)=$TR($J(" ",81-STA-STA)," ",G1)
  S STR=1,%LIN=%VERT+2 S %KKL=%L1M1("KOL") S:%L1M1("KOL")>8 %KKL=8 D 8
  I %L1M1("KOL")>8 D  S STR=2,%LIN=%VERT+2+6 S %KKL=%L1M1("KOL")-8 S:%L1M1("KOL")>16 %KKL=8 D 8
  .S $E(^(%LIN),40)=KR,$E(^(%LIN+1),40)=V1
  I %L1M1("KOL")>16 D  S STR=3,%LIN=%VERT+2+12 S %KKL=%L1M1("KOL")-16 D 8
  .S $E(^(%LIN),40)=KR,$E(^(%LIN+1),40)=V1
  Q
8  I %KKL=8 D
  .S $E(^(%LIN),40)=V11,$E(^(%LIN+1),40)=" "
  .S $E(^(%LIN),7)=UL,$E(^(%LIN),73)=UP
  .F I=16,25,34,46,55,64 S $E(^(%LIN),I)=VV
  .F I=7,16,25,34,46,55,64,73 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
7  I %KKL=7 D
  .S $E(^(%LIN),13)=UL,$E(^(%LIN),67)=UP
  .F I=22:9:58 S $E(^(%LIN),I)=VV
  .S $E(^(%LIN),40)=KR
  .F I=13:9:67 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
6  I %KKL=6 D
  .S $E(^(%LIN),40)=V11,$E(^(%LIN+1),40)=" "
  .S $E(^(%LIN),16)=UL,$E(^(%LIN),64)=UP
  .F I=25,34,46,55 S $E(^(%LIN),I)=VV
  .F I=16,25,34,46,55,64 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
5  I %KKL=5 D
  .S $E(^(%LIN),40)=KR ; ,$E(^(%LIN+1),40)=" "
  .S $E(^(%LIN),22)=UL,$E(^(%LIN),58)=UP
  .F I=31,49 S $E(^(%LIN),I)=VV
  .F I=22:9:58 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
4  I %KKL=4 D
  .S $E(^(%LIN),40)=V11,$E(^(%LIN+1),40)=" "
  .S $E(^(%LIN),25)=UL,$E(^(%LIN),55)=UP
  .S $E(^(%LIN),34)=VV,$E(^(%LIN),46)=VV
  .F I=25,34,46,55 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
3  I %KKL=3 D
  .S $E(^(%LIN),40)=KR
  .S $E(^(%LIN),31)=UL,$E(^(%LIN),49)=UP
  .F I=31,40,49 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
2  I %KKL=2 D
  .S $E(^(%LIN),40)=V11,$E(^(%LIN+1),40)=" "
  .S $E(^(%LIN),34)=UL,$E(^(%LIN),46)=UP
  .F I=34,46 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
1  I %KKL=1 D
  .S $E(^(%LIN),40)=V1
  .S $E(^(%LIN+1),40)=V1,$E(^(%LIN+2),40)=V12
  Q
