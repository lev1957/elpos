CCCCM ; CALCULATOR ; SHEER [ 16.12.03 10:18 ] [ 14.12.03 16:43 ] [ 01/18/93  2:08 PM ]
  D ^%L1C W %HBR K (%HBR,%ENG)
            ; KOD  SYMBOL KOD
            ; SYM  SYMBOL
  S LIN=1   ; LIN  SCREEN NUMBER LINE
  S IND=1   ; IND  GLOBAL NUMBER LINE
  S CALC=1  ; CALC CALCULATOR NUMBER ( 1/2 )
  S SIM="+" ; SIM  SIMAN
  S MIS=""  ; MIS  MISPAR
  S SUM=0   ; SUM  REZALT
  S TIP=3   ; TIP 1 - BBOD 1-SIM, 2 - BBOD 2-SIM, 3 - BBOD 1-MIS 4 - BBOD MIS
  S MAXL=$S($P>1:9,1:18) ; MAXL  MAX KOL-BO LIN B OKHE
  S APP=0   ; APP  + K KOOPD X
  S RRR=0   ;
  S POZ="W *27,""[""_YY_"";""_(XX+APP)_""H"""
SET ; FIRST SET
  ;         .  0  1  2  3  4  5  6  7  8  9  M
  S PAT3=",13,46,48,49,50,51,52,53,54,55,56,57,77,"
  S PAT4=",46,48,49,50,51,52,53,54,55,56,57,"
  S PAT11=",37,77,"
  S PAT1=",13,42,43,45,47,35,92,69,67,77,61,"
  ;  %     BK  *  +  -  /  #  \  E  C  M  =
  S HELP="E - d`ivi, ? - xb`n dbvd, N - xb`n iewip, C - itilg oeaygn, TAB - dxfg, H - dxfr"
  K ^CALC
START ;
  W #?34,"o e a y g n",!!
  W " dlert       jxr            d`vez        dlert       jxr            d`vez",!
  W *27,"[4;1;"_(MAXL+5)_";39b",*27,"[2;1;4;39b",*27,"[4;41;"_(MAXL+5)_";79b",*27,"[2;41;4;79b"
  ;W *8,$C(195),*27,"[37C",$C(180),*13,$C(195),*27,"[37C",$C(180)
  ;F XX=8,23,48,63 D
  .W *27,"[2;"_XX_"H"
  .W $C(194),*10,*8,$C(179),*10,*8,$C(193)
 ;  W *27,"[4;1;3;39b",*27,"[2;1;4;39b",*27,"[4;41;3;79b",*27,"[2;41;4;79b"
  W *27,"["_(MAXL+5)_";1H",!,HELP
  O 0:(0::::65)
0 W *27,"["_(4+LIN)_";"_($S(TIP<3:2+TIP,1:7+TIP)+APP)_"H"
  ;
MAIN ;
  W %ENG R *KOD W *27,7 S:KOD=61 KOD=43 S SYM=$C(KOD) ; W !,$ZB G MAIN
  I SYM="E"!(SYM="e")!(SYM="w") W %HBR G END
  I SYM="H"!(KOD=104)!(KOD=105)!(KOD=137) W *27,7 W %HBR G HELP
  I SYM="N"!(SYM="n") K M0,M1,M2,M3,M4,M5,M6,M7,M8,M9 G 63
  I KOD=8 G BS
  I KOD=9 G TAB
  I KOD=127 G DEL
  I SYM="C"!(SYM="c")!(SYM="a") W %HBR G CHAN
  I $ZB=4379 G BBERX
  I $ZB=4635 G BNIZ
  I $ZB=4891 G PRABO
  I $ZB=5147 G LEBO
  I SYM="?" G 63
  I SYM="m"!(SYM="v") S KOD=77,SYM="M"
  I TIP>4 G 4
  G @TIP
END ;
  W *27,"["_(MAXL+5)_";1H",!,*27,"J","  :     4 - d`ivi   3 - ycg xefdn   2 - jynd   1 - dqtcd                    "
  W *27,"["_(MAXL+5)_";1H",! R R#1 I R<1!(R>4) W *7 H 1 G END
  I R=1 G PRINT
  I R=2 W *27,"["_(MAXL+5)_";1H",!,HELP,*27,8 G MAIN
  I R=3 S RRR=1 D 63 G CCCCM+3
  W *7,*27,"["_(MAXL+5)_";1H" D ^%L1C
  Q
BBERX ;
  I IND=1 W *7 G MAIN
  I TIP>3 W *27,"["_(TIP-3)_"D" S TIP=3
  I LIN=1 S IND=IND-1,ST=IND,FN=IND+MAXL-1,YY=5,XX=$S(TIP<3:2+TIP,1:7+TIP) D CBET,POZ,READ D:CALC=1 IND G MAIN
  I IND>$ZP(^CALC(CALC,"")) S:MIS="" MIS=0 S ^CALC(CALC,IND)=SIM_","_MIS
  S LIN=LIN-1,IND=IND-1 D READ D:CALC=1 IND
  W *27,"A" G MAIN
  Q
READ ;
  S SIM=$P(^CALC(CALC,IND),","),MIS=$P(^(IND),",",2),SUM=$P($G(^(IND-1)),",",3)
  Q
BNIZ ;
  I '$D(^CALC(CALC,IND)) W *7 G MAIN
  I IND=$ZP(^CALC(CALC,"")) W *7 G MAIN
  I TIP>3 W *27,"["_(TIP-3)_"D" S TIP=3
  I LIN=MAXL S IND=IND+1,ST=IND-MAXL+1,FN=IND,YY=4+MAXL,XX=$S(TIP<3:2+TIP,1:7+TIP) D CBET,POZ,READ D:CALC=1 IND G MAIN
  S LIN=LIN+1,IND=IND+1 D READ D:CALC=1 IND
  W *27,"B" G MAIN
  Q
PRABO ;
  I TIP=2!(TIP=11)!(TIP>2&(TIP-2>$L(MIS)))!(TIP=1&(SIM'["M")) W *7 G MAIN
  S TIP=TIP+1 W *27,"C" G MAIN
  Q
LEBO ;
  I TIP=1!(TIP=3) W *7 G MAIN
  S TIP=TIP-1 W *27,"[D" G MAIN
  Q
TAB ;
  W *27,"["_(4+LIN)_";"_(3+APP)_"H" S TIP=1 G MAIN
  Q
BS ;
  I TIP=1!(TIP=3) W *7 G MAIN
  W *8 S TIP=TIP-1
  I TIP=1 S SIM="" W " ",*8 G MAIN
  I TIP>2 W $E(MIS,TIP-1,22),$J("",13-TIP) W *27,"["_(LIN+4)_";"_(TIP+7+APP)_"H" S MIS=$E(MIS,1,TIP-3)_$E(MIS,TIP-1,22) G MAIN
  Q
DEL ;
  I TIP=1 S SIM=$E(SIM,2) W SIM," ",*8 G MAIN
  I TIP=2 W " ",*8 S SIM=$E(SIM) G MAIN
  I TIP>2 W $E(MIS,TIP-1,22),$J("",13-TIP) W *27,"["_(LIN+4)_";"_(TIP+7+APP)_"H" S MIS=$E(MIS,1,TIP-3)_$E(MIS,TIP-1,22) G MAIN
  Q
CHAN ;
  I CALC=1 D  G 0
  .I $D(^CALC(2)) D
  ..W *27,"["_(MAXL+5)_";1H",!,*27,"J","k  :     ( l/k ) dpyn oeaykn zewpl                                           "
  ..W *27,"["_(MAXL+5)_";1H",! R R#1 S:R="" R="k" ; I R<1!(R>1) W *7 H 1 G CHAN+2
  ..W *27,"["_(MAXL+5)_";1H",!,HELP
  ..I R="k"!(R="F")!(R="f") K LIN2,IND2,TIP2,SIM2,MIS2,SUM2,^CALC(2) F I=5:1:MAXL+4 W *27,"["_I_";43H",*27,"[35X"
  .S LIN1=LIN,IND1=IND,TIP1=TIP,SUM1=SUM,SIM1=SIM,MIS1=MIS
  .S CALC=2,APP=40,LIN=$G(LIN2,1),IND=$G(IND2,1),TIP=$G(TIP2,3),SUM=$G(SUM2,0)
  .S SIM=$G(SIM2,"+"),MIS=$G(MIS2,"")
  I CALC=2 D  G MAIN
  .I TIP1>2 D
6 ..W *27,"["_(MAXL+5)_";1H",!,*27,"J","1  :    3 - z`vl    2 - ( M0 ) oexkifa xenyl   1 - xtqn xiardl               "
  ..W *27,"["_(MAXL+5)_";1H",! R R#1 S:R="" R=1 I R<1!(R>3) W *7 H 1 G 6
  ..W *27,"["_(MAXL+5)_";1H",!,HELP
  .S LIN2=LIN,IND2=IND,TIP2=TIP,SUM2=SUM,SIM2=SIM,MIS2=MIS
  .S SIM=SIM1,MIS=$S($G(R)=1:+$J(SUM,0,2),1:$G(MIS1)) I $G(R)=2 S M0=+$J(SUM,0,2)
  .S CALC=1,APP=0,LIN=$G(LIN1,1),IND=$G(IND1,1),TIP=$G(TIP1,3),SUM=$G(SUM1,0)
  .W *27,"["_(4+LIN)_";"_($S(TIP<3:2+TIP,1:10)+APP)_"H"
  .I TIP<3 S MIS="" Q
  .W MIS S TIP=3+$L(MIS),PN=11-$L(MIS) W *27,"["_PN_"X"
  Q
63 ;  ??????????
  W *27,7 W %HBR
  D:CALC=2 GET^%VIDEO("TEXT",0,1,40,24,2) D:CALC=1 GET^%VIDEO("TEXT",40,1,80,24,2)
  F I=2:1:23 W *27,"["_I_";"_(41-APP)_"H",*27,"[39X"
  S OKHO=MAXL+5 W *27,"[2;"_(41-APP)_";"_OKHO_";"_(79-APP)_"b"
  S STR=1,MM=0 F I=0:1:9 W *27,"["_(2+STR)_";"_(48-APP)_"H" I $D(@("M"_I)) S STR=STR+1,MM=MM+@("M"_I) W "M",I," = ",$J(@("M"_I),12)
  I STR>1 W *27,"["_(2+STR)_";"_(53-APP)_"H",*27,"[7m",$J(MM,12,2),*27,"[0m"," :  lkd jq"
  I 'RRR D
  .W *27,"["_OKHO_";1H",!,*27,"J","           <- ywn edylk  ugl        ",$S(STR=1:"wix oexkif"_$J("",30),1:$J("",40))
  .W *27,"["_OKHO_";1H",! R R#1
  I RRR,STR>1 D
633 .W *27,"["_OKHO_";1H",!,*27,"J","           : ( 0/1 )  xb`n iewip      "
  .W *27,"["_OKHO_";1H",! R R#1 I 10'[R W *7 G 633
  .I R=1 K M0,M1,M2,M3,M4,M5,M6,M7,M8,M9
  W *27,"["_OKHO_";1H",!,HELP
  D:CALC=2 PUT^%VIDEO("TEXT",0,1,40,24,2) D:CALC=1 PUT^%VIDEO("TEXT",40,1,80,24,2)  W *27,8 G:'RRR MAIN
  Q
1 ;
  I KOD=13&(SIM'="") G W
  ; I KOD=13&($D(^CALC(CALC,IND))) G W
  I KOD=56 S KOD=42 G S
  I KOD=95 S KOD=45 G S
  I KOD=46!(KOD=63)!(KOD=58)!(KOD=59)!(KOD=115)!(KOD=147) S KOD=47 G S
  I KOD=51 S KOD=35 G S
  I KOD=124 S KOD=92 G S
  I KOD=13!(PAT1'[(","_KOD_",")) W *7 G MAIN
S S SYM=$C(KOD)
  W SYM W:KOD'=77 "  " S SIM=SYM I KOD=77 S TIP=2 G MAIN
W W *27,"["_(4+LIN)_";"_(10+APP)_"H" S TIP=3 G MAIN
  Q
2 ;
  I KOD=13&($L(SIM)>1) G W
  I SYM'?1N W *7 G MAIN
  S YY=LIN+4,XX=10,SIM=SIM_SYM_"=",MIS=SUM,TIP=3+$L(MIS)
  W SYM_"=" X POZ W MIS G MAIN
  Q
3 ;
  I KOD=62!(KOD=117)!(KOD=149) S KOD=46,SYM=$C(KOD) G 31
  I KOD=63 S KOD=47,SYM=$C(KOD) G 31
  I KOD=13&($D(^CALC(CALC,IND))) G 4
  I KOD=13&('$D(^CALC(CALC,IND))) W *7 G MAIN
  I PAT3'[(","_KOD_",") W *7 G MAIN
31 W SYM S MIS=SYM_$E(MIS,2,22),TIP=4 G MAIN
  Q
4 ;
  I MIS="M",SYM'?1N G MAIN
  I MIS="M" S MIS="M"_SYM_"="_$G(@(MIS_SYM),0) W SYM,"=",$P(MIS,"=",2) S TIP=1 D PERE S SIM=$P($G(^CALC(CALC,IND),""),",") W *27,"["_(4+LIN)_";"_(3+APP)_"H" G MAIN
  I KOD=62!(KOD=117)!(KOD=149) S KOD=46,SYM=$C(KOD) G 40
  I KOD=63 S KOD=47,SYM=$C(KOD) G 40
  I KOD=58!(KOD=59)!(KOD=115)!(KOD=147) S KOD=47,SYM=$C(KOD) G 40
  I KOD=13 S TIP=1 D PERE S SIM=$P($G(^CALC(CALC,IND),""),",") W *27,"["_(4+LIN)_";"_(3+APP)_"H" G MAIN
  I KOD=37 S TIP=1,MIS=MIS_SYM W SYM D PERE W *27,"["_(4+LIN)_";"_(3+APP)_"H" G MAIN
  I KOD=77 S TIP=2 D PERE S SIM="M" W *27,"["_(4+LIN)_";"_(3+APP)_"H",SYM G MAIN
40 I PAT1[(","_KOD_",") S TIP=3 D PERE W *27,"["_(4+LIN)_";"_(3+APP)_"H" S SIM=SYM W SIM W *27,"["_(4+LIN)_";"_(10+APP)_"H" G MAIN
  I PAT4'[(","_KOD_",") W *7 G MAIN
41 I MIS_SYM?.9N!(MIS_SYM?.9N1".".2N) S MIS=$E(MIS,1,TIP-3)_SYM_$E(MIS,TIP-1,22),TIP=TIP+1 W SYM G MAIN
  W *7 G MAIN
  Q
PERE ;
  D COM,CB,GLO D:CALC=1 IND I LIN>MAXL S LIN=MAXL,ST=IND-MAXL+1,FN=IND-1 D CBET,CHIS
  Q:'$D(^CALC(CALC,IND))
  S LINO=LIN,INDO=IND I LIN>MAXL S LIN=MAXL
  F IPE=IND:1 Q:'$O(^CALC(CALC,IPE))  S SIM=$P(^CALC(CALC,IPE),","),MIS=$P(^(IPE),",",2) D COM D:LIN'>MAXL CB D GLO
  S LIN=LINO,IND=INDO D READ
  Q
COM ;   COMPUTE
  S OPER=MIS
  I KOD=37!(MIS["%") D  Q
  .I SIM="*" S SUM=SUM*MIS/100 Q
  .I SIM="+" S SUM=SUM*MIS/100+SUM Q
  .I SIM="-" S SUM=SUM-(SUM*MIS/100) Q
  .I SIM="/" Q:MIS=0  S SUM=SUM*100/MIS Q
  I SIM["M" S @($P(SIM,"="))=MIS Q
  I MIS["M" S OPER=$P(MIS,"=",2)
  I ",/,\,#,"[(","_SIM_",") I OPER=0 W *7,*7,*7 Q
  X "S SUM="_SUM_SIM_OPER
  Q
CB ;
  W *27,"["_(4+LIN)_";"_(26+APP)_"H" W $J(SUM,12,2)
  Q
GLO ;
  S ^CALC(CALC,IND)=SIM_","_MIS_","_SUM
  S LIN=LIN+1,IND=IND+1,MIS=""
  Q
CBET ;
  S COL="3,10,26",CEL="0,0,12",DRO="0,0,2"
  F ICB=ST:1:FN W *27,"["_(5-ST+ICB)_";"_(3+APP)_"H" W *27,"[35X" D
  .F P=1,2 W *27,"["_(5-ST+ICB)_";"_($P(COL,",",P)+APP)_"H" W $P(^CALC(CALC,ICB),",",P)
  .W *27,"["_(5-ST+ICB)_";"_(26+APP)_"H" W $J($P(^CALC(CALC,ICB),",",3),12,2)
  Q
CHIS ;
  W *27,"["_(6-ST+ICB)_";"_(3+APP)_"H" W *27,"[35X"
  Q
POZ ;
  W *27,"["_YY_";"_(XX+APP)_"H"
  Q
IND ;
  W *27,7,*27,"[1;1H",*27,"[7m",$J(IND,3)," ",*27,"[0m",*27,8
  Q
HELP ;
  D:CALC=2 GET^%VIDEO("TEXT",0,1,40,24,2) D:CALC=1 GET^%VIDEO("TEXT",41,1,80,24,2)
  F PAGE=0:1 D  Q:T="Q"
  .F I=1:1:MAXL S T=$P($T(H+I+(PAGE*MAXL)),";",2) Q:T="Q"  W *27,"["_(4+I)_";"_(42-APP)_"H" W:T'[":" T W:T[":" $P(T,":"),*27,"[7m"," :",$P(T,":",2),*27,"[0m"
  .I I<MAXL S TT=$P($T(H),";",2) F I=I:1:MAXL W *27,"["_(4+I)_";"_(42-APP)_"H",TT
  .W *27,"["_(MAXL+5)_";1H",!,*27,"J","  : < 1 >  1 - jynd,  2 - dxfg,  3 - d`ivi  "
  .W *27,"["_(MAXL+5)_";1H",! R R#1
  .I R=3 S T="Q" Q
  .I R=2 S PAGE=PAGE-2 D  S:T="Q" T="" Q
  ..I PAGE<-1 S PAGE=-1 W *7,"  dxfr dligz ",*27,"K" H 1
  .I T="Q"!($P($T(H+I+1+(PAGE*MAXL)),";",2)="Q") W *7,"  dxfr sq ",*27,"K" H 1 S PAGE=PAGE-1,T=""
  W *27,"["_(MAXL+5)_";1H",!,HELP
  D:CALC=2 PUT^%VIDEO("TEXT",0,1,40,24,2) D:CALC=1 PUT^%VIDEO("TEXT",41,1,80,24,2)  W *27,8 G MAIN
H ;                                    ;
  ;                           : dlert ;
  ;                       /   *   -   +;
  ;    7#2=1     #       7\2=3        \;
  ;                       oexkf  M9--M0;
  ;                                    ;
  ;                             : jxr ;
  ;                        123456789   ;
  ;                        123456789.  ;
  ;                        123456789.1 ;
  ;                        123456789.12;
  ;                                  .1;
  ;                                 .12;
  ;                              M0--M9;
  ;                : mifeg` mr zelert ;
  ;                      200 = mekq  m`;
  ;           *         10%       =  20;
  ;           +         10%       = 220;
  ;           -         10%       = 180;
  ;Q
  Q
PRINT ;
  O 3 U 3
  W ! D ^%D W "       " D ^%T W !
  W "---------------------------------------",!
  W " dlert       jxr            d`vez      ",!
  W "---------------------------------------",!
  F I=1:1 Q:'$D(^CALC(1,I))  W $P(^(I),","),?10,$P(^(I),",",2),?25,$J($P(^(I),",",3),12,2),!
  W # C 3 U 0:(0::::65) G END
