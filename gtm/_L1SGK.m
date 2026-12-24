%L1SGK ;CDS;DISK BLOCK DUMP; [ 04/28/94  2:59 PM ]
 ;COPYRIGHT MICRONETICS DESIGN CORP @1984
 S $ZT="ZG "_$ZL_":ERR1^%L1SGK"
 W !?10,$P($P($ZV,","),"-")," - Block Dump Utility"
 O 63::0 E  U 0 W !,"VIEW BUFFER IN USE, TRY LATER." Q
 S %LR="",R="" K %POINT
 O 54:("#GLOBAL.RES":"W")
ASK G:$D(%INT) EXIT S $ZT="ZG "_$ZL_":ERR1^%L1SGK" U 0 R !,"FROM BLOCK: ",%BN G EXIT:%BN=""!(%BN="^Q"),DEV:%BN="^"
 G:%BN'="?" ASK1
 W !,"Enter block number in one of the following forms:",!
 W !,"  bn",!,"  vn:bn",!,"  bn:vg",!,"  vn:bn:vg",!,"  exp",!,"  *",!
 W !,"Where vn is the volume number (0 is the default),"
 W !?6,"bn is the relative block number,"
 W !?6,"vg is a 'G' followed by the volume group index (default is current)."
 W !?6,"exp is a MUMPS expression (i.e., X+3),"
 W !?6,"* means the block currently in the View buffer.",!
 G ASK
ASK1 ;
 S $ZT="ZG "_$ZL_":ERR^%L1SGK"
 R !,"  TO BLOCK: ",%BNF G EXIT:%BNF=""!(%BNF="^Q"),DEV:%BNF="^"
 R !,"    GLOBAL: ",%GLB G EXIT:%GLB=""!(%GLB="^Q"),DEV:%GLB="^"
 I %GLB'["(" S %GLB=%GLB_"("
 R !,"ALL BLOCKS ? (1/0) : ",%ALLBLK I %ALLBLK'=1 S %ALLBLK=0
DEV S %DEV=$P U 0 D:%DEV=$P CRT^%SDEV G:$D(QUIT) EXIT S %ID='(%DEV=$P)
 D SCRL G:%SC="^" DEV G:%SC="^Q" EXIT
ASK2 ;
 I %BN'="*",%BN'?1.N,%BN'?1N1":"1.N,%BN'?1N1":"1.N1":"1"G"1N,%BN'?1.N1":"1"G"1N,%BN'?1N1":"1.N1":"1""""1"G"1N1"""",%BN'?1.N1":"1""""1"G"1N1"""" S @("%BN="_%BN)
 I %BN'="*" S X=%BN D VB^DBFIX G:'$D(X)#10 ASK S %BN=X
 V:%BN'="*" %BN:$S($D(VG)#10:VG,1:"")
INT1 S %LR=%BN
 ; DEV S %DEV=$P U 0 D:%DEV=$P CRT^%SDEV G:$D(QUIT) EXIT S %ID='(%DEV=$P)
 ; D SCRL G:%SC="^" DEV G:%SC="^Q" EXIT
 U 63 S %B=$ZA U %DEV
 W !!,"Block ",%B S X=%B D BN^%L1SGK1 W "  (",Y,")" W:$D(VGI) ?25,"Volume group ",VGI
 I +$P(Y,":",2)=0 D BLKDMP^VGLABELE S R="" G ASK
 S %T=$V(1020,0,1),%T2=$V(1021,0,1,3) I $E(%T2,5) W !,"Block awaiting garbage collection"
 I %T>12!'%T W *7,!,"Uninitialized block, or invalid block type" G ASK
 I %T'=3 S %BN=%BN+1 Q:%BN>%BNF  G ASK:%BN=0,ASK2
 O 54:("#GLOBAL.RES":"A") D DATA^%L1SGK1 C 54
 ; D:%T=3 @($P("GDIR^PTR^DATA^XDATA^RDIR^RTNHDR^RTN^MAP^JRNL^SBP^SPDIR^SPBLK","^",%T)_"^%L1SGK1")
 ; I %T=3 W !,%B,"   ",%BN
 ; W !!!,%B,"   ",%BN
 I $G(%POINT)=999 W "   ",*27,"[7m"," POINTER ERROR ",*27,"[0m" W *7 R "  <>",R Q
 S R="" S %BN=$S(%ALLBLK=1:%BN+1,'$G(BNL):%BN+1,1:Y) Q:%BN>%BNF  G ASK:%BN=0,ASK2
EXIT I $D(%DEV),$D(%ID),%ID U %DEV W !! U 0 C:%DEV'=$P&+%DEV %DEV
 I '$D(%INT) C 63,54 K VG,VGI,VGVOL,VGTAB,%BL,%LR,%SC,%T2,FBLK,BNL,R,Y,Z
 K %C,%I,%J,%L,%L2,%L3,%N,%N2,%OF,%T,%DEV,%ID,%BN,%B,%LN,%P,%INT,A,B,BAK,C,D,E
 K COLL,D,F,GBN,GLB,GN,I,JRN,K,KEY,MAX,PSZ,PTR,OFST,QUI,UNT,SAVE,STRING,TYPE,UC,UI,USZ,UT,X
 Q
ERR I $F($ZS,"<INRPT>") U 0 W !!,"Aborted ..." G ASK
 D EXIT Q
ERR1 I $F($ZS,"<INRPT>") U 0 W !!,"...Aborted." D EXIT V 0:$J:$ZB($V(0,$J,2),#0400,7):2
 Q
INT S %INT=1,%ID=1,%DEV=$P,%BN="*" G INT1
SCRL I %ID S %SC=0 Q
 R !,"Do you want to scroll? <N> ",%SC S:%SC="" %SC="N"
 I %SC?1.N,%SC>0 S $Y=0 Q
 I %SC=$E("NO",1,$L(%SC))!(%SC=$E("no",1,$L(%SC))) S %SC=0 Q
 G SCRL1:%SC=$E("YES",1,$L(%SC)),SCRL1:%SC=$E("yes",1,$L(%SC))
 Q:(%SC="^")!(%SC="^Q")
 W !,"Enter ""Y"" if you want the listing to pause every 'n' lines and wait for a",!,"Carriage Return before continuing. You will be prompted for 'n'."
 W !,"Or, you may enter directly the number of lines per screen."
 G SCRL
SCRL1 W !,"How many lines per screen? <",$S(%ID:60,1:20),"> " R %SC S:%SC="" %SC=$S(%ID:60,1:20)
 I %SC?1.N,%SC>0 S $Y=0 Q
 G:%SC="^" SCRL Q:%SC="^Q"
 W !,"Enter the number of lines to list before pausing for a Carriage Return." G SCRL1
