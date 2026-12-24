P1GS ; [ 12/21/94  7:21 PM ]
 D ^%L1C,^P1IN X %chista
 S %SAY=" mivaw zxiny " X %XMSGV
 ;D IS^%L1GET Q:'YES
 S NM="SAVEP"
 O NM:(WRITE:NEWVERSION)
 S %DAT=$ZD(+$H,"MM/DD/YEAR") S %TIM=$ZD($H,"24:60")
 W %TIM1_"  "_%DAT1,!!
 F I=1:1 S T=$T(GLB+I) Q:T=""  Q:T?1" Q".E  S REF=$P(T,";",2) I REF'="" D
 .S:$E(REF)'="^" REF="^"_REF U 0 W !,REF U NM
 .S REF=REF_"("""")"
 .F J=1:1 S REF=$Q(@REF) Q:REF=""  W REF,!,@REF,! D:'(J#200)
 ..U 0 W "." U NM
 .W "*",!,"*",!
 W "**",!,"**",!!
 C NM
 S %GET="<ENTER> ywd . "_$$^%L1ZOS(14)_":"_$$^%L1ZOS(11,$$^%L1ZOS(14))_"\SAVEP  : DOS-a uaew my "
 D N^%L1GET
 Q
GLB ;
 ;KL;
 ;KLF;
 ;KLIN;
 ;FILE;
 ;NAME;
 ;LEV;
 ;P1CHB;
 ;P1EZ;
 ;P1EZL;
 ;P1EZP;
 ;P1H;
 ;P1HB;
 ;P1HZ;
 ;P1L;
 ;P1LHB;
 ;P1MVC;
 ;P1MVCL;
 ;P1TM;
 ;P1TZ;
 ;PAR;
 ;TBAK;
 ;TOT;
 Q ;
