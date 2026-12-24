%L1BDK ; [ 11/08/99 10:58 AM ] [
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 X %chista S %SAY=" TESTING OF PROGRAMMS FROM UCI "_$$^%L1ZU(0)_" " X %XMSGV
 W !!!!! N $ZT S $ZT="ZG "_$ZL_":ER"
 N %N,%I,%ZA,%ZB,%S1
 S %S1="S %ZA=$ZA,%ZB=$ZB,%I=%I+1 S ^TMPS111($J,%I)=%LIGHT1_%N_%CCL_""  LINE:""_$J(%ZA,4)_"" ,COL: ""_%ZB S %I=%I+1 S ^TMPS111($J,%I)=$T(+%ZA) S %I=%I+1 S ^TMPS111($J,%I)="""""
 K ^TMPS111($J)
 S %N="",%I=0,%J=0
C F %J=1:1 W:'(%J#20) "." S %N=$O(^ (%N)) Q:%N=""  X "ZL @%N ZS l1bdk::1 I $ZA X %S1"
 D ^%S2VIEW
 K ^TMPS111($J)
 Q
ER I $ZS["PROT" S $ZT="ZG "_$ZL_":ER" G C
