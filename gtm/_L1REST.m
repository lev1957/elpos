%L1REST ; RESTOR GLOBAL MI DOS ( BLOCKS ) SHEER 26.04.94 [ 04/28/94  2:58 PM ]
  X %chista S %NMF="#GLOBAL.RES"
  S %SAY=" lhean vaew xefgye zbvd " X %XMSGV
  S %GET=" : <ESC> e` <ENTER> - d`ivi, 2 - vaew xefgy, 1 - vaew zbvd++5,70,H#++1,E,I"
  D ^%L1GET Q:%S=""!(%TO="END")  D VIEW:%S=1,REST:%S=2
  W *7 G %L1REST
VIEW ;
  X %chista N (%NMF) D ^%S2V
  Q
REST ;
  U 0 W !!?5,%NMF
  S %ER=$$^%L1ZOS(10,%NMF) I %ER<0 D ^%L1OS1 H 3 Q
  O 54:(%NMF:"R") U 54
  F  U 54 R %GLOB Q:%GLOB=""  R %ZNACH S %GLOB="^"_%GLOB D
  .S @%GLOB=%ZNACH U 0 W !,%GLOB," = ",%ZNACH
  C 54 Q
