%L1UM16 ; JWC; DISMOUNT A VOLUME GROUP;     [ 21.12.01 10:28 AM ] [ 11/06/97  8:45 AM ]
 ;Copyright Micronetics Design Corp. @1990
 O 63::0 E  ZU 0 W !,"Device 63 in use.. retry later" Q
 NEW QUIET S QUIET=0,OS=$ZB($V(0,-4,2),#F,1) D GETVG^%VGUTIL
ASKVG S X=1
 D CHKNAME(X)
 I QF=1 G EXIT
 I QF=2 G EXIT
 I 'VGRVG,VGUSE>0 D ASKR
 D RemapAUm^%msrpath(VGIN)
 S UNTR=0 ; flag for translation reset in FIXUP subroutine
 D USRCHK G ASKVG:USRS<0,EXIT:USRS>0
 D UMOUNT^TRANSLA2(VGIN) ; turn off translation
 B:(OS&'VGRVG) 0
 D UNMNT1^VGUTIL2(VGIN) ; state = unmounting
 D UNMOUNT I QF G EXIT
 D FINISH
 B:(OS&'VGRVG) 1
 G EXIT
UNMOUNT ;
 S UNTR=1 ; From now on, if error, translation must be reset
 S X=$ZMSM(7,VGIN,VGINAME) ; invalidate nakeds
 S X=$ZMSM(60,VGIN) ; release any locks
 F X=1:1:10 ZF VGIN:1 Q:$T
 I $ZB(VGFLAGS,#4000,1) D CLOSBIJ^DBMAINT8(QUIET) Q:QF
 I OS,'VGRVG F F=0:1:VGVOLS-1 D VOLINFO^%VGUTIL2(VGIN,F) D CLOSE^MOUNT
 I VGRVG,VGCKT S $ZT="ZG "_$ZL_":RVGTRAP^%L1UM16" D  S $ZT="ZG "_$ZL_":"
 .S X=$ZCHAR(64,2,1,0,65,3)_VGNAME
 .V VGCKT+232+VGRMINDX::0:1
 .V 248:$J:VGCKT:0:8 S XX=$ZNET(26,X) V 248:$J:0:0:8
 Q
FINISH ; Flush, and update DDP
 F X=1:1:10 ZF VGIN:1 Q:$T
 D UNMNT2^VGUTIL2(VGIN) ; finish unmount
 D:$D(^ ("DDP")) DBCHG^DDP
 Q
EXIT ;
 C 63 K X,XX,JL,J,USRS
 Q
ALL ; Unmount all VGs except for VG 0
 NEW  D GETVG^%VGUTIL
 S VG=0 F  S VG=$O(VG(VG)) Q:VG'?1.N  D AUTO(VG)
 Q
AUTO(LIST) ; Application entry point to unmount a Volume Group LIST
 ; LIST is list of VGs to be unmounted (indexs or names) separated
 ; by commas
 NEW (LIST,QF) S QUIET=1
 S OS=$ZB($V(0,-4,2),#F,1) D GETVG^%VGUTIL
 F ITEM=1:1:$L(LIST,",") S X=$P(LIST,",",ITEM) DO
 .D CHKNAME(X) Q:QF
 .I $V(2,$J,2)\32=VGIN S QF=-1 Q  ; cannot unmount my current VG
 .D UMOUNT^TRANSLA2(VGIN) ; turn off translation
 .D UNMNT1^VGUTIL2(VGIN) ; state = unmounting
 .D UNMOUNT Q:QF
 .D FINISH
 Q
CHKNAME(X) ; Check validity of VG, return VGNAME, VGIN, and Vginfo
 S VGNAME=X,QF=0
 I VGNAME=+VGNAME,$D(VG(VGNAME)) S VGNAME=VG(VGNAME)
 I '$D(VG(VGNAME)) S QF=1 Q
 I 'VG(VGNAME) S QF=2 Q
 I VG(VGNAME)=0 S QF=3 Q  ; can't unmount VG0
 S VGIN=VG(VGNAME) D VGINFO^%VGUTIL2(VGIN,1)
 Q
FIXUP ;
 D MOUNT^TRANSLA2(VGIN):UNTR
 D UNMNT1F^VGUTIL2(VGIN)
 Q
USRCHK S USRS=$$LIST^%ACTJOB(.JL,VGIN) Q:'USRS
 S X="Y"
 D KILLALL^KILLJOB(VGIN,0) S USRS=0 Q
RVGTRAP ;
 I $ZS["<DSTDB" Q ; circuit forced down
 D FIXUP
 I $ZS'["<INRPT" Q
 S QF=1 Q
SRVUMNT ; from DDPSRV when remote user unmounts
 D GETVG^%VGUTIL S FLG=0,I=1
 F  S J=$ZASCII(M,I) Q:J'>0  D  Q:FLG<0  S I=I+2+$ZASCII(M,I+1)
 .I J=64 Q
 .I J=65 S VGNAME=$E(M,I+2,I+1+$ZASCII(M,I+1)),FLG=$S(VGNAME="":-2,$D(VG(VGNAME)):FLG+1,1:-1) Q
 G:FLG<0 SRVRET
 S VGI=VG(VGNAME) D VGUSE^VGUTIL2(VGI,-1)
 S CIR=$V(248,$J,0) L +DDPCIR(CIR)
 V CIR+264+VGI::$V(CIR+264+VGI,-3,1)-1:1 L -DDPCIR(CIR)
 S J=$ZMSM(60,VGI,$V(48,$J,2)) ; clear remote locks
SRVRET ;
 S M=$ZCHAR(64,2,1,0)
 I FLG<0 S M=M_$ZCHAR(68,1,-FLG,0)
 E  S M=M_$ZCHAR(0)
 D VGINFK^%VGUTIL2 K VG,FLG,I,J,VGI
 Q
SETSAT(OMAPS) ; SET SAT FOR VGIN
 ; SAT is Storage Allocation Table
 N I,SAT,SATNO,SATEND,SATLIM,SATMAP,SATRE,ADJ,V
 I $D(OMAPS) S SAT=VGSAT G:OMAPS=VGMAPS SETSAT1 ;S QF=$ZMSM(2,VGSAT,OMAPS+7\8)
 S SAT=$ZMSM(1,VGMAPS+7\8),VGSAT=SAT
 I SAT=0 ZU 0 W !,"Unable to allocate memory for allocation table for volume group ",VGIN,! S QF=1 Q
SETSAT1 ;
 D SETSAT^VGUTIL2(VGIN,SAT)
 S QF=0,ADJ=0,SATLIM=SAT+(VGMAPS+7\8)
 F V=0:1:VGVOLS-1 D SATVOL
 Q
SATVOL ; SET SAT FOR EACH VOLUME
 D VOLINFO^%VGUTIL2(VGIN,V) S MAXMAPS=VOLBLKS\512
 I ADJ D
 .S:ADJ>VOLMAPS ADJ=VOLMAPS S X=$V(SAT-1,-3,1),Y=1
 .F J=1:1:ADJ S X=$ZB(X,Y,2),Y=Y*2
 .V SAT-1:-3:X:1
 .S VOLMAPS=VOLMAPS-ADJ,MAXMAPS=MAXMAPS-ADJ,ADJ=0
 S SATNO=VOLMAPS\8,SATRE=VOLMAPS#8,SATEND=MAXMAPS+7\8,SATMAP=0
 I (SAT+SATNO+(SATRE'=0))>SATLIM!(SAT+SATEND>SATLIM) D  Q
 .W *7,!!,"Invalid label detected on volume ",V,".  Volume size is inconsistent with"
 .W !,"volume group size.  Use VGLABELE to examine and correct the problem.",!
 .S QF=1 ZT "VGSIZE"
 I MAXMAPS#8 S ADJ=8-(MAXMAPS#8)
 I SATNO F J=1:1:SATNO V SAT:-3:0:1 S SAT=SAT+1
 I SATRE X "F J=7:-1:SATRE S SATMAP=SATMAP*2+1" V SAT:-3:SATMAP:1 S SAT=SAT+1
 I SATEND>SATNO F J=SATNO+(SATRE'=0):1:SATEND-1 V SAT:-3:#FF:1 S SAT=SAT+1
 Q
ASKR ;
ASKR1 ;
 S X="Y" Q
CIRSTOP ; from server when remote system goes down
 D GETVG^%VGUTIL
 ; look for rvgs mounted from remote system
 S VGIN="" F  S VGIN=$O(VG(VGIN)) Q:VGIN'?1.N  D VGINFO^%VGUTIL2(VGIN,1) D
 . L +SUSPRVG(VGIN)
 . I VGSTATE=3,VGRVG,VGCKT=CIR D
 .. D RemapAUm^%msrpath(VGIN)
 .. S VGFLAGS=$ZB(VGFLAGS,#1+#2+#4,7) D SETVGFF^VGUTIL2(VGFLAGS) ;(8) suspend access
 .. D SUSPRVG^VGUTIL2(VGIN,SYS) ;(8)Save SYS name & set VG to MOUNTING
 . L -SUSPRVG(VGIN)
 ; look for local vgs mounted by remote system
 F VGIN=0:1:32-1 S Z=$V(CIR+264+VGIN,-3,1) I Z D VGUSE^VGUTIL2(VGIN,-Z)
 Q
