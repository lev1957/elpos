%L3JRIN ;DJM;INITIALIZE JOURNAL SPACE; [ 04/24/92  4:13 PM ]
 ;COPYRIGHT MICRONETICS DESIGN CORP. @1984
 ;W !?10,$P($P($ZV,","),"-")," - Journal Space Initialization Utility"
 W !?21 D ^%T W "  " D ^%D
PROMPT ;
 S JNAME=$O(^["MGR"]SYS("JOURNAL","")) I JNAME="" W !,*7,"HASN'T JOURNAL SPACE" G EXIT
 ;R !!,"Journal space name to be reset: ",JNAME G:JNAME=""!(JNAME="^") EXIT
 ;I JNAME="?" W !,"Select journal space by name, or '^L' for available list" G PROMPT
 ;I JNAME="^L"!(JNAME="^l") S INT=1 D SHOW^JRNLSHOW G PROMPT
 I $D(^["MGR"]SYS("JOURNAL",JNAME))#2=0 W !,*7,"NO SUCH NAME DEFINED.. " G EXIT
 I $P(^(JNAME),"^",4)="ACTIVE" W !,*7,"CANNOT RESET AN ACTIVE JOURNAL SPACE" G EXIT
 S J=^(JNAME) G HFS:$P(J,"^",2)="HFS",SBP:$P(J,"^",2)="SBP",TAPE:$P(J,"^",2)="TAPE"
 W !,*7,"UNKNOWN JOURNAL SPACE TYPE: '",$P(J,"^",2),"'... PLEASE SELECET ANOTHER" G EXIT
HFS ; host file server file
 D VERIFY G:QUIT PROMPT
 S $P(J,"^",4)="EMPTY",$P(J,"^",5)=0,$P(J,",")="*",HFS=$P($P(J,"^",1),",",2)
 I OS F DEV=51:1:54 O DEV:HFS:5 I $T U DEV S A=$ZA ZU 0 C:A<0 DEV Q:A<0  O DEV:(HFS:"W") C DEV Q
 S ^["MGR"]SYS("JOURNAL",JNAME)=J
 W !,"HFS JOURNAL SPACE '",JNAME,"' NOW RESET" G EXIT
TAPE ; tape file
 D VERIFY G:QUIT PROMPT
 S $P(J,"^",4)="EMPTY",$P(J,"^",5)=0
 S ^["MGR"]SYS("JOURNAL",JNAME)=J
 W !,"TAPE JOURNAL SPACE '",JNAME,"' NOW RESET" G EXIT
SBP ; sequential block processor file
 D VERIFY G:QUIT PROMPT
 O 63::5 E  W !!,*7,"*** VIEW BUFFER IN USE.. RETRY LATER ***",! G EXIT
 I $P(J,",",2) D  I 'BN W *7,!,"VOLUME GROUP ",$P(J,",",2)," IS NOT MOUNTED" G EXIT
 . N (J,BN) D GETVG^%VGUTIL
 . S BN=$D(VG($P(J,",",2))) Q
 S BN=$P(J,",",3),VGI="G"_$P(J,",",2)
LOOP ;
 G NEW
 W !!,"RESETTING"
 S $P(X,$C(0),1012)=$C(0) ;create 1012 bytes of zeros
 S I=0 F BN=BN:0 V BN:VGI Q:$V(1020,0,1)'=9  V 0:0:X:1012:1,1022:0:0:2,-BN:VGI S BN=$V(1012,0,4) Q:BN=0  S I=I+1 I I=10 S I=0 W "."
BADBLK I BN W !,*7,"*** INVALID JOURNAL BLOCK ENCOUNTERED.. JOURNAL SPACE UNUSABLE" S $P(J,"^",4)="ERROR",^["MGR"]SYS("JOURNAL",JNAME)=J G EXIT
OK S $P(J,"^",4)="EMPTY",$P(J,"^",5)=0,^["MGR"]SYS("JOURNAL",JNAME)=J
 W !,"SBP JOURNAL SPACE '",JNAME,"' NOW RESET" G EXIT
NEW ; quick reset
 S $P(X,$C(0),1010)=$C(0) ;create 1010 bytes of zeros
 V BN:VGI G:$V(1020,0,1)'=9 BADBLK
 V 0:0:X:1010:1,1010:0:$V(1010,0,2)+1:2,1022:0:0:2 V -BN:VGI
 G OK
EXIT ;
 K BN,DEV,HFS,I,J,JNAME,N,QUIT,X,VGI
 Q
VERIFY ;
 S QUIT=0
 S N="Y" ;W !,"ARE YOU SURE <N>: " R N I N="" S N="NO" W N
 I N="^" S QUIT=1 Q
 I N="?" W !,"RESPOND YES OR NO.  IF YOU DELETE THE JOURNAL AREA, ALL INFORMATION IN THE",!,"   JOURNAL AREA WILL BE LOST" G VERIFY
 I N=$E("NO",1,$L(N)) W ".. not reset" S QUIT=1 Q
 I N=$E("no",1,$L(N)) W ".. not reset" S QUIT=1 Q
 Q:N=$E("YES",1,$L(N))!(N=$E("yes",1,$L(N)))
 W *7," ..PLEASE RESPOND YES OR NO" G VERIFY
