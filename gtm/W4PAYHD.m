W4PAYHD ; [ 21.08.18 11:16 ] [ 12.06.18 08:18 ] [ 12.02.17 15:45 ] 
 N (JB,%ARG,%REM)
 ;;S HZM=8 D PUT^%W1PRM("HZM",HZM)
 S HZM=$$GET^%W1PRM("HZM")
 ;
 I HZM<0,'$$^W4ISPART(HZM) D
 .W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 .W "<span style=""text-align:center;font-size:"_$$^W3FSZ(22)_""">"
 .D
 ..I $$^W4ASHRAM D  Q
 ...W $$^%W1DICT("PAYMENT")
 ..
 ..I $$GET^%W1PRM("VP")["GCOUP" W $$^%W1DICT("GIFTCOUPON") Q
 ..
 ..I $$GET^%W1PRM("VP")="ADVPAY" D  Q
 ...N LKH S LKH=$$GET^W4TMPANS("ADVPAY","CUSTOMNUMBER") Q:LKH=""
 ...N LKHNAME S LKHNAME=$$LKH^W4L(LKH)
 ...W LKH_" "_$$H2U^%L1FRM(LKHNAME),!
 ..
 ..I $$GET^%W1PRM("VPLOAD")="MAXHMK" D  Q
 ...W $$^%W1DICT("PAYMENT")
 ..
 ..W $$^%W1DICT("CARDLOADING")
 .
 .W "</span>",!
 .W "</div>",!
 ;
 I $$GET^%W1PRM("CB") D  Q
 .W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 .W "<span style=""text-align:center;font-size:"_$$^W3FSZ(22)_""">"
 .N LKH S LKH=$$GET^%W1PRM("LKH")
 .N LKHNAME S LKHNAME=$$LKH^W4L(LKH)
 .W LKH_" "_$$H2U^%L1FRM(LKHNAME),!
 .W " - ",$$^%W1DICT("RECEIPTPAYMENT")
 .W "</span>",!
 .W "</div>",!
 ;
 Q:HZM<1&'$$^W4ISPART(HZM)
 ;
 I $G(%ARG("FIRST")) D ^W4CBOLD(HZM)
 ;
 N W4PAYHD S W4PAYHD=""
 D HEAD(HZM)
 Q
 ;
SHOWRKV(RKV,PRM) ;
 N OU
 I $G(RKV)'="" S OU=$S($G(PRM)="H":$$H2U^%L1FRM(RKV),1:RKV)
 I $G(RKV)="" S OU="&nbsp;"
 Q "<span class=""hdordrkv"" "_$S($G(PRM)="E":"dir=""LTR""",1:"")_" >"_OU_"</span>"
 ;
HEAD(HZM) ;
 K @$$^W4TMPORD ; --- 12/02/17
 S NMB=$$NMB^W4HZMST(HZM)
 S MLZR=$$MKBL^W4HZMST(HZM)
 S MSD=$$GET^%W1PRM("MSD")
 ;
 S SOAD=$$SOAD^W4HZMST(HZM)
 S LKHN=$$LKHN^W4HZMST(HZM)
 S LKHN1=$$LKHN1^W4HZMST(HZM)
 S NAME=$$LKHNM^W4HZMST(HZM)
 S COMPANY=$$COMP^W4HZMST(HZM)
 S DATK=$$DATK^W4HZMST(HZM)
 S ZMANK=$$DATCB^W4HZMST(HZM)
 S HRAED=$$HRAED^W4HZMST(HZM)
 S HZMLAK=$$HZMLAK^W4HZMST(HZM)
 S MAZMIN=$$MAZMIN^W4HZMST(HZM)
 ;
 I 'DATK D ^W4IN S DATK=$ZD(P1DZ,"DD.MM.YY")
 I 'ZMANK S ZMANK=$ZD($H,"DD.MM.YY  24:60")
 ;
 S MLZR1="" I MLZR S MLZR1=$$^W4NAME(MLZR)
 ;
 S DAT=$$TRH^W4HZMST(HZM)
 S SHAA=$$SHAA^W4HZMST(HZM)
 S ADDRESS=$$KTVM^W4HZMST(HZM)
 S PELE=$$PELE^W4HZMST(HZM)
 ;
 S HB=$$NCAB^W4HZMST(HZM)
 ;
 D ^W4HD
 Q
 
 
 
 
 
 
 
