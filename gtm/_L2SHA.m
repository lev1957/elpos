%L2SHA ; FORMIROVANIE KRASIVOI SHAPKI ; SHEER ; 02/08/93 [ 05/20/98 10:21 AM ] [ 04/17/94  1:23 PM ]
  ; INPUT %L2SHA("L")     - LIST DLIN GRAF
  ;       %L2SHA(I) - NAZVANIE GRAF I #STPOKI SHAPKI
  ;       %L2SHA("LEFT")     - SMESHENIE OT LEVOGO KRAIA %L2SHA("LEFT")="C" CENTROVKA
  ;       %L2SHA("TOP")   - SMESHENIE OT BERXHEGO KRAIA
  ;
  ;       S %L2SHA("L")="10,4,8,6,12" K %STR,^l2sha($J)
  ;       S %L2SHA(1)="AAA\\BBBB\\CCCCCC\\DDD\\EEE"
  ;       S %L2SHA(2)="AAAAAA\\BB\\CCC\\DDD\\EEE"
  ;
  ;  OUTPUT: ^l2sha($J)
  ;---------------------------------------------------------------------
  N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%L2SHA,%L2SHAMC) D ^%L1C
  K ^l2sha($J) S %LL=%L2SHA("L")
  S %KG=$L(%LL,","),%L2SHA("LEFT")=$G(%L2SHA("LEFT"),0) I %L2SHA("LEFT")="C" D  S %L2SHA("LEFT")=80-(%L2SHA("LEFT")+%KG+1)\2
  .F I=1:1:%KG S %L2SHA("LEFT")=%L2SHA("LEFT")+$P(%LL,",",I)
  S %L2SHA("TOP")=$G(%L2SHA("TOP")),LIN=%L2SHA("TOP")+1
  F I=186,187,188,200:1:205 S C(I)=$C(I)
  I %OPT=65 S C(186)=$C(120),C(187)=$C(107),C(188)=$C(106),C(200)=$C(109),C(201)=$C(108),C(202)=$C(118),C(203)=$C(119),C(205)=$C(113)
1 ;;S $E(^l2sha($J,LIN),%L2SHA("LEFT"),200)=C(201)
  S ^l2sha($J,LIN)=C(201)
  F GR=1:1:%KG S ^l2sha($J,LIN)=^l2sha($J,LIN)_$TR($J("",$P(%LL,",",GR))," ",C(205))_$S(GR'=%KG:C(203),1:"") ; $C(209)
  S ^l2sha($J,LIN)=^l2sha($J,LIN)_C(187)
2 F I=1:1 Q:'$D(%L2SHA(I))  S LIN=LIN+1 D
  .;;S $E(^l2sha($J,LIN),%L2SHA("LEFT"),200)=C(186)
  .S ^l2sha($J,LIN)=C(186)
  .F GR=1:1:%KG D  S ^l2sha($J,LIN)=^l2sha($J,LIN)_$J(PIC,LL)_C(186)
  ..S LL=$P(%LL,",",GR),PIC=$P(%L2SHA(I),"\\",GR),LLP=$L(PIC),PIC=PIC_$J("",LL-LLP\2)
  .S %L2SHA("MC")=$TR(^(LIN),C(186),"|")
3 S LIN=LIN+1  ;;S $E(^l2sha($J,LIN),%L2SHA("LEFT"),200)=C(200)
  S ^l2sha($J,LIN)=C(200)
  F GR=1:1:%KG S ^l2sha($J,LIN)=^l2sha($J,LIN)_$TR($J("",$P(%LL,",",GR))," ",C(205))_$S(GR'=%KG:C(202),1:"")
  S ^l2sha($J,LIN)=^l2sha($J,LIN)_C(188)
  I $G(%OTL) W !,"12345678901234567890123456789012345678901234567890123456789012345678901234567890"
  U $P:(NOECHO:NOWRAP)
  I %TYPCRT["VT" W $C(27),"(0"
  S N="" F  S N=$O(^l2sha($J,N)) Q:N=""  S %XX=%L2SHA("LEFT"),%YY=N X %POSIC W ^(N)
  I %TYPCRT["VT" W $C(27),"(B"
  K %OTL
  Q
