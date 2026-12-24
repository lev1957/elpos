CCCCM ; CALCULATOR ; SHEER [ 03/07/94 12:45 PM ]
  D ^%L1C W %HBR ; K (%HBR,%ENG,%UPRCOD,%chista,%chists,%POSIC,%POSIC1,%OPT)
            ; KOD  SYMBOL KOD
            ; SYM  SYMBOL
  S LIN=1   ; LIN  SCREEN NUMBER LINE
  S IND=1   ; IND  GLOBAL NUMBER LINE
  S CALC=1  ; CALC CALCULATOR NUMBER ( 1/2 )
  S SIM="+" ; SIM  SIMAN
  S MIS=""  ; MIS  MISPAR
  S SUM=0   ; SUM  REZALT
  S TIP=3   ; TIP 1 - BBOD 1-SIM, 2 - BBOD 2-SIM, 3 - BBOD 1-MIS 4 - BBOD MIS
  S MAXL=$S($P=1:18,%OPT=65:18,1:9),OKHO=MAXL+5 ; MAXL  MAX KOL-BO LIN B OKHE
  S APP=0   ; APP  + K KOOPD X
  S RRR=0,STR=1,STR1=0
  S POZ="W *27,""[""_YY_"";""_(XX+APP)_""H"""
SET ; FIRST SET
  ;        BK  -  .  0  1  2  3  4  5  6  7  8  9  M  G
  S PAT3=",13,45,46,48,49,50,51,52,53,54,55,56,57,77,71,"
  S PAT4=",46,48,49,50,51,52,53,54,55,56,57,"
  S PAT11=",37,77,"
  S PAT1=",13,42,43,45,47,35,92,69,67,77,61,71,81"
  ;  %     BK  *  +  -  /  #  \  E  C  M  =  G  Q
  S HELP="ESC - d`ivi ? - xb`n zbvd ; N - xb`n, C - jqn :iewip  Q - itilg oeaygn  H - dxfr"
  K ^CALC($P) ; --- 65
  X %chista W *27,"[1;35H","o e a y g n"
  D START G MAIN
  Q
START ;
  W *27,"[3;1H"
  W " dlert       jxr            d`vez        dlert       jxr            d`vez     ",!
  I %OPT'=65 D
  .W *27,"[4;1;"_(MAXL+5)_";39b",*27,"[2;1;4;39b",*27,"[4;41;"_(MAXL+5)_";79b",*27,"[2;41;4;79b"
  .W *8,$C(195),*27,"[37C",$C(180),*13,$C(195),*27,"[37C",$C(180)
  .F XX=8,23,48,63 D
  ..W *27,"[2;"_XX_"H"
  ..W $C(194),*10,*8,$C(179),*10,*8,$C(193)
  I %OPT=65 D
  .; ON GRAF  $C(27,40,48)=*27,"(0"  ---  OFF GRAF  $C(27,40,66)=*27,"(B"
  .I %TYPCRT["VT" W *27,"(0"
  .F I=2,4,MAXL+5 W *27,"["_I_";1H" W $TR($J(" ",79)," ","q")
  .F %YY=3:1:MAXL+5 F %XX=1,39,41,79 X %POSIC1 W "x"
  .S %YY=2 F %XX=1,41 X %POSIC1 W "l"
  .S %YY=2 F %XX=39,79 X %POSIC1 W "k "
  .S %YY=4 F %XX=1,41 X %POSIC1 W "t"
  .S %YY=4 F %XX=39,79 X %POSIC1 W "u "
  .S %YY=MAXL+5 F %XX=1,41 X %POSIC1 W "m"
  .S %YY=MAXL+5 F %XX=39,79 X %POSIC1 W "j "
  .F XX=8,23,48,63 D
  ..W *27,"[2;"_XX_"H"
  ..W $C(119),*10,*8,$C(120),*10,*8,$C(118)
  .I %TYPCRT["VT" W *27,"(B"
  W *27,"["_(MAXL+5)_";1H",! D HELP
0 W *27,"["_(4+LIN)_";"_($S(TIP<3:2+TIP,1:7+TIP)+APP)_"H"
  Q
MAIN ;
  W %ENG R *KOD W *27,7 S:KOD=61 KOD=43 S SYM=$C(KOD)
  I SYM="E"!(SYM="e")!(SYM="w") W %HBR G END
  I SYM="H"!(KOD=104)!(KOD=105)!(KOD=137) W *27,7 W %HBR D ^%L1CALCH,START,VID G MAIN
  I SYM="N"!(SYM="n") G NNN
  I SYM="C"!(SYM="c")!(SYM="a") W %HBR G CLEAR
  I SYM="Q"!(SYM="q") W %HBR G CHAN
  I SYM="?" D 63 S SYM="L" D 63 D START,VID G MAIN
  I SYM="m"!(SYM="v") S KOD=77,SYM="M"
  I SYM="g"!(SYM="r") S KOD=71,SYM="G"
  I KOD=8 G BS
  I KOD=127 G DEL
  S ZB=$ZB R *R1:0 I R1>0 S ZB=$S(ZB=0:0_R1,1:R1) ; --- 0_R1
  R *R1:0 I R1>0 S ZB=ZB_R1
  I $D(%UPRCOD(ZB)),"TAB,VVERX,VNIZ,PRAVO,LEVO,PGUP,PGDN,ESC"[%UPRCOD(ZB) G @%UPRCOD(ZB)
  I TIP>4 G 4
  G @TIP
ESC ;
  I TIP>2 G TAB
  W %HBR G END
HELP ;
  U $P:(NOECHO:NOWRAP) F F=1:1:$L(HELP) S EE=$E(HELP,F) W:"ESC?NTABHQ"[EE *27,"[7m" W EE,*27,"[0m" S %X=0 ; W:"E?NCTABHQ"[EE *27,"[0m" S %X=0
  Q
END ;
  W *27,"["_(MAXL+5)_";1H",!,*27,"[J","  :     4 - d`ivi   3 - ycg xefgn   2 - jynd   1 - dqtcd "
  W *27,"["_(MAXL+5)_";1H",! R R#1 I R<1!(R>4) W *7 H 1 G END
  I R=1 G PRINT
  I R=2 W *27,"["_(MAXL+5)_";1H",! D HELP W *27,8 G MAIN
  I R=3 S RRR=1 D 63 G CCCCM+3
  W *7,*27,"["_(MAXL+5)_";1H" D ^%L1C
  Q
VVERX ;
  I IND=1 W *7 G MAIN
  I TIP=2 W *27,"[D" S TIP=1
  I TIP>3 W *27,"["_(TIP-3)_"D" S TIP=3
  I LIN=1 S IND=IND-1,ST=IND,FN=IND+MAXL-1,YY=5,XX=$S(TIP<3:2+TIP,1:7+TIP) D  G MAIN
  .S:'$D(^CALC($P,CALC,FN)) FN=$ZP(^CALC($P,CALC,""))
  .D CBET,POZ,READ D:CALC=1 IND
  S LIN=LIN-1,IND=IND-1 D READ D:CALC=1 IND
  W *27,"[A" G MAIN
  Q
PGUP ;
  I IND'>LIN W *7 G MAIN
  S TIP=1,LIN=1,IND=MAXL*(IND-MAXL\MAXL)+1
  S ST=IND,FN=IND+MAXL-1,YY=5,XX=$S(TIP<3:2+TIP,1:7+TIP) D CBET,POZ,READ D:CALC=1 IND G MAIN
  Q
PGDN ;
  I '$D(^CALC($P,CALC,IND\MAXL+1*MAXL+1)) W *7 G MAIN
  S TIP=1,LIN=1,IND=IND\MAXL+1*MAXL+1
  S ST=IND,FN=IND+MAXL-1,YY=5,XX=3 S:'$D(^CALC($P,CALC,FN)) FN=$ZP(^CALC($P,CALC,""))
  F ICB=1:1:MAXL-1 W *27,"["_(5+ICB)_";"_(3+APP)_"H" W *27,"[36X"
  D CBET,POZ,READ D:CALC=1 IND G MAIN
  Q
READ ;
  I '$D(^CALC($P,CALC,IND)) S (SIM,MIS,SUM)="" Q
  S SIM=$P(^CALC($P,CALC,IND),","),MIS=$P(^(IND),",",2),SUM=$P($G(^(IND-1)),",",3)
  Q
VNIZ ;
  I '$D(^CALC($P,CALC,IND)) W *7 G MAIN
  I IND=$ZP(^CALC($P,CALC,"")) W *7 G MAIN
  I TIP=2 W *27,"[D" S TIP=1
  I TIP>3 W *27,"["_(TIP-3)_"D" S TIP=3
  I LIN=MAXL S IND=IND+1,ST=IND-MAXL+1,FN=IND,YY=4+MAXL,XX=$S(TIP<3:2+TIP,1:7+TIP) D CBET,POZ,READ D:CALC=1 IND G MAIN
  S LIN=LIN+1,IND=IND+1 D READ D:CALC=1 IND
  W *27,"[B" G MAIN
  Q
PRAVO ;
  I TIP=2!(TIP=14)!(TIP>2&(TIP-2>$L(MIS)))!(TIP=1&((SIM'["M"&(SIM'["G")))) W *7 G MAIN
  S TIP=TIP+1 W *27,"[C" G MAIN
  Q
LEVO ;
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
  I TIP>2 W $E(MIS,TIP-1,22),$J("",15-TIP) W *27,"["_(LIN+4)_";"_(TIP+7+APP)_"H" S MIS=$E(MIS,1,TIP-3)_$E(MIS,TIP-1,22) G MAIN
  Q
DEL ;
  I TIP=1 S SIM=$E(SIM,2) W SIM," ",*8 G MAIN
  I TIP=2 W " ",*8 S SIM=$E(SIM) G MAIN
  I TIP>2 W $E(MIS,TIP-1,22),$J("",15-TIP) W *27,"["_(LIN+4)_";"_(TIP+7+APP)_"H" S MIS=$E(MIS,1,TIP-3)_$E(MIS,TIP-1,22) G MAIN
  Q
CLEAR ;
  W *27,7
  W *27,"["_(MAXL+5)_";1H",!,*27,"[J","k  :     ( l/k ) oeaykn zewpl "
  W *27,"["_(MAXL+5)_";1H",! R R#1 S:R="" R="k"
  W *27,"["_(MAXL+5)_";1H",! D HELP
  W *27,8 I R'="k"&(R'="F") G MAIN
  S LIN=1,IND=1,MIS="",SIM="+",TIP=3,SUM=0 K ^CALC($P,CALC) D:CALC=1 IND
  F ICB=1:1:MAXL W *27,"["_(4+ICB)_";"_(3+APP)_"H" W *27,"[36X"
  W *27,"[5;"_(10+APP)_"H"
  G MAIN
  Q
CHAN ;
  S STO=IND-LIN+1
  I CALC=1 D  D 0 G MAIN
  .I $D(^CALC($P,2)) D
  ..W *27,"["_(MAXL+5)_";1H",!,*27,"[J","k  :     ( l/k ) dpyn oeaykn zewpl "
  ..W *27,"["_(MAXL+5)_";1H",! R R#1 S:R="" R="k"
  ..W *27,"["_(MAXL+5)_";1H",! D HELP
  ..I R="k"!(R="F")!(R="f") K LIN2,IND2,TIP2,SIM2,MIS2,SUM2,^CALC($P,2) F I=5:1:MAXL+4 W *27,"["_I_";43H",*27,"[36X"
  .S LIN1=LIN,IND1=IND,TIP1=TIP,SUM1=SUM,SIM1=SIM,MIS1=MIS
  .S CALC=2,APP=40,LIN=$G(LIN2,1),IND=$G(IND2,1),TIP=$G(TIP2,3),SUM=$G(SUM2,0)
  .S SIM=$G(SIM2,"+"),MIS=$G(MIS2,"")
  I CALC=2 D  G MAIN
  .I TIP1>2 D
6 ..W *27,"["_(MAXL+5)_";1H",!,*27,"[J","1  :    3 - z`vl    2 - ( M0 ) oexkifa xenyl   1 - xtqn xiardl "
  ..W *27,"["_(MAXL+5)_";1H",! R R#1 S:R="" R=1 I R<1!(R>3) W *7 H 1 G 6
  ..W *27,"["_(MAXL+5)_";1H",! D HELP
  .S LIN2=LIN,IND2=IND,TIP2=TIP,SUM2=SUM,SIM2=SIM,MIS2=MIS
  .S SIM=SIM1,MIS=$S($G(R)=1:+$J(SUM,0,2),1:$G(MIS1)) I $G(R)=2 S M0=+$J(SUM,0,2)
  .S CALC=1,APP=0,LIN=$G(LIN1,1),IND=$G(IND1,1),TIP=$G(TIP1,3),SUM=$G(SUM1,0)
  .W *27,"["_(4+LIN)_";"_($S(TIP<3:2+TIP,1:10)+APP)_"H"
  .I TIP<3 S MIS="" Q
  .W MIS S TIP=3+$L(MIS),PN=11-$L(MIS) W *27,"["_PN_"X"
  Q
63 ;  ???
  W *27,7 W %HBR
  ; D:CALC=2 GET^%VIDEO(.TEXT,0,1,40,23,2) D:CALC=1 GET^%VIDEO(.TEXT,40,1,80,23,2)
  F I=2:1:23 W *27,"["_I_";"_(41-APP)_"H",*27,"[39X"
  W *27,"[2;"_(41-APP)_";"_OKHO_";"_(79-APP)_"b"
  I SYM="?"!RRR S STR=1,STR1=0,MM=0 F I=0:1:9 W *27,"["_(2+STR)_";"_(44-APP)_"H" I $D(@("M"_I)) S STR=STR+1,MM=MM+@("M"_I) W "M",I,"=",$$JJ(@("M"_I))
  I SYM="?",STR=1 S STR1=STR
  I SYM="L" S STR=1,MM=0 F I=0:1:9 W *27,"["_(2+STR)_";"_(44-APP)_"H" I $D(^CCCC(I)) S STR=STR+1,MM=MM+^CCCC(I) W "G",I,"=",$$JJ($P(^CCCC(I),"  ")),$J($P(^CCCC(I),"  ",2),19)
  I STR>1 W *27,"["_(2+STR)_";"_(47-APP)_"H",*27,"[7m",$$JJ(MM),*27,"[0m"," :  lkd jq"
  I 'RRR,(STR>1&(SYM="?"))!(SYM="L"&(STR>1))!(SYM="L"&(STR=1)&(STR1=1)) D
  .W *27,"["_OKHO_";1H",!,*27,"[J","           <- edylk ywn ugl        " W:STR=1&(STR1=1) "wix  oexkif"
  .W *27,"["_OKHO_";1H",! R R#1
  I RRR,STR>1 D
633 .W *27,"["_OKHO_";1H",!,*27,"[J","           : ( k/l )   ipnf xb`n iewip "
  .W *27,"["_OKHO_";1H",! R R#1 I ",F,f,k,K,l,"'[(","_R_",") W *7 G 633
  .I R="k"!(R="F")!(R="f") K M0,M1,M2,M3,M4,M5,M6,M7,M8,M9 W %HBR,*27,"[2K",*7,?35,*27,"[7m","  iwp ipnf xb`n  ",*27,"[0m" H 2
  W *27,"["_OKHO_";1H",! D HELP W *27,8
  ; D:CALC=2 PUT^%VIDEO(TEXT,0,1,40,23,2) D:CALC=1 PUT^%VIDEO(TEXT,40,1,80,23,2)  W *27,8
  ; I SYM="L" D START,VIDEO
  ; D START,VIDEO
  Q
VID ;
  W *27,7 S ST=$G(STO,1),INDO=IND,LINO=LIN,CALC=$S(CALC=1:2,1:1),APP=$S('APP:40,1:0)
  S FN=ST+MAXL-1,YY=5,XX=3 S:'$D(^CALC($P,CALC,FN)) FN=$ZP(^CALC($P,CALC,""))
  F ICB=1:1:MAXL W *27,"["_(4+ICB)_";"_(3+APP)_"H" W *27,"[36X"
  D CBET
  S IND=INDO,LIN=LINO,CALC=$S(CALC=1:2,1:1),APP=$S('APP:40,1:0) W *27,8
  Q
71 ;
  W *27,"["_OKHO_";1H",!,*27,"[J"
  S %GET=" : dxrd++"_OKHO_",30,HH#"_$P(^CCCC($E(SIM,2)),"  ",2)_"++18,H,I++" D ^%L1GET
  W %HBR,*27,"["_OKHO_";1H",! D HELP
  Q
NNN ;
  W *27,7,*27,"["_OKHO_";1H",!,*27,"[J"
  S %GET=": 0 - z`vl ; 3 - (M+G)xb`nd lk, 2 - (G)reaw xb`n, 1 - (M)ipnf xb`n : zewpl++"_OKHO_",78,HH#0++1,E,++" D ^%L1GET
  I %S<0!(%S>4) S %S=0
  I %S=1 K M0,M1,M2,M3,M4,M5,M6,M7,M8,M9 S SAY="ipnf"
  I %S=2 K ^CCCC S SAY="reaw"
  I %S=3 K M0,M1,M2,M3,M4,M5,M6,M7,M8,M9 K ^CCCC S SAY=""
  I %S>0 W %HBR,*27,"[2K",*7,?45,*27,"[7m","  iwp "_SAY_" xb`n  ",*27,"[0m" H 2
  W %HBR,*27,"["_OKHO_";1H",! D HELP
  W *27,8 G MAIN
  Q
1 ;
  I KOD=13&(SIM'="") G W
  I KOD=56 S KOD=42 G S
  I KOD=95 S KOD=45 G S
  I KOD=46!(KOD=63)!(KOD=58)!(KOD=59)!(KOD=115)!(KOD=147) S KOD=47 G S
  I KOD=51 S KOD=35 G S
  I KOD=124 S KOD=92 G S
  I KOD=13!(PAT1'[(","_KOD_",")) W *7 G MAIN
S S SYM=$C(KOD)
  W SYM W:KOD'=77&(KOD'=71) "  " S SIM=SYM I KOD=77!(KOD=71) S TIP=2 G MAIN
W I $D(^CALC($P,CALC,IND)) D PERE S LIN=LIN-1,IND=IND-1 D:CALC=1 IND D READ
  W *27,"["_(4+LIN)_";"_(10+APP)_"H" S TIP=3 G MAIN
  Q
2 ;
  I KOD=13&($L(SIM)>1) G W
  I KOD=13 D
  .I SIM="M" F SYM=1:1 Q:'$D(@(SIM_SYM))
  .I SIM="G" F SYM=1:1 Q:'$D(^CCCC(SYM))
  .S SYM=SYM#10,KOD=$A(SYM)
  I SYM'?1N W *7 G MAIN
  S YY=LIN+4,XX=10,SIM=SIM_SYM_"=",MIS=+$J(SUM,0,2),TIP=3+$L(MIS)
  I MIS'<1E9 S MIS=$$JJ(MIS),TIP=3+$L(MIS)
  W SYM_"=" X POZ W MIS G MAIN
  Q
3 ;
  I KOD=62!(KOD=117)!(KOD=149) S KOD=46,SYM=$C(KOD) G 31
  I KOD=63 S KOD=47,SYM=$C(KOD) G 31
  I KOD=13&($D(^CALC($P,CALC,IND))) G 4
  I KOD=13&('$D(^CALC($P,CALC,IND))) W *7 G MAIN
  I PAT3'[(","_KOD_",") W *7 G MAIN
31 W SYM S MIS=SYM_$E(MIS,2,22),TIP=4 G MAIN
  Q
4 ;
  I MIS="M"!(MIS="G"),KOD=13 D
  .I MIS="M" F SYM=0,9:-1:1 Q:$D(@("M"_SYM))
  .I MIS="G" F SYM=0,9:-1:1 Q:$D(^CCCC(SYM))
  .S KOD=$A(SYM)
  I MIS="M"!(MIS="G"),SYM'?1N G MAIN
  I MIS="M"!(MIS="G") S MIS=MIS_SYM_"="_$S(MIS="M":$G(@(MIS_SYM),0),1:$P($G(^CCCC(SYM),0),"  ")) W SYM,"=",$P(MIS,"=",2) S TIP=1 D PERE S SIM=$P($G(^CALC($P,CALC,IND),""),",") W *27,"["_(4+LIN)_";"_(3+APP)_"H" G MAIN
  I KOD=62!(KOD=117)!(KOD=149) S KOD=46,SYM=$C(KOD) G 40
  I KOD=63 S KOD=47,SYM=$C(KOD) G 40
  I KOD=58!(KOD=59)!(KOD=115)!(KOD=147) S KOD=47,SYM=$C(KOD) G 40
  I KOD=13 S TIP=1 D PERE S SIM=$P($G(^CALC($P,CALC,IND),""),",") W *27,"["_(4+LIN)_";"_(3+APP)_"H" G MAIN
  I KOD=37 D 41 D PERE S TIP=1 W *27,"["_(4+LIN)_";"_(3+APP)_"H" G MAIN
  I KOD=77!(KOD=71) S TIP=2 D PERE S SIM=$C(KOD) W *27,"["_(4+LIN)_";"_(3+APP)_"H",SYM G MAIN
40 I PAT1[(","_KOD_",") S TIP=3 D PERE W *27,"["_(4+LIN)_";"_(3+APP)_"H" S SIM=SYM W SIM W *27,"["_(4+LIN)_";"_(10+APP)_"H" G MAIN
   I PAT4'[(","_KOD_",") W *7 G MAIN
41 S MISO=MIS S MIS=$E(MIS,1,TIP-3)_SYM_$E(MIS,TIP-1,22)
   I TIP<15,MIS?.1"-".12N.1".".1"%"!(MIS?.1"-".11N1".".6N.1"%") S TIP=TIP+1 W SYM Q:KOD=37  G MAIN
   W *7 S MIS=MISO G MAIN
   Q
PERE ;
  D COM,CB,GLO D:CALC=1 IND I LIN>MAXL S LIN=MAXL,ST=IND-MAXL+1,FN=IND-1 D CBET,CHIS
  Q:'$D(^CALC($P,CALC,IND))
  S LINO=LIN,INDO=IND I LIN>MAXL S LIN=MAXL
  F IPE=IND:1 Q:'$D(^CALC($P,CALC,IPE))  S SIM=$P(^CALC($P,CALC,IPE),","),MIS=$P(^(IPE),",",2) D COM D:LIN'>MAXL CB D GLO
  S LIN=LINO,IND=INDO D READ
  Q
COM ;   COMPUTE
  S OPER=MIS
  I KOD=37!(MIS["%") D  Q
  .I SIM="*" S SUM=SUM*MIS/100 Q
  .I SIM="+" S SUM=SUM*MIS/100+SUM Q
  .I SIM="-" S SUM=SUM-(SUM*MIS/100) Q
  .I SIM="/" W:+MIS=0 *7 Q:+MIS=0  S SUM=SUM*100/MIS Q
  .I SIM="\" W:+MIS=0 *7 Q:+MIS=0  S SUM=$J(SUM*100/MIS,0,0) Q
  .W *7 Q
  I SIM["M" S @($P(SIM,"="))=MIS Q
  I SIM["G" S $P(^CCCC($E(SIM,2)),"  ")=MIS D:'$D(^CALC($P,CALC,IND)) 71 S $P(^CCCC($E(SIM,2)),"  ",2)=%S Q
  I MIS["M"!(MIS["G") S OPER=$P($P(MIS,"=",2),"  ")
  I ",/,\,#,"[(","_SIM_",") I +OPER=0 W *7,*7,*7 Q
  X "S SUM="_SUM_SIM_+OPER
  Q
CB ;
  W *27,"["_(4+LIN)_";"_(26+APP)_"H" W $$JJ(SUM)
  Q
GLO ;
  S ^CALC($P,CALC,IND)=SIM_","_MIS_","_SUM
  S LIN=LIN+1,IND=IND+1,MIS="" I KOD=37 S KOD=13,SIM=""
  Q
CBET ;
  S COL="3,10,26",CEL="0,0,12",DRO="0,0,2"
  F ICB=ST:1:FN W *27,"["_(5-ST+ICB)_";"_(3+APP)_"H" W *27,"[36X" D
  .F P=1,2 W *27,"["_(5-ST+ICB)_";"_($P(COL,",",P)+APP)_"H" W $P(^CALC($P,CALC,ICB),",",P)
  .W *27,"["_(5-ST+ICB)_";"_(26+APP)_"H" W $$JJ($P(^CALC($P,CALC,ICB),",",3))
  Q
CHIS ;
  W *27,"["_(6-ST+ICB)_";"_(3+APP)_"H" W *27,"[36X"
  Q
POZ ;
  W *27,"["_YY_";"_(XX+APP)_"H"
  Q
IND ;
  W *27,7,*27,"[1;1H",*27,"[7m",$J(IND,3)," ",*27,"[0m",*27,8
  Q
JJ(X) ;
  I X<1E9,X>(-1E8) S X=$J(X,12,2) Q X
  S EE=$L($P(X,"."))-9,X=$J($E(X,1,10)/10,9,0) S:$L(X)>9 X=$E(X,1,9),EE=EE+1 S X=X_"E"_EE_" "
  Q X
PRINT ;
  S III=$P
  O 3 U 3
  W ! D ^%D W "       " D ^%T W !
  W "---------------------------------------",!
  W " dlert       jxr            d`vez      ",!
  W "---------------------------------------",!
  F I=1:1 Q:'$D(^CALC(III,1,I))  W $P(^(I),","),?10,$P(^(I),",",2),?25,$J($P(^(I),",",3),12,2),!
  W # C 3 U $P:(NOECHO:NOWRAP) G END
