%L1SAVE ; [ 10/23/95  8:13 PM ]
 U 0 W !!?30,"MADE INSTALL",!
 O 51:("CONFIG.MS_":"W")
 U 51
 W "c:\msm\database.msm",!
 W "120 10 9 20 20 16",!
 W "CONFIBM.EXE",!
 W "ZCALL386.EXE",!
 C 51
 K ^UTILITY($J),^%L1SAVE($J)
 U 0 W !!,"SAVE %L1INS...",!
 S ^%L1SAVE($J,"NAME")="IN",^%L1SAVE($J,"FN")="%L1INS"
 D ^%L1RS
 K ^UTILITY($J),^%L1SAVE($J)
 U 0 W !!,"SAVE %LLL...",!
 S ^%L1SAVE($J,"NAME")="L",^%L1SAVE($J,"FN")="%LLL"
 D ^%L1RS
 K ^UTILITY($J),^%L1SAVE($J)
 U 0 W !!,"SAVE %SSS..."
 S ^%L1SAVE($J,"NAME")="S",^%L1SAVE($J,"FN")="%SSS"
 D ^%L1RS
 Q
