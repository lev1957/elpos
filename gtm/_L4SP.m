%L4SP ;DJM;DISPLAY AVAILABLE SPACE; [ 08/15/2000  5:00 PM ] [ 05/25/93  10:25 AM ]
 ;Copyright Micronetics Design Corp. @1984
 ;;W !?10,$P($P($ZV,","),"-")," - ","Disk Space/Free Space Utility",!?16,$ZHL(1,"dd-MON-yy")," ",$ZHL(2,"bh:mm P")
 O 63::0 I '$T W !,"VIEW buffer busy." Q
 NEW
 D GETVG^%VGUTIL S %NOSHOW=0
 I VG=1 S %VGI=0 D DISPVG G EXIT
 D SPACE
EXIT ;
 C 63
 Q
SPACE ;DISPLAY MOUNTED DATABASES
 R !!,"Select volume group to display <ALL>: ",%VGNA
 I %VGNA="^L" W ! D VGLIST^%VGUTIL G SPACE
 I %VGNA="?" W !!,"Enter the name or number of the volume group to be displayed.",!,"Enter <RETURN> to display all volume groups.",!,"Enter '^L' for a list of mounted volume groups.",!,"Enter '^' or '^Q' to exit" G SPACE
 Q:%VGNA="^"
 I %VGNA="" G MNTVG
 I %VGNA'?3U&%VGNA'?1.N W "... Invalid volume group name." G SPACE
 I '$D(VG(%VGNA)) W "... not a mounted volume group." G SPACE
 S:%VGNA?3U %VGI=VG(%VGNA)
 S:%VGNA?1.N %VGI=%VGNA,%VGNA=VG(%VGI)
 D DISPVG Q
MNTVG ;DISPLAY ALL MOUNTED VOLUME GROUPS
 D GETVG^%VGUTIL S %VGI=0,%NOSHOW=0
MNTVG1 ;
 D DISPVG S %VGI=$O(VG(%VGI)) Q:%VGI'?1.N
 D PAUSE Q:%FLAG
 G MNTVG1
DBMAINT(%VGI) ;
 O 63 S %NOSHOW=0 D DISPVG Q
PAUSE ;
 S %FLAG=0 W !,"<>" R %I S:%I="." %FLAG=1 Q
DISPVG ;DISPLAY ONE VOLUME GROUP
 D VGINFO^%VGUTIL2(%VGI),OS Q:'VGINAME
 D ^%L1C
 S %TOTBLK=0,%FTOTBLK=0
 I %ENGLISH D
 .W !!?5,"Volume Group:  ",VGNAME
 .W "   Index:  ",%VGI
 .I VGRVG W "  (Remote on ",VGCIRN,")"
 .E  W:VGRESBLK "    DKRES reserved blocks:  ",VGRESBLK
 .W !!?5,"Vol",?12,"Maps",?20,"Tot Blks",?30,"Free Spc",?43,"%-Free",?53,$S(%OS:"Host File Name",1:"Disk Address")
 I '%ENGLISH D
 .W %HBR
 .W !!?5,VGNAME," : dveaw "
 .W %VGI," : qwcpi` "
 .W !!?5,"dveaw",?12,"dtn",?20,"  k""dq",?30,"  iept",?43,"%-iept",?53,$S(%OS:"mipezp qiqa",1:"zaezk")
 .W %ENG
 W !?5,"---",?12,"----",?20,"--------",?30,"--------",?43,"------",?53,"--------------"
 D INT
 W:VGVOLS>1 !,?20,"========",?30,"========",?43,"======",!,?20,$J(%TOTBLK,8,0),?30,$J(%FTOTBLK,8,0),?43,$J(%FTOTBLK*100/$S(%TOTBLK:%TOTBLK,1:1),6,2)
 K %DB,%SZ,%SP,%I,%J,%TOTBLK,%FTOTBLK
 Q
INT N (%FTOTBLK,%TOTBLK,%VGI,%NOSHOW,VGVOLS) I '$D(%NOSHOW) S %NOSHOW=1
 O 63 S (%TOTBLK,%FTOTBLK)=0 I '$D(%VGI) S %VGI=0
 D VGINFO^%VGUTIL2(%VGI),OS
 S %SPFBLK=0 F %DB=0:1:VGVOLS-1 D DBDISP S %SPFBLK=%SPFBLK+VOLBLKS
 Q
INT1 ;
 N (%DB,%SP,%SZ,%VGI,VGVOL)
 S (%TOTBLK,%FTOTBLK)=0,%NOSHOW=1,%SPFBLK=$P(VGVOL(%DB),"^",2)
 D OS,DBDISP
 Q
DBDISP ;
 D VOLINFO^%VGUTIL2(%VGI,%DB)
 D DBDISP1
 I '%NOSHOW W !?5,$J(%DB,2,0),?11,$J(VOLMAPS,4,0),?20,$J(%SZ,8,0),?30,$J(%SP,8,0),?43,$J(%SP*100/$S(%SZ:%SZ,1:1),6,2),?53,VOLDBNA
 S %TOTBLK=%TOTBLK+%SZ,%FTOTBLK=%FTOTBLK+%SP
 Q
DBDISP1 ;GET TOTAL BLOCKS & TOTAL FREE BLOCKS
 S %SP=0,%SZ=VOLDBSZ
 F %K=0:1:VOLMAPS-1 V %K*512+%SPFBLK+1:"G"_%VGI S %SP=%SP+$S($V(1022,0,2)>511:0,1:$V(1022,0,2))
 Q
OS S %OS=$V(0,-4,2)#16 Q
