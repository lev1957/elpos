%L1BDKSC ; HIPUS ^SCR() B TOHNIJOT & BITUL ^SCR LELO SHIMUSH [ 05/23/99  2:30 PM ] [
 K ^UTILITY($J)
 S N="" F  S N=$O(^ (N)) Q:N=""  S ^UTILITY($J,N)=""
 S N="" F  S N=$O(^SCR(N)) Q:N=""  D
 .K ^L1RSE($P)
 .S ^L1RSE($P,"F",1)="%SCRN="""_N_"""" U 0 W !,N
 .S %L1RSENP=""
 .D ^%L1RSE
 .I '$G(^L1RSE($P,"FC")) U 0 W " --- NOT FOUND !!! "
 Q
DEL X %chista S %GET="NAME++10,20,EE#++8,E,I" D ^%L1GET Q:%S=""!(%TO="END")
 I '$D(^SCR(%S)) S %SAY=" NOT EXIST ! " X %XMSGV(1) G DEL
 S %SCRN=%S D A^%L1SC
 S %GET=" DELETE ? (Y/N) " D NE^%L1GET
 I %S="Y" K ^SCR(%SCRN) W "  - DELETED !"
 G DEL
