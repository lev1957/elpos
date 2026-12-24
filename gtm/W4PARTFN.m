W4PARTFN ; [ 20.04.16 15:34 ] [ 
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S TOP=2,NG=0
 ;
 S NG=NG+1
 S MGROUP(NG)=$$^%W1DICT("PAY")
 S MGROUP(NG,"TO")="PayPartBill()"
 ;
 S NG=NG+1
 S MGROUP(NG)=$$^%W1DICT("PRINT")
 S MGROUP(NG,"TO")="PrintPartBill()"
 ;
 S NG=NG+1
 S MGROUP(NG)=$$^%W1DICT("DELETE")
 S MGROUP(NG,"TO")="DelPartBill()"
 ;
 S NG=NG+1
 S MGROUP(NG)=$$^%W1DICT("BACK")
 S MGROUP(NG,"TO")="Back()"
 ;
VW D ^W4SHEET("","","",TOP)
 Q
 
