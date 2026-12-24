%L2VWOS(%A,%M,%L1OS) ;       [ 13.04.01  2:10 PM ] [ 02/12/99  1:05 AM ] [ 12/05/96  9:12 AM ]
 ;-- %SH - NUMBER OF CURRENT LINE
 ;-- %L1OS: =1 - NO EDIT
 ;          =2 - NO DELETE
 ;          =3 - NO ROUTINE RESTORE
 ;          =4 - NO GLOBAL RESTORE
 ;          =5 - NO COPY
 ;----------------------------------
 N %II Q:'$D(%L1OS)
 ;;-------------------  VIEW
 N $ZT S $ZT=""
 I $C(%A)="V"!($C(%A)="v"),$P($$SP1^%L1FRM(@%M)," ",2)'["<" D  G END
 .S %NMF=$$NM^%L1OS(@%M)
 .X %chista N %HBRY
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%NMF,%HBRY)
 .S %S2V("NOHB")="" D ^%L1C,^%S2V
 ;;
 ;;-------------------  EDIT
 ;;
 I $C(%A)="E"!($C(%A)="e")!($C(%A)="w"),%L1OS'[1 D  G END
 .S %NMF=$$NM^%L1OS(@%M)
 .X %chista N (%NMF) S %TIP="G" D ^%L1HFS
 ;;
 ;;------------------- DELETE
 ;;
 I $C(%A)="D"!($C(%A)="d"),%L1OS'[2 D  G END
 .S %NMF=$$NM^%L1OS(@%M)
 .X %chista W !!,%NMF S %Q("Z")="DELETE",%Q("U")="N",%Q("V")="." D ^%S1ASK Q:'YES!(YES=".")
 .S %ER=$$^%L1ZOS(2,%NMF) I %ER<0 D ^%L1OS1 W !! H 2 Q
 .W "  ...DELETED." H 1 F %II=%SH:1 Q:'$D(^TEMPo($P,%II+1))  S ^TEMPo($P,%II)=^TEMPo($P,%II+1)
 .K ^TEMPo($P,%II) I '$D(^TEMPo($P,%SH)) S %SH=%SH-1
 ;;
 ;;------------------- ROUTINE RESTORE
 ;;
 I $C(%A)="R"!($C(%A)="r"),%L1OS'[3 D  G END
 .D SAVE
 .S %NMF=$$NM^%L1OS(@%M)
 .X %chista W !!,%NMF S %Q("Z")="RESTORE",%Q("U")="N",%Q("V")="." D ^%S1ASK Q:'YES!(YES=".")
 .S %FN=%NMF O %FN:(REWIND:READONLY):2 E  U 0 W !,"*** FILE "_%FN_" IN USE !" Q
 .N (%FN,%DEV,%UPRCOD,%XMSGV,%XMSG,%XMSGN) D ^%L1C S NAME=" ROUTINE ",ZAP=0 W !?10,$C(27,91,55,109)," ",$$^%L1ZU(0)," ",$C(27,91,48,109),"   ",$P($P($ZV,","),"-")," - ROUTINE RESTORE UTILITY " D INT^%L1RR
 ;;
 ;;------------------- GLOBAL RESTORE
 ;;
 I $C(%A)="G"!($C(%A)="g"),%L1OS'[4 D  G END
 .D SAVE
 .S %NMF=$$NM^%L1OS(@%M)
 .X %chista W !!,%NMF S %Q("Z")="RESTORE",%Q("U")="N",%Q("V")="." D ^%S1ASK Q:'YES!(YES=".")
 .S %FN=%NMF O %FN:(REWIND:READONLY):2 E  U 0 W !,"*** FILE "_%FN_" IN USE !" Q
 .N (%FN,%DEV,%UPRCOD,%XMSG,%XMSGV,%XMSGN) D ^%L1C S NAME=" GLOBAL " K ^L1ADR($J) W !?10,$C(27,91,55,109)," ",$$^%L1ZU(0)," ",$C(27,91,48,109),"   ",$P($P($ZV,","),"-")," - GLOBALS RESTORE UTILITY " D SDEV+1^%L1GR
 ;;
 ;;------------------- COPY
 ;;
 I $C(%A)="C"!($C(%A)="a"),%L1OS'[5 D  G END
 .D SAVE
 .S %NMF=$$NM^%L1OS(@%M)
 .S %FN=%NMF O %FN:(READONLY:REWIND):2 E  U 0 W !,"*** FILE "_%FN_" IN USE !" Q
 .N (%NMF,FN,%DEV,%UPRCOD,%XMSG,%XMSGV,%XMSGN) D ^%L1C U $P X %chista
 .S %S=%NMF,%L1GET="" D Z1^%L1COPY
 ;;
 ;;------------------- LIST
 ;;
 I $C(%A)="L"!($C(%A)="l"),$D(%L1OS) D  G END
 .S %NMF=$$NM^%L1OS(@%M)
 .D SAVE N (%PATH,%M,%UPRCOD,%XMSGV,%XMSG,%XMSGN,%NMF) D ^%L1C
 .S %FN="",%DEV="",%OFN="",%PRM2=""
 .X %chista W !!,%NMF S %FN=%NMF D OPEN^%FLIST
SAVE ;
 Q
END Q
