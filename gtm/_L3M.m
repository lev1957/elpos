DBMAINT3 ;JWC;MOUNT VOLUME GROUPS [ 03/30/92  3:28 PM ]
 ;COPYRIGHT MICRONETICS DESIGN CORP. @1990
 ZF  D PTRS^%VGUTIL,OS^%VGUTIL,DSK^%VGUTIL1:'OS,GETVG^%VGUTIL K %DEV
 D VGSLOT I QF ZU 0 W !,"No room to mount another volume group" Q
 I OS D GETHFS^%SDEV I '%DEV ZU 0 W *7,!!,"No HFS devices available..." K %DEV Q
RETRY D HNAME Q:QF  D VGNAME I QF ZU 0  W !,"Volume is not initialized",*7 G RETRY
 I $D(VG(VGNAME)) D QAGN G:QF=1 RETRY Q:QF
 I VIN ZU 0 W !,*7,"This is not a volume 0" G RETRY
 ZU 0 W !,"Mounting."
 S %VGI=VGIN D START Q:QF
 D MOUNT^TRANSLA1
 ZU 0 W:VGIN "done." C 0 ;D DBMAINT^%SP
 Q
START D GETVOLS I QF ZU 0 W !,"Error in finding volumes for this volume group",*7 Q
 D CHKVOLS I QF ZU 0 W !,"mounting aborted." Q
 D MTVOLS^MOUNT,MOUNT,SETSAT^UMOUNT,SETUCI^MOUNT
 S $ZS="" I $D(^ ("DDP")) S %ZT=$ZT,$ZT="ZG "_$ZL_":PLDER" D DBCHG^DDP S $ZT=%ZT
PLDER I $ZS'="",'$F($ZS,"<PLDER") G:%ZT'="" @%ZT Q  ; ignore PLDER for DDP
 Q
STU ; STU ENTRY POINT
 D PTRS^%VGUTIL,OS^%VGUTIL,DSK^%VGUTIL1:'OS,GETVG^%VGUTIL
 S:OS %DEV=51 D CHKNAME Q:QF
 X "ZF" O 63
 D VGNAME Q:QF
 I VGIN,$D(VG(VGNAME)) F X=65:1 S $E(VGALT,3)=$C(X) I '$D(VG(VGALT)) S X=VGALT D HASH^%VGUTIL S $P(LABEL(0),"^",5)=Y Q
 G START
MOUNT S VGOF=$V(VGIN*4+VGTAB)
 V VGOF:-3:VGALT:3:1,VGOF+10:-3:VGMAP:2,VGOF+12:-3:VGBLK:4
 V VGOF+30:-3:VOLS:2,VGOF+4:-3:$P(LABEL(0),"^",5):2
 V VGOF+28:-3:0:2 ; ptr to 1st free bit in SAT
 Q
CHKVOLS Q:VOLS<2  F I=1:1:VOLS-1 D CHKVOL
 Q
CHKVOL ;
 S VIN=$P(LABEL(I),"^",7),VMAP=$P(LABEL(I),"^",6),VN=$P(LABEL(I),"^",1),VMAG=$P(LABEL(I),"^",3) ZU 0  S QF=0
 I VIN'=I ZU 0 W !,"** WARNING ** volume ",I," has volume number ",VIN,*7
 I VN'=VG0N(I) ZU 0 W !,"** WARNING ** volume ",I,"'s name is '",VN,"' but known to volume 0 as ",VG0N(I),*7
 I VMAP'=VG0M(I) ZU 0 W !,"** WARNING ** volume ",I," has ",VMAP," map(s) but known to volume 0 as ",VG0M(I)," map(s)",*7
 I VMAG'=MAGIC ZU 0 W !,"** WARNING ** volume ",I,"'s magic is",VMAG," but known to volume 0 as ",MAGIC,*7
 Q
GETVOLS S QF=0 Q:VOLS<2  D VOLNAME:OS,VOLDSK:'OS Q
VOLNAME F I=1:1:VOLS-1 ZU 0 W:'$G(STUAUTO) "." S (HNAME,VOLNA(I))=$V(I*64,0,64,1) D CHKNAME G:QF VOLBAD
 F I=1:1:VOLS-1 S HNAME=VOLNA(I) ZU 0 W:'$G(STUAUTO) "." D LABEL^MOUNT C %DEV S LABEL(I)=LABEL
VOLBAD Q
VOLDSK ; GET OTHER VOLUMES ADDRESS FOR SA
 U 63:(:::"T") ZU 0
 S DSK="" F I=1:1 S DSK=$O(%DSK(DSK)) ZU 0 W:'$G(STUAUTO) "." Q:DSK=""  S HNAME=DSK D LABEL^MOUNT I $P(LABEL,"^",7),$P(LABEL,"^",3)=MAGIC,($P(LABEL,"^",2)=VGNAME) DO
 .NEW P7 S P7=$P(LABEL,"^",7)
 .I $D(LABEL(P7)) S QF=2_"^"_$P(LABEL(P7),"^",8)_"^"_$P(LABEL(P7),"^")_"^"_$P(LABEL,"^",8)_"^"_$P(LABEL,"^") Q
 .S LABEL(P7)=LABEL
 I +QF=2 ZU 0 W *7,!!,"Error: duplicate volumes",!?3,"disk address ",$P(QF,"^",2),", volume name=",$P(QF,"^",3),!?3,"disk address ",$P(QF,"^",4),", volume name=",$P(QF,"^",5) S QF=1 Q
 F I=1:1:VOLS-1 I '$D(LABEL(I)) ZU 0 W !,"Unable to locate volume number ",I," (",VG0N(I),") of volume group ",VGNAME S QF=1
 U 63:(:::"C") ZU 0
 Q
VGNAME S QF=0 ZU 0 W:'$G(STUAUTO) "." K LABEL
 U 63:(:::"T") ZU 0
 D LABEL^MOUNT U 63:(:::"C") ZU 0  I LABEL="" S QF=1 Q
 S LABEL(0)=LABEL,VIN=$P(LABEL,"^",7)
 S (VGALT,VGNAME)=$V(512+8,0,3,1),MAGIC=$V(512+16,0,4)
 I VGNAME'?3A!(MAGIC=0) S QF=1 Q
 S VGBLK=$V(512+36,0,4),VGMAP=$V(512+40,0,2),VGUCI=$V(512+32,0,4),VOLS=$V(512+42,0,2)
 I VOLS>1 F I=1:1:VOLS-1 S VF=I-1*12+512+44,VG0N(I)=$V(VF,0,8,1),VG0M(I)=$V(VF+8,0,2)
 C:$D(%DEV) %DEV Q
HNAME ;
 I $D(^MOUNT) S HNAME=^MOUNT G CHKNAME
 ZU 0 W !!,"Enter ",$S(OS:"host file name",1:"disk address") R " for volume group: ",X S QF=0,HNAME=X I X="^Q"!(X="^q")!("^"[X) S QF=1 Q
 I HNAME?.E1C.E ZU 0 W !,"Invalid characters entered",*7 G HNAME
 I HNAME["?" ZU 0 W !!?3 ZU 0 W:'OS "Enter the hexadecimal address of the disk which"
 I  ZU 0 W:OS "Enter the full name of the host operating system file which"
 I  ZU 0 W !?3,"contains the first volume of the volume group to mount."
 I  ZU 0 W:'OS !?3,"Enter '^L' for a list of accessible disks."
 I  ZU 0 W !?3,"Enter '^' to return to the previous question."
 I  ZU 0 W !?3,"Enter '^Q' to exit to the utility." G HNAME
 D CHKNAME G:QF HNAME Q
CHKNAME ;
 S QF=0 G:'OS CHKNAME1 O %DEV:(HNAME:"R") U %DEV S ZA=$ZA C %DEV
 I ZA<0 ZU 0 W !,"File name ",HNAME," does not exist." S QF=1 Q
 O 63 O %DEV:(HNAME:"CBR") Q
CHKNAME1 I HNAME="^L" S X="" ZU 0 W !,"Accessible disks are:",!
 I  F I=0:1 S X=$O(%DSK(X)) Q:X=""  ZU 0 W ?(I#10*8),X ZU 0 W:$X>70 !
 I  S QF=1 Q
 I '$D(%DSK(HNAME)) ZU 0 W !,"Disk ",HNAME," not available" S QF=1 Q
 Q
QAGN ;
 ZU 0 W !,"You have selected volume group '",VGNAME,"' which is already mounted"
 R !,"To continue mount, enter an alternate volume group name: ",X
QAGNR ;
 I X="^L"!(X="^l") D VGLIST^%VGUTIL G QAGNX
 I X="^" S QF=1 Q
 I X="^Q" S QF=2 Q
 I X?3U S VGALT=X D HASH^%VGUTIL S $P(LABEL(0),"^",5)=Y,QF=0 Q
 ZU 0 W !,"   Each mounted volume group must have a unique 3 letter name."
 ZU 0 W !,"   Since the volume group you want to mount has the same name "
 ZU 0 W !,"   as one which is already mounted, you must give it a "
 ZU 0 W !,"   surrogate name which will be valid as long as it is mounted."
 ZU 0 W !,"   Enter '^L' to see a list of mounted volume groups."
 ZU 0 W !,"   Enter '^' to return to the previous question"
 ZU 0 W !,"   Enter '^Q' to exit the utility."
QAGNX R !!,"Please enter an alternate volume group name: ",X G QAGNR
VGSLOT S QF=1 F VGIN=1:1:7 S VGOF=$V(VGIN*4+VGTAB) Q:'VGOF  I '$V(VGOF+4,-3,2) S QF=0 Q
