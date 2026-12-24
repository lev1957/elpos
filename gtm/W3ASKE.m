W3ASKE ; [ 11.08.13 15:23 ] [ 31.10.12 15:08 ] [ 17.10.12 14:15 ]
 N (%ARG,%REM)
 S JB=$$^%W1SsID("W3ASKE")
 I $$^%L1FLAG("^flag(""ASK"")") Q
 D SETFLAG
 N  D INIT
 S SHASK=0,SHER=0 D ^W3ASKFDE
 ;
ASK S $ZT="ZG "_$ZL_":ER^W3ASKE"
 I $G(^STLOOP("PC")) K ^flag("ASK") Q
 I $$^%L1FLAG("^flag(""ASK"")") Q
 D SETFLAG
 ;
 K @GL,@GL1
 S NOMTB=$O(^[$$^W3MAIN]TMPASKA(999999),-1)+1
 ;
 S SHASK=SHASK+1 I '(SHASK#3) H
 D ^W3ASKFDE
 ;
 I $$^W3ASKGET<0 S SHER=SHER+1 H 60 G ASK ; --- GET ORDERSLIST --> GL (^TMPASK)
 ;
 S I=0
CYC S I=I+1 ;------ READ ORDERS WAS GETTING FROM SERVER
 I $G(^STLOOP("PC")) K ^flag("ASK") Q
 I '$D(@GL@(I)) G BG1
 S A=$G(^(I))
 ;
 I A[("<"_ListOrd) D
 .S BGLO=I
 .
 .S ERR=$$GET(BGLO,Error,ListOrd)
 .I ERR'="OK" S I=$$FINDEND(BGLO,ListOrd,"") Q
 .
 .S BGOI=BGLO
CYCORD .S BGOI=$$FIND(BGOI,Order,ListOrd)
 .I 'BGOI D  S I=$$FINDEND(BGOI,Order,ListOrd) Q
 ..D SENDOK
 .
 .S ORDNMB=$$GET(BGOI,OrdId,Order) Q:'ORDNMB
 .D ^W3ASKORD(ORDNMB,BGOI)
 .
ENDORD .S BGOI=$$FINDEND(BGOI,Order,ListOrd)
 .G CYCORD
 ;
 G CYC
 ;
BG1 S I=0
CYC1 S I=I+1 ;------ READ FEEDBACK ABOUT ORDERS REST2REST
 ;
 I '$D(@GL@(I)) G BG2
 S A=$G(^(I))
 ;
 I A[("<"_Rest2Rest) D
 .S BGOI=I ;
CYC11 .S BGOI=$$FIND(BGOI,SendedOrder,Rest2Rest)
 .I 'BGOI S I=$$FINDEND(BGOI,SendedOrder,Rest2Rest) Q
 .S A=$G(^(BGOI))
 .S ORDNMB=$P($P(A,"<"_SendedOrder_">",2),"</"_SendedOrder_">")
 .I ORDNMB D
 ..S $P(^P1HZ2MSD(ORDNMB),"\",3)="OK"
 ..N NUM S NUM=$P($G(^P1HZ2MSD(ORDNMB)),"\",2) Q:'NUM
 ..I $D(^TXTFAX(NUM)) D
 ...M ^TXTFAXA(NUM)=^TXTFAX(NUM)
 ...K ^TXTFAX(NUM)
 .
 .G CYC11
 G CYC1
 ;
BG2 S I=0
CYC2 S I=I+1 ;------ READ FEEDBACK ABOUT ORDERS REST2MM
 I '$D(@GL@(I)) G END
 S A=$G(^(I))
 ;
 I A[("<"_Rest2MM) D
 .S BGOI=I ;
CYC12 .S BGOI=$$FIND(BGOI,SendedOrder,Rest2MM)
 .I 'BGOI S I=$$FINDEND(BGOI,SendedOrder,Rest2MM) Q
 .S A=$G(^(BGOI))
 .;
 .S ORDNMB=$P($P(A,"<"_SendedOrder_">",2),"</"_SendedOrder_">")
 .;
 .I ORDNMB D
 ..N IND S IND=($H-3)_"00000"
 ..F  S IND=$O(^P1SND2MA(IND)) Q:IND=""  I $G(^(IND))'="OK" D
 ...I $E(IND,11,20)=ORDNMB S ^(IND)="OK"
 .G CYC12
 G CYC2
 ;
END D KILLTMP
 H 60 G ASK
 ;
 ;
KILLTMP ;
 K ^[$$^W3MAIN]TMPASK(MYDVN)
 Q
 ;
MYDVN ;
 S MYDVN=$$^%L3MYDVN
 Q
 ;
GET(I,EL,PARENT)
 Q $$GET^W3ASKORD($G(I),$G(EL),$G(PARENT))
 ;
FIND(I,EL,PARENT,PR) ;
 Q $$FIND^W3ASKORD($G(I),$G(EL),$G(PARENT),$G(PR))
 ;
FINDEND(I,EL,PARENT) ;
 Q $$FINDEND^W3ASKORD($G(I),$G(EL),$G(PARENT))
 ;
INIT ;
 D MYDVN
 D KILLTMP
 D INITTAG
 D GL,GL1
 Q
 ;
INITTAG ;
 S ListOrd="OrdersList"
 S Header="OrderHeader"
 S Order="Order"
 S OrdId="OrderNumber"
 S Content="OrderContent"
 S Error="Error"
 ;
 S Rest2Rest="Rest2RestOrders"
 S Rest2MM="Rest2MMOrders"
 S SendedOrder="SendedOrder"
 Q
 ;
GL S GL="^[$$^W3MAIN]TMPASK(MYDVN)" Q
GL1 S GL1="^[$$^W3MAIN]TMPASK1(MYDVN)" Q
 ;
SENDOK ;
 D ^W3ASKFDB
 Q
 ;
ER ;
 K ^flag("ASK")
 D SVER^%L1X
 ;H 20
 ;G ASK
 ;
SETFLAG ;
 I '$G(^flag("ASK")) S ^flag("ASK")=$J,^flag("ASK","TIME")=$H
 Q
