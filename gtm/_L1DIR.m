%L1DIR ; SAVE UCI STATUS TO FILE '#DIR' [ 05/23/99  5:05 PM ] [ 10/17/93 11:22 AM ]
GO O 63::0 E  U 0 W *7,!,"VIEW BUFFER BUSY, TRY AGAIN LATER" Q
 D GETVG^%VGUTIL S VGTAB=$V(10,-5)
 S $ZT="ZG "_$ZL_":ERR^%L1DIR"
 O 51:("#DIR":"A"):1 E  U 0 W *7,!," DEVICE 51 BUSY " Q
 U 51
 W !!,?5,$P($P($ZV,","),"-")," UCI Status",?$X+5,$ZD($H),?$X+5 D ^%T W !!
 F VGI=0:1:VG-1 D DISPUCI I VGI=(VG-1) D LEG
EXIT ;
 C 63,51 K VGTAB,VGI,VG
 Q
 ;ASK SYSTEM NAME IF APPROPRIATE
DISPUCI ;DISPLAY UCITABLE IN ONE VOLUME GROUP
 D GETVOL^%VGUTIL S VGTAB=$V(10,-5)
 K UCICNT S UCICNT=0 F X=1:1:$V(12,-4,2) I $ZU(X,VGI)'="" S UCICNT(X)="",UCICNT=UCICNT+1
ST W !,"Volume group index : ",VGI
 W !,"Volume group name : ",$V($V(VGI*4+VGTAB),-3,3,1),!
 I 'UCICNT W !,"No UCIs defined.",! Q
 S UCTB=$V($V(VGI*4+VGTAB)+20) ;GET UCI TABLE
 S T(0)=0,T(1)=7,T(2)=13,T(3)=24,T(4)=35,T(5)=46,T(6)=57,T(7)=68,T(8)=80
 W !,?T(0),"UCI",?T(1),"UCI",?T(2),"Global",?T(3),"Routine",?T(4),"Rtn Exp/",?T(5),"Data Exp/",?T(6),"Ptr exp/",?T(7),"Jrnl stat/"
 W !,?T(0),"Index",?T(1),"Name",?T(2),"Directory",?T(3),"Directory",?T(4),"Exp Lim",?T(5),"Exp Lim",?T(6),"Exp Lim",?T(7),"Pword/Lib"
 W ! F I=0:1:7 W ?T(I),$E("--------------",1,T(I+1)-T(I)-2)
LOOP F UCI=1:1:$V(12,-4,2) D:$D(UCICNT(UCI)) PRINT
 Q
LEG W !!,"Legend:"
 W !,"Directories are given as actual block numbers.",!,"Expansion pointers are expressed as Map numbers."
 K UCICNT,UCTB,T,UCI,UCSTA,UC,X
 Q
PRINT ;
 S UCSTA=UCI-1*32+UCTB,UC(1)=$V(UCSTA,-3,2),X=UC(1) D UNHASH^%VGUTIL S UC(1)=X ;UNHASH NAME
 S UC(2)=$V(UCSTA+4,-3,4),UC(3)=$V(UCSTA+8,-3,4)
 F UC=4:1:9 S UC(UC)=$V(UCSTA+$P(";;;20;16;12;22;18;14",";",UC),-3,2)
 S UC(10)=$S($V(UCSTA+30,-3,1)\128:"YES",1:"NO")
 S UC(11)=$V(UCSTA+24,-3,3,1) S:UC(11)=$C(0,0,0) UC(11)=""
 S UC(12)=$V(UCSTA+31,-3,1)
 W !,?T(0),$J(UCI,3),?T(1),UC(1)
 S CHG=UC(2) D CONV S UC(2)=CON W ?T(2),UC(2) ;gdir
 S CHG=UC(3) D CONV S UC(3)=CON W ?T(3),UC(3) ;rdir
PEXP W ?T(4),UC(4)+1 ;rtn exp
 W ?T(4),"/" I UC(7)<#FFFF W UC(7)+1 ;rtn exp limit
 E  W "NONE"
 W ?T(5),UC(5)+1 ;gdat exp
 W ?T(5),"/" I UC(8)<#FFFF W UC(8)+1 ;gdat exp limit
 E  W "NONE"
 W ?T(6),UC(6)+1 ;gptr exp
 W ?T(6),"/" I UC(9)<#FFFF W UC(9)+1 ;gptr exp limit
 E  W "NONE"
 W ?T(7),UC(10) ;journaling
 W ?T(7),"/",UC(11),"/",UC(12),!
 Q
CONV F VOLN=0:1:VGVOL-1 Q:CHG<$P(VGVOL(VOLN),"^",2)
 I CHG<$P(VGVOL(VOLN),"^",2) S VCC=VOLN-1
 E  S VCC=VOLN
 S XX(1)=VCC,XX(2)=CHG-$P(VGVOL(VCC),"^",2)-1 K VOLN,VCC
 S CON=XX(1)_":"_(XX(2)+1)
 Q
ERR ;
 I $F($ZS,"<INRPT>") U 0 W !!,"...Aborted." D EXIT V 0:$J:$ZB($V(0,$J,2),#0400,7):2
 Q
I ;
 O 63::0 E  U 0 W *7,!,"VIEW BUFFER BUSY, TRY AGAIN LATER" Q
 D GETVG^%VGUTIL S VGTAB=$V(10,-5)
 S $ZT="ZG "_$ZL_":ERR^%L1DIR"
 O 51:("#DIR1":"A"):1 E  U 0 W *7,!," DEVICE 51 BUSY " Q
 U 51 W !!,$$^%L1DC($H,1),!!
 F VGI=0 D
 .D GETVOL^%VGUTIL S VGTAB=$V(10,-5),MGR=$$^%L1ZU(0)
 .K UCICNT S UCICNT=0 F X=1:1:$V(12,-4,2) I $ZU(X,VGI)'="" S UCICNT(X)="",UCICNT=UCICNT+1
 .S N="" F  S N=$O(UCICNT(N)) Q:N=""  D
 ..V 2:$J:N:2,108:$J:42000:4
 ..S N1="^" F  S N1=$O(@N1) Q:N1=""  S N1="^"_N1 W !,$ZU(N)," ",N1,$J("",10-$L(N1)),$ZBN(@N1)
 ..V 2:$J:+$ZU("MGR"):2,108:$J:60000:4
 C 51 Q
