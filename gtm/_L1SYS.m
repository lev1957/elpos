%L1SYS ; [ 30.01.04 18:11 ] [
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN) D ^%L1C,^P1IN
M K MM S J=0 F I=1:1 S T=$T(MENU+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4)
 S MM(0)=" xferd "
 S MAC="MM" D ^%L2MENU
 I %I=1 G END
 D @MM1(%I) G M
END Q
 ;
MENU ;
 ;1;EXIT;;
 ;1;FILESYSTEM SHOW;1;
 ;1;DIRECTORY SHOW (SIZE SORT);2;
 ;1;FILES SHOW (SIZE SORT);3;
 ;1;ALIAS (.BASHRC);4;
 ;1;SHOW PROCESSES BY NAME;5;
 ;1;SHOW PROCESSES BY TERMINAL;6;
 Q  ;
1 ;
 zsy "df"
 S %GET="Press <ENTER>" D N^%L1GET
 q
2 ;
 u $p:ECHO
 S ZPR="Directory ( ^ - exit ) : <"_$ZDIR_"> "
 W !,ZPR
 r DIR I DIR="^" G E2
 I DIR="" S DIR=$ZDIR
 S FL="l1sys.du"
 C FL:DELETE
 O FL:(write:newversion) U FL
 W "#!/bin/bash",!
 W "cd "_DIR,!
 W "du | sort -r -n > l1sys.duvi",!
 W "vi l1sys.duvi",!
 C FL
 ZSY "bash "_FL
 C FL:DELETE G 2
E2 q
3 ;
 u $p:ECHO
 S ZPR="Directory ( ^ - exit ) : <"_$ZDIR_"> "
 W !,ZPR
 r DIR I DIR="^" G E3
 I DIR="" S DIR=$ZDIR
 S FL="l1sys.ls"
 C FL:DELETE
 O FL:(write:newversion) U FL
 W "#!/bin/bash",!
 W "cd "_DIR,!
 W "ls -l | sort --k=5,5 -nr > l1sys.lsvi",!
 W "vi l1sys.lsvi",!
 C FL
 ZSY "bash "_FL
 C FL:DELETE G 3
E3 q
4 ZSY "vi /root/.bashrc"
 Q
5 ;
 u $p:ECHO
 R !,"Name of process : ",ZN Q:ZN=""!(ZN="^")
 ZSY "ps -C "_ZN
 S %GET="Press <ENTER> "
 D N^%L1GET
 Q
