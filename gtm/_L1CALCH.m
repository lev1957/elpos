%L1CALCH ; CALCULATOR HELP ; SHEER [ 03/01/93  9:20 AM ]
HELP ;
  F PAGE=0:1 D  Q:T="Q"
  .F I=1:1:MAXL S T=$P($T(H+I+(PAGE*MAXL)),";",2) Q:T="Q"  W *27,"["_(4+I)_";"_(42-APP)_"H" W:T'[":" T W:T[":" $P(T,":"),*27,"[7m"," :",$P(T,":",2),*27,"[0m"
  .I I<MAXL S TT=$P($T(H),";",2) F I=I:1:MAXL W *27,"["_(4+I)_";"_(42-APP)_"H",TT
  .W *27,"["_(MAXL+5)_";1H",!,*27,"[J","  : < 1 >  1 - jynd,  2 - dxfg,  3 - d`ivi  "
  .W *27,"["_(MAXL+5)_";1H",! R R#1
  .I R=3 S T="Q" Q
  .I R=2 S PAGE=PAGE-2 D  S:T="Q" T="" Q
  ..I PAGE<-1 S PAGE=-1 W *7,"  dxfr dligz ",*27,"K" H 1
  .I T="Q"!($P($T(H+I+1+(PAGE*MAXL)),";",2)="Q") W *7,"  dxfr seq ",*27,"K" H 1 S PAGE=PAGE-1,T=""
  W *27,"["_(MAXL+5)_";1H",! D HELP^%L1CALC
  W *27,8 Q  ;   25.02.93
H ;                                    ;
  ;                           : dlert ;
  ;                                    ;
  ;                       /   *   -   +;
  ;           7\2=3  <--  mly welig - \;
  ;           7#2=1  <--      zix`y - #;
  ;             ipnf xb`n zxiny  M9--M0;
  ;             reaw xb`n zxiny  G9--G0;
  ;                                    ;
  ;                             : jxr ;
  ;                                    ;
  ;                        123456789   ;
  ;                        123456789.  ;
  ;                        123456789.1 ;
  ;                        123456789.12;
  ;                                  .1;
  ;                                 .12;
  ;           ipnf xb`nn xefgiy  M0--M9;
  ;           reaw xb`nn xefgiy  G0--G9;
  ;                                    ;
  ;                : mifeg` mr zelert ;
  ;                                    ;
  ;                    200 * 10%  =  20;
  ;                   200 + 10%  =  220;
  ;                   200 - 10%  =  180;
  ;                   200 / 10%  = 2000;
  ;Q
  Q
