%L1TESTM ; [ 04/09/98 12:44 PM ] [ 01/15/98  3:36 PM ] [ 06/06/97 10:00 AM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 K ^%L1TESTM
BG0 I $G(^%L1TESTM)=1 G END
 K (%SH) K ^test($J) N $ZT S $ZT="ZG "_$ZL_":BDK"
 S %I1=0
 F %I=1:1:100 S %M1(%I)="AAAAAAAAAAAAA"
 F %I=1:1 Q:$S<1000  S %M(%I)=%I,%I1=%I
BDK ;
 I $ZS["CTRAP" S ^%L1TESTM=1 G END
 K %M1 S $ZT="ZG "_$ZL_":"
 F %I=1:1:%I1 I %M(%I)'=%I ZU 1 W !,$J,": MEMORY TEST ERROR ! ",%I G BG0
 S %SH=$G(%SH)+1 ZU 1 W !,$J,": MEMORY TEST N",%SH," - OK" H 1
 ZU 1 W !,$J,": DISK TEST START:"
 S $ZT="ZG "_$ZL_":BDK2",%I1=0
 F %I=1:1:100 S ^test($J,"R")="AAAAAAAAAAAAA"
 F %I=1:1 S ^test($J,%I)=%I I '(%I#1000) ZU 1 W $J,"," H 1 I $G(^%L1TESTM)=1 G END
BDK2 K ^test($J,"R")
 F %I=1:1:%I1 I ^test($J,%I)'=%I ZU 1 W !,$J,": DISK TEST ERROR ! ",%I G BG0
 ZU 1 W !,$J,": DISK TEST N",%SH," - OK" H 1
 G BG0
END ZU 1 W !!,$J,": *** END OF TEST *** ",! K ^test($J) Q
