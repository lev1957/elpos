%L3GS(FL,GLOB,PR) ; [ 03.08.05 10:41 ] [ 10.04.05  1:41 PM ] [ 14.03.04  1:08 PM ]
 ;     PR="A" OR "W"
 ;
 ; --- REST : D REST^%L2GS
 ;
 ;------------------------------------------
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,FL,GLOB,PR) D ^%L1C
 S $ZT="G ER"
 K ^UTILITY($J)
 O (FL:WRITE)
 I $E(GLOB,1,3)'="%GS" D SV(GLOB) G END
BG1 ;
 S %GTEMP="^UTILITY($J)"
 K @%GTEMP S %L1GS("NOMSG")=""
 S N="",%GSEL=0 F  S N=$O(^SHP(GLOB,N)) Q:N=""  D
 .S %GN=$G(^(N)) Q:%GN=""  D S21^%L1GS
 S N="" F  S N=$O(^UTILITY($J,N)) Q:N=""  U USTR D SV(N)
END C USTR Q
 ;
SV(N) ;
 I $D(@("^"_N))#2 W "^"_N,!,$G(@("^"_N)),!
 S N1="^"_N_"("""")"
 F  S N1=$ZO(@N1) Q:N1=""  W N1,!,$G(@N1),!
 Q
ER U 0 W !!,"$ZE=",$ZE
 Q
 ;
