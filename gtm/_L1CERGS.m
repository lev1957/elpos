%L1CERGS ; RESTORING PROGRAMM CATALOG   [ 06.07.03 08:40 ] [ 25.06.03 22:14 ] [ 21.06.03 22:12 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 S PRDT="S DT=$S(A?2N1"".""2N1"".""2N:$$^%L1DC(A,3),1:$$^%L1DC($$^%L1DC(A,5),4))"
 S %GET=" 99 yiwz zeipkez belhw xefgiyl " D N^%L1GET Q:%S'=99
 K %ZR S %ZR="*",%ZE=".m" d init^%RSEL s out=0 d work^%RSEL
 S N="" F  S N=$O(%ZR(N)) Q:N=""  D
 .S A=$P($P($T(@("+1^"_N)),"[ ",2)," ") Q:'A  X PRDT
 .I DT S ^%ERGS(DT,N)="",IND=$O(^%ERGS(DT,N,99999),-1)+1 S:IND=1 ^%ERGS(DT,N,IND)="<RESTORE>" U 0 W "."
 S %GET="<DONE>" D N^%L1GET
 Q
