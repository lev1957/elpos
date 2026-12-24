%L1PCZ ; [ 08/03/93  1:31 PM ]
  I '$D(%POSIC) D ^%L1C
  X %chista N %ECHO S %HBRY=""
  S %SAY=" zegec llegn " X %XMSGV
ZD S %GET=" gec xtqn ++3,70,HH#++4,E,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
  S %REPN=%S S %RNAME=$G(^rep(%REPN))
ZN S %GET=" gec xe`z ++3,50,HH#"_%RNAME_"++30,H,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
  S %RNAME=%S
  S %GLOB1=$G(^rep(%REPN,"GLOB1"))
Z1 S %GET="GLOBAL START :++5,1,EE#"_%GLOB1_"++40,E,I" D ^%L1GET G:%S=""!($G(%TO)="END") ZN
  S %GLOB1=%S I $E(%GLOB1)'="^" S %GLOB1="^"_%GLOB1
  S %GLOB2=$G(^rep(%REPN,"GLOB2"))
Z2 S %GET="GLOBAL FINISH :++6,1,EE#"_%GLOB2_"++64,E,I" D ^%L1GET G:%S=""!($G(%TO)="END") Z1
  S %GLOB2=%S I $E(%GLOB2)'="^" S %GLOB2="^"_%GLOB2
  I %GLOB2'[$E(%GLOB1,$L(%GLOB1-1)) X %XMSG("ER") G Z2
