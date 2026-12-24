%L1MENU6 ; SUBROUTINE  ( 6 )  %L1MENU1  [ 04/17/94  1:05 PM ]
  S %S00="35,28,22,15,9,2",%LL=9
VRM ;
  S %STR(1)=MENU(90),%VERT=%L1M1("VRT"),%SM=35 D ^%L1SHA             ; 01
  S %VERT=%L1M1("VRT")+6,%SM0=$P(%S00,",",$S(%L1M1("KOL")<7:%L1M1("KOL"),1:6))      ; 02
  F NUM=1:1:$S(%L1M1("KOL")<7:%L1M1("KOL"),1:6) S %STR(1)=MENU(NUM),%SM=NUM-1*13+%SM0 D ^%L1SHA
  S %SM0=$P(%S00,",",$S(%L1M1("KOL")<13:%L1M1("KOL")-6,1:6))                ; 03
  I %L1M1("KOL")>6 S %VERT=%L1M1("VRT")+12 F NUM=7:1:$S(%L1M1("KOL")<13:%L1M1("KOL"),1:12) S %STR(1)=MENU(NUM),%SM=NUM-7*13+%SM0 D ^%L1SHA
  S %SM0=$P(%S00,",",%L1M1("KOL")-12)                                ; 04
  I %L1M1("KOL")>12 S %VERT=%L1M1("VRT")+18 F NUM=13:1:%L1M1("KOL") S %STR(1)=MENU(NUM),%SM=NUM-13*13+%SM0 D ^%L1SHA
LIN ;
  S %VERT=%L1M1("VRT")+3,$E(^VRM2($J,%VERT),40)=V21
  F I=%VERT+1:1:%L1M1("KOL")-1\6*6+%VERT+3 S:$D(^(I)) ^(I)=$E(^(I),1,39)_V1_$E(^(I),40,80) S $E(^(I),40)=V1
  I %L1M1("KOL")#2=0 F I=I+1:1:I+3 S ^(I)=$E(^(I),1,39)_" "_$E(^(I),40,80)
  I %L1M1("KOL")>6 S $E(^(%VERT+2),8,72)=$TR($J(" ",72-7)," ",G1)
  I %L1M1("KOL")>12 S $E(^(%VERT+8),8,72)=$TR($J(" ",72-7)," ",G1)
  I %L1M1("KOL")#6'=1 D
  .S STA=$S(%L1M1("KOL")#6=2:34,%L1M1("KOL")#6=3:28,%L1M1("KOL")#6=4:21,%L1M1("KOL")#6=5:15,1:8)
  .S $E(^(%VERT+2+(%L1M1("KOL")-1\6*6)),STA,80-STA)=$TR($J(" ",81-STA-STA)," ",G1)
  S STR=1,%LIN=%VERT+2 S %KKL=%L1M1("KOL") S:%L1M1("KOL")>6 %KKL=6 D 6
  I %L1M1("KOL")>6 D  S STR=2,%LIN=%VERT+2+6 S %KKL=%L1M1("KOL")-6 S:%L1M1("KOL")>12 %KKL=6 D 6
  .S $E(^(%LIN),40)=KR,$E(^(%LIN+1),40)=V1
  I %L1M1("KOL")>12 D  S STR=3,%LIN=%VERT+2+12 S %KKL=%L1M1("KOL")-12 D 6
  .S $E(^(%LIN),40)=KR,$E(^(%LIN+1),40)=V1
  Q
6  I %KKL=6 D
  .S $E(^(%LIN),40)=V11,$E(^(%LIN+1),40)=" "
  .S $E(^(%LIN),7)=UL,$E(^(%LIN),73)=UP
  .F I=20,33,47,60 S $E(^(%LIN),I)=VV
  .F I=7,20,33,47,60,73 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
5  I %KKL=5 D
  .S $E(^(%LIN),40)=KR ; ,$E(^(%LIN+1),40)=" "
  .S $E(^(%LIN),14)=UL,$E(^(%LIN),66)=UP
  .F I=27,53 S $E(^(%LIN),I)=VV
  .F I=14,27,40,53,66 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
4  I %KKL=4 D
  .S $E(^(%LIN),40)=V11,$E(^(%LIN+1),40)=" "
  .S $E(^(%LIN),20)=UL,$E(^(%LIN),60)=UP
  .S $E(^(%LIN),33)=VV,$E(^(%LIN),47)=VV
  .F I=20,33,47,60 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
3  I %KKL=3 D
  .S $E(^(%LIN),40)=KR
  .S $E(^(%LIN),27)=UL,$E(^(%LIN),53)=UP
  .F I=27,40,53 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
2  I %KKL=2 D
  .S $E(^(%LIN),40)=V11,$E(^(%LIN+1),40)=" "
  .S $E(^(%LIN),33)=UL,$E(^(%LIN),47)=UP
  .F I=33,47 S $E(^(%LIN+1),I)=V1,$E(^(%LIN+2),I)=V12
1  I %KKL=1 D
  .S $E(^(%LIN),40)=V1
  .S $E(^(%LIN+1),40)=V1,$E(^(%LIN+2),40)=V12
  Q
