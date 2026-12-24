%L1BLK ;CDS;DISK BLOCK DUMP; [ 03/29/92  3:34 PM ]
 ;COPYRIGHT MICRONETICS DESIGN CORP @1984
 O 63::0 E  U 0 W !,"VIEW BUFFER IN USE, TRY LATER." Q
 S %LR="",R="" G INT00
ASK1 ;
 S $ZT="ZG "_$ZL_":ERR^%L1BLK"
 I %BN'="*",%BN'?1.N,%BN'?1N1":"1.N,%BN'?1N1":"1.N1":"1"G"1N,%BN'?1.N1":"1"G"1N,%BN'?1N1":"1.N1":"1""""1"G"1N1"""",%BN'?1.N1":"1"#"1"G"1N1ÌDAÀÈ
       H`&H$Ha88gÉ'åHd "`fgÄHIP“ˆsàÈKÈˆHÉ+çDäˆ…$f&*id
d¨IÇ«¡D
ÇD¨IÄç¤EDD¨I:$S($D(VG)#10:VG,1:"")
INT1 S %LR=%BN
 ;DEV S %DEV=$P U 0 D:%DEV=$P CRT^%SDEV G:$D(QUIT) EXIT S %ID='(%DEV=$P)
 ;D SCRL G:%SC="^" DEV G:%SC="^Q" EXIT
 U 63 S %B=$ZA U %DEV
 ;W !!,"Block ",%B
 S X=%B D BN^BLKDMP1
 ;W "  (",Y,")" W:$D(VGI) ?25,"Volume group ",VGI
 I +$P(Y,":",2)=0 D BLKDMP^VGLABELE S R="" Q  ;G ASK
 S %T=$V(1020,0,1),%T2=$V(1021,0,1,3) I $E(%T2,5) W !,"Block awaiting garbage collection"
 I %T>12!'%T Q  ;W !,"Uninitialized block, or invalid block type" Q  ;G ASK
 I %T'=3 Q  ;&(%T'=3)&(%T'=4)&(%T'=8) Q
 W !,"BLOCK ",%B
 W "  (",Y,")" W:$D(VGI) ?25,"VOLUME GROUP ",VGI
 S %I=0,%N="" D N^BLKDMP1
 ;D @($P("GDIR^PTR^DATA^XDATA^RDIR^RTNHDR^RTN^MAP^JRNL^SBP^SPDIR^SPBLK","^",%T)_"^%L1BLK1")
 S R="" Q  ;G ASK
EXIT Q
 ;-
ERR I $F($ZS,"<INRPT>") U 0 W !!,"Aborted ..." G EXIT ;G ASK
 G EXIT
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
 Q
INT00 ;
 I '$D(%POSIC) D ^%L1C
 N %HBRY W %ENG
ZI U 0 R !!,"FROM BLOCK:",BLOCK1 Q:BLOCK1=""
 W !!,"TO BLOCK :" R BLOCK2 G:"^"[BLOCK2 ZI
 S %DEV=$P U 0 D:%DEV=$P CRT^%SDEV G:$D(QUIT) EXIT S %ID='(%DEV=$P)
 D SCRL G:%SC["^Q" EXIT
 O 63 S $ZS="" F III=BLOCK1:1:BLOCK2 S %BN=III D ASK1 Q:$ZS'=""  I '(III#20) W !,III
 I $D(%DEV),$D(%ID),%ID U %DEV W !!
 U 0 C:%DEV'=$P&+%DEV %DEV
 I '$D(%INT) C 63 K VG,VGI,VGVOL,VGTAB,%BL,%LR,%SC,%T2,FBLK,BNL,R,Y,Z
 K %C,%I,%J,%L,%L2,%L3,%N,%N2,%OF,%T,%DEV,%ID,%BN,%B,%LN,%P,%INT,A,B,BAK,C,D,E
 K COLL,D,F,GBN,GLB,GN,I,JRN,K,KEY,MAX,PSZ,PTR,OFST,QUI,UNT,SAVE,STRING,TYPE,UC,UI,USZ,UT,X
 Q
