%L3JRST ;DJM;START (ACTIVATE) JOURNAL; [ 04/24/92  4:33 PM ]
 ;COPYRIGHT MICRONETICS DESIGN CORP. @1984
 ;W !?10,$P($P($ZV,","),"-")," - Journal Startup Utility"
 W !?14 D ^%T W "  " D ^%D
 L JOURNAL:1 I '$T W !,*7,"JOURNAL STATUS CHANGE ALREADY IN PROGRESS" G EXIT
 S JTAB=$V(13,-5)
 I $V(2,-4,2)\2#2 W !!,"JOURNAL ALREADY ACTIVE" G EXIT
PROMPT ;
 S JNAME=$O(^["MGR"]SYS("JOURNAL","")) I JNAME="" W !,*7,"HASN'T JOURNAL SPACE" G EXIT
 I $D(^["MGR"]SYS("JOURNAL",JNAME))#2=0 W !,*7,"NO SUCH NAME DEFINED.. ENTER '^L' FOR AVAILABLE LIST" G PROMPT
 I $P(^(JNAME),"^",4)'="EMPTY" W !,*7,"JOURNAL SPACE MUST BE MARKED 'EMPTY' IN ORDER TO BE USED" G PROMPT
AUTO S J=^["MGR"]SYS("JOURNAL",JNAME) G HFS:$P(J,"^",2)="HFS",SBP:$P(J,"^",2)="SBP",TAPE:$P(J,"^",2)="TAPE"
 W !,*7,"UNKNOWN JOURNAL SPACE TYPE: '",$P(J,"^",2),"'... PLEASE SELECET ANOTHER" G PROMPT
HFS ; host file server file
 S JDEV=$P(J,"^",3),HFS=$P($P(J,"^"),",",2)
 I OS F I=1:1:$L(JDEV,",") S DEV=+$P(JDEV,",",I) O DEV:(HFS:"W":::"V"):10 I $T U DEV S ZA=$ZA ZU 0 G GOTHFS
 I 'OS F I=1:1:$L(JDEV,",") S DEV=+$P(JDEV,",",I) O DEV:(HFS:"WA":::"V"::::1024):10 I $T U DEV S ZA=$ZA ZU 0 G GOTHFS
 W !,*7,"ALL SPECIFIED DEVICE(S): ",JDEV," ARE IN USE.. CANNOT START JOURNAL" G PROMPT
GOTHFS ;
 I ZA C DEV W !,*7,"UNABLE TO ACCESS FILE '",HFS,"' THROUGH DEVICE #",DEV G PROMPT
 G STARTUP
TAPE ; tape file
 S $ZT="ZG "_$ZL_":TAPERR^JRNSTART"
 S JDEV=$P(J,"^",3),MODE=$P(J,",",2),BLKSIZE=+$P(J,",",3)
 F I=1:1:$L(JDEV,",") S DEV=+$P(JDEV,",",I) O DEV:(MODE::BLKSIZE):10 I $T U DEV S ZA=$ZA ZU 0 G GOTTAPE
 S $ZT="ZG "_$ZL_":"
 W !,*7,"ALL SPECIFIED DEVICE(S): ",JDEV," ARE IN USE.. CANNOT START JOURNAL" G PROMPT
GOTTAPE ;
 S $ZT="ZG "_$ZL_":"
 U DEV D %ERRCHK^%MTCHK I %MTERR C DEV G PROMPT
 ZU 0 G STARTUP
TAPERR Q:'$F($ZS,"<NODEV>")
 W !,"Device ",DEV," is not available" G PROMPT
SBP ; sequential block processor file
 S JDEV=$P(J,"^",3),SBPDB=$P(J,",",2),SBP=+$P(J,",",3)
 F I=1:1:$L(JDEV,",") S DEV=+$P(JDEV,",",I) O DEV:(0:-SBP:SBPDB::"VW"):10 I $T U DEV S ZA=$ZA ZU 0 G GOTSBP
 W !,*7,"All specified device(s): ",JDEV," are in use.. cannot start Journal" G PROMPT
GOTSBP ;
 I ZA<0 C DEV W !,*7,"Unable to SBP journal space through device #",DEV G PROMPT
STARTUP ; start up the journal space
 S DTAB=$V(5,-5) V DEV+DEV+DTAB::255:2
 V JTAB::0:2  ;clear flags
 V JTAB+2::DEV:2   ;set journaling device number
 V JTAB+4::0:4,JTAB+8::0:4,JTAB+12::0:4   ;clear counts
 V 2:-4:$ZB($V(2,-4,2),2,7):2   ;activate journal
 V 4:-4:$ZB($V(4,-4,2),4,2):2   ; turn off suspend
 S $P(J,"^",4)="ACTIVE",$P(J,"^",5)=0
 S ^["MGR"]SYS("JOURNAL")=JNAME,^["MGR"]SYS("JOURNAL",JNAME)=J
 W !!,"Journaling now activated"
EXIT ;
 L  K DEV,DTAB,I,J,JDEV,JNAME,UCH,DCH,L,JTAB,SBP,SBPDB,ZA
 Q
STU ;ENTRY POINT FOR AUTOSTART OF JOURNAL AT STARTUP
 S JTAB=$V(13,-5)
 S UCH=$P(^["MGR"]SYS(CONFIG,"AUTO","JRNL"),"^",2)
 F L=1:1 S DCH=$P(UCH,",",L) Q:DCH=""  I $D(^["MGR"]SYS("JOURNAL",DCH)) I $P(^["MGR"]SYS("JOURNAL",DCH),"^",4)="EMPTY" S JNAME=DCH D AUTO Q
