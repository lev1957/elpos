%L1DPRO ; KILL GLOBAL PROTECTION [ 06/05/96  7:48 AM ]
 N (%RNAME,%UPRCOD,%XMSG,%XMSGV,%XMSGN,%Z,%S2V) D ^%L1C S $ZT="ZG "_$ZL_":ER" ; [ 06/05/96  7:35 AM ]
Z W !,"UCI:" S (%S,%UCIOLD)=$$^%L1ZU(0),%LS=7
 S %UIO=$P(%UCIOLD,","),%VGO=$P(%UCIOLD,",",2)
 S %UION=$P($ZU(%UIO,%VGO),",")
 S %VGON=$P($ZU(%UIO,%VGO),",",2)
 D ^%ZMSL Q:%S=""!($G(%TO)="END")
 S %UI=$P(%S,","),%VG=$P(%S,",",2)
 I $ZU(%UI,%VG)'>0 W *7," ???" G Z
 S %UIN=$P($ZU(%UI,%VG),",")
 S %VGN=$P($ZU(%UI,%VG),",",2)
M W !!,"GLOBAL NAME :^" S %LS=8,%S="" D ^%ZMSL S %GNAME=%S Q:%GNAME=""!($G(%TO)="END")
  I %GNAME'?."%"1U.U.N W *7 G M
  S %GLB="["_%UI_","_%VG_"]"_%GNAME B
  S %STAT="4,4,4,4" D ^%L1GCH
  G M
ER Q
