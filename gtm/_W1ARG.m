%W1ARG ; [ 27.03.23 10:35 ] [ 18.02.21 13:39 ] [ 08.08.17 15:09 ] 
 N %NN
 S %NN="" F  S %NN=$O(%ARG(%NN)) Q:%NN=""  D
 .S %ARG(%NN)=$$CLR($G(%ARG(%NN)))
 ;
 S %NN="" F  S %NN=$O(%ARG(%NN)) Q:%NN=""  I %NN?."%"1U.E D
 .I $G(%ARG(%NN))?2N1"."2N1"."2N S %ARG(%NN,"D")="" Q
 .I $G(%ARG(%NN))?2N1"/"2N1"/"2N S %ARG(%NN,"D")="" Q
 .I %NN?1U.U1"IDdd" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-4)),1,2)=%ARG(%NN) K %ARG(%NN)
 .I %NN?1U.U1"IDmm" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-4)),3,4)=%ARG(%NN) K %ARG(%NN)
 .I %NN?1U.U1"IDyy" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-4)),5,6)=%ARG(%NN) K %ARG(%NN)
 ..S %ARG($E(%NN,1,$L(%NN)-4),"D")=""
 .I %NN?1U.U1"mnid" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-4)),3,4)=%ARG(%NN) K %ARG(%NN)
 .I %NN?1U.U1"hrid" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-4)),1,2)=%ARG(%NN) K %ARG(%NN)
 ..S %ARG($E(%NN,1,$L(%NN)-4),"T")=""
 .
 .I %NN?1U.U1"dd" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),1,2)=%ARG(%NN) K %ARG(%NN)
 .I %NN?1U.U1"mm" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),3,4)=%ARG(%NN) K %ARG(%NN)
 .I %NN?1U.U1"yy" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),5,6)=%ARG(%NN) K %ARG(%NN)
 ..S %ARG($E(%NN,1,$L(%NN)-2),"D")=""
 .I %NN?1U.U1"mn" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),3,4)=%ARG(%NN) K %ARG(%NN)
 .I %NN?1U.U1"hr" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),1,2)=%ARG(%NN) K %ARG(%NN)
 ..S %ARG($E(%NN,1,$L(%NN)-2),"T")=""
 .
 S %NN="" F  S %NN=$O(%ARG(%NN)) Q:%NN=""  I %NN?."%"1U.E D
 .I $D(%ARG(%NN,"D")),%ARG(%NN)?6N S @%NN=$E(%ARG(%NN),1,2)_"."_$E(%ARG(%NN),3,4)_"."_$E(%ARG(%NN),5,6) Q
 .I $D(%ARG(%NN,"T")),%ARG(%NN)?4N S @%NN=$E(%ARG(%NN),1,2)_":"_$E(%ARG(%NN),3,4) Q
 .;;W " %ARG("_%NN_")="_%ARG(%NN),!
 .S @%NN=%ARG(%NN)
 Q
KILL ;
 N %NN
 S %NN="" F  S %NN=$O(%ARG(%NN)) Q:%NN=""  I %NN?."%"1U.E I %NN'="JB" K @%NN
 K %ARG
 Q
PCPRM(JB) ;
 N %NN
 ;;M ^AA("ARG")=%ARG
 S %NN="" F  S %NN=$O(%ARG(%NN)) Q:%NN=""  D
 .I %NN?1U.U1"dd" D
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),1,2)=%ARG(%NN) K %ARG(%NN)
 .I %NN?1U.U1"mm" D
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),3,4)=%ARG(%NN) K %ARG(%NN)
 .I %NN?1U.U1"yy" D
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),5,6)=%ARG(%NN) K %ARG(%NN)
 ..S %ARG($E(%NN,1,$L(%NN)-2),"D")=""
 ;
 S %ERRDATE=""
 S %NN="" N DT F  S %NN=$O(%ARG(%NN)) Q:%NN=""  I $D(%ARG(%NN,"D")) D  S %ARG(%NN)=DT
 .S DT=%ARG(%NN)
 .I $E(%NN,1,2)="ME",DT="" Q
 .I $E(%NN,1,2)="AD",DT=99999 Q
 .I DT?5N Q
 .S DT=$TR(DT,"./","")
 .I DT'?6N D
 ..I $E(DT,1,2)'?2N!($E(DT,1,2)<1)!($E(DT,1,2)>31)!($L(DT)<6) S %ERRDATE=%NN_"IDdd" Q
 ..I $E(DT,3,4)'?2N!($E(DT,3,4)<1)!($E(DT,3,4)>12) S %ERRDATE=%NN_"IDmm" Q
 ..I $E(DT,5,6)'?2N S %ERRDATE=%NN_"IDyy"
 ..
 .S DT=$$^%L1DC(DT,3)
 ;
 S %NN="" F  S %NN=$O(%ARG(%NN)) Q:%NN=""  D
 .S @$$^%W1GLPRM@("VAL",%NN)=$G(%ARG(%NN))
 .S @%NN=%ARG(%NN)
 ;
 S %NN="" F  S %NN=$O(@$$^%W1GLPRM@("VAL",%NN)) Q:%NN=""  D
 .I %NN?1"AD".E D
 ..N ME S ME="ME"_$E(%NN,3,100)
 ..I $G(%ARG(ME))?1"S"1N.N D 
 ...S @$$^%W1GLPRM@("VAL",%NN)=$G(%ARG(ME))
 Q
 ;
 ;
CLR(ARG) ;
 S ARG=$G(ARG)
 I $A(ARG,1)>126 S ARG=$E(ARG,2,255)
 I $A(ARG,1)<32 S ARG=$E(ARG,2,255)
 I $A(ARG,1)=63 S ARG=$E(ARG,2,255)
 I $A(ARG,1)=34 S ARG=$E(ARG,2,$L(ARG)-1)
 Q ARG
 
 
 
 
 
 
 
 
 
