W3ASK ; [ 14.07.26 09:59 ] [ 07.07.26 04:34 ] [ 25.06.26 15:44 ] 
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$D(JB) S JB=$$^%W1SsID
 I $$^%L1FLAG("^flag(""ASK"")") Q
 D SETFLAG
 N (JB) D INIT
 S SHASK=0,SHER=0 ;;D ^W3ASKFDN
 ;
ASK S $ZT="ZG "_$ZL_":ER^W3ASK"
 I $G(^STLOOP("PC")) K ^flag("ASK") Q
 I $$^%L1FLAG("^flag(""ASK"")") Q
 D SETFLAG
 ;
 K @GL,@GL1
 S NOMTB=$O(^[$$^W3MAIN]TMPASKA(999999),-1)+1
 ;
 S SHASK=SHASK+1 I '(SHASK#3) H  ; -- NEW LOAD PROGRAMM
 ;
 D READITEMS
 ; 
 D READRSTG 
 ;
 D RESTSTATUS
 ;
 D READASKSND 
 ;
 D DOCMD
 ;
 D ^W3ASKFDN
 ;
 I $$^W3ASKGET<0 S SHER=SHER+1 H 20 G ASK ; --- GET ORDERSLIST --> GL (^TMPASK)
 ;
 S I=0
CYC S I=I+1 ;------ READ ORDERS WAS GETTING FROM SERVER
 I $G(^STLOOP("PC")) K ^flag("ASK") Q
 I '$D(@GL@(I)) G END
 S A=$G(^(I))
 I A[("<"_ListOrd) D READORDS G END
 G CYC
 ;
END D KILLTMP
 Q  ;;H 60 G ASK ; *** 03/09/23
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
 D PUT^%W1PRM("ELPOS",1)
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
 S RestStatus="RestStatus"
 S DlvSends="DlvSends"
 S Rest2MM="Rest2MMOrders"
 S SendedOrder="SendedOrder"
 S Items4Web="ItemsGlobals"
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
 ;
 ;
READORDS ; 
 S BGLO=I
 S ERR=$$GET(BGLO,Error,ListOrd)
 I ERR'="OK" S I=$$FINDEND(BGLO,ListOrd,"") Q
 ;
 S BGOI=BGLO
CYCORD S BGOI=$$FIND(BGOI,Order,ListOrd)
 I 'BGOI D  S I=$$FINDEND(BGOI,Order,ListOrd) Q
 .D SENDOK
 ;
 S ORDNMB=$$GET(BGOI,OrdId,Order) Q:'ORDNMB
 D ^W3ASKORD(ORDNMB,BGOI)
 ;
ENDORD S BGOI=$$FINDEND(BGOI,Order,ListOrd)
 G CYCORD
 Q
 ;
 ;
REST2REST
 S BGOI=I ;
CYC11 S BGOI=$$FIND(BGOI,SendedOrder,Rest2Rest)
 I 'BGOI S I=$$FINDEND(BGOI,SendedOrder,Rest2Rest) Q
 S A=$G(^(BGOI))
 S ORDNMB=$P($P(A,"<"_SendedOrder_">",2),"</"_SendedOrder_">")
 I ORDNMB,'$$^P1TFN D
 .S $P(^P1HZ2MSD(ORDNMB),"\",3)="OK"
 .N NUM S NUM=$P($G(^P1HZ2MSD(ORDNMB)),"\",2) Q:'NUM
 .I $D(^TXTFAX(NUM)) D
 ..M ^TXTFAXA(NUM)=^TXTFAX(NUM)
 ..K ^TXTFAX(NUM)
 ;
 I ORDNMB,$$^P1TFN,$D(^ZKUCI)>9 D
 .N OK S OK=0 ;
 .S INDZK="" F  S INDZK=$O(^ZKUCI(INDZK)) Q:INDZK=""  D  Q:OK
 ..S UCI=$P(^(INDZK),"\") Q:UCI=""
 ..N DAT S DAT=$P($G(^[UCI]P1HZ2MSD(ORDNMB)),"  ") I $$^%L1DC(DAT,3)'=+$H Q
 ..;
 ..N NUM S NUM=$P($G(^[UCI]P1HZ2MSD(ORDNMB)),"\",2) Q:'NUM
 ..I $D(^[UCI]TXTFAX(NUM)) D
 ...M ^[UCI]TXTFAXA(NUM)=^[UCI]TXTFAX(NUM)
 ...K ^[UCI]TXTFAX(NUM)
 ...S $P(^[UCI]P1HZ2MSD(ORDNMB),"\",3)="OK"
 ...S OK=1
 ;
 G CYC11
 Q
 ; 
 ;
REST2MM ; 
 S BGOI=I ;
CYC12 S BGOI=$$FIND(BGOI,SendedOrder,Rest2MM)
 I 'BGOI S I=$$FINDEND(BGOI,SendedOrder,Rest2MM) Q
 S A=$G(^(BGOI))
 ;
 S ORDNMB=$P($P(A,"<"_SendedOrder_">",2),"</"_SendedOrder_">")
 ;
 I ORDNMB D
 .N IND S IND=($H-3)_"00000"
 .F  S IND=$O(^P1SND2MA(IND)) Q:IND=""  I $G(^(IND))'="OK" D
 ..I $E(IND,11,20)=ORDNMB S ^(IND)="OK"
 G CYC12
 Q
 ;
 ;
ITEMS4WEB(GL) ;
 ;;N NOKILLGL S NOKILLGL=""
 D IT4WEB^W3ASKIT(GL)
 Q
 ;
READITEMS ; 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$G(@$$^W4PRM@("IT4WEB")) Q
 I '$G(@$$^W4PRM@("IT4WEB","MSD")) Q
 I '$G(@$$^W4PRM@("IT4WEB","MSDR")) Q
 ;
 S FILEINI=$$INDBI^W3ASKPTH
 S URLI=$$^W3ASKURL_"w3ansits.jsp"
 S PRM="MSD="_$G(@$$^W4PRM@("IT4WEB","MSD"))_"&MSDR="_$G(@$$^W4PRM@("IT4WEB","MSDR"))
 N FDB S FDB=""
 ;
 D SEND^W3ASKFD1(FILEINI,URLI,PRM,FDB) ; --> FILE
 ;
 ;;I $$EXIST^%L1ZOS(FILEINI) C FILEINI:(DELETE)
 ;;O FILEINI:(NEWVERSION:REWIND)
 ;;U FILEINI W "url="_URLI_PRM C FILEINI
 ;
 ;;N FILE S FILE=$$OU^W3ASKPTH
 ;;I $$^%L1ZOS(2,FILE)
 ;;ZSY "curl -s -m 25 -o "_FILE_" -K "_FILEINI
 ;;I $ZSY'=0 S @$$^W4GL("W4ITPROT")@(+$H,"W3ASK-READITEMS",$P($H,",",2))=$ZSY Q
 ;
 I '$$EXIST^%L1ZOS(FILE) D  Q
 .S @$$^W4GL("W4ITPROT")@(+$H,"W3ASK-READITEMS",$P($H,",",2))=$ZSY_"\NOT ANSWER" 
 ;
 D GL^W3ASK
 D READFILE^W3ASKGET(FILE,GL)
 ;
 I $D(@GL)<10 Q
 D ITEMS4WEB(GL)
 K @GL
 Q
 ;
 ; 
READRSTG ; 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$G(@$$^W4PRM@("IT4WEB")) Q
 I '$G(@$$^W4PRM@("IT4WEB","MSD")) Q
 I '$G(@$$^W4PRM@("IT4WEB","MSDR")) Q
 ;
 S FILEINI=$$INDBI^W3ASKPTH
 S URLI=$$^W3ASKURL_"w3rstgask.jsp"
 S PRM="MSD="_$G(@$$^W4PRM@("IT4WEB","MSD"))_"&MSDR="_$G(@$$^W4PRM@("IT4WEB","MSDR"))
 ;
 ;;I $$EXIST^%L1ZOS(FILEINI) C FILEINI:(DELETE)
 ;;O FILEINI:(NEWVERSION:REWIND)
 ;;U FILEINI W "url="_URLI_PRM C FILEINI
 ;;
 ;;N FILE S FILE=$$OU^W3ASKPTH
 ;;I $$^%L1ZOS(2,FILE)
 ;;N CMD S CMD="curl -s -m 25 -o "_FILE_" -K "_FILEINI
 ;;ZSY CMD
 ;
 N FDB S FDB=""
 D SEND^W3ASKFD1(FILEINI,URLI,PRM,FDB) ; --> FILE
 ;
 ;;S @$$^W4GL("W4RDRSTG")@(+$H,"W3ASK-READRSTG",$P($H,",",2),"CMD")=CMD
 I '$$EXIST^%L1ZOS(FILE) D
 .S @$$^W4GL("W4RDRSTG")@(+$H,"W3ASK-READRSTG",$P($H,",",2))=$ZSY_"\NOT ANSWER"
 ;
 D GL^W3ASK
 D READFILE^W3ASKGET(FILE,GL)
 N N I '$G(JB) S JB=1
 ;
 ;;M ^AA("W3ASK-READRSTG",GL)=@GL
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D 
 .S A=$G(^(N))
 .I A["<Date>" D 
 ..S DAT=$P(A,"<Date>",2)
 ..S DAT=$P(DAT,"</Date>")
 ..I DAT,DAT'["^" D ^W4RSTGSN(JB,DAT) H 3 D ^W4ZRSTG(JB,DAT,DAT,1) Q
 ..
 ..I DAT,DAT["^" J RSTGSND(JB,DAT)
 Q 
 ;
 ;
RESTSTATUS ; 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$G(@$$^W4PRM@("IT4WEB")) Q
 I '$G(@$$^W4PRM@("IT4WEB","MSD")) Q
 I '$G(@$$^W4PRM@("IT4WEB","MSDR")) Q
 ;
 S FILEINI=$$INDBI^W3ASKPTH
 S URLI=$$^W3ASKURL_"w3getstat.jsp"
 ;
 S MYMSD=$G(@$$^W4PRM@("IT4WEB","MSD"))
 S MYMSDR=$G(@$$^W4PRM@("IT4WEB","MSDR"))
 I MYMSD="" S MYMSD=$G(@$$^W4PRM@("WEB","MSD"))
 I MYMSDR="" S MYMSDR=$G(@$$^W4PRM@("WEB","MSDR"))
 I MYMSD=""!(MYMSDR="") Q
 ;
 S PRM="MSD="_MYMSD_"&MSDR="_MYMSDR
 S PRM=PRM_"&FDB="_$$^W4DZ
 ;
 ;;I $$EXIST^%L1ZOS(FILEINI) C FILEINI:(DELETE)
 ;;O FILEINI:(NEWVERSION:REWIND)
 ;;U FILEINI W "url="_URLI_PRM C FILEINI
 ;;
 N FILE S FILE=$$OU^W3ASKPTH
 ;
 ;;I $$^%L1ZOS(2,FILE)
 ;;ZSY "curl -s -m 25 -K "_FILEINI_" -o "_FILE
 ;;I $ZSY'=0 S @$$^W4GL("W4ITPROT")@(+$H,"W3ASK-READITEMS",$P($H,",",2))=$ZSY Q
 ;
 N FDB S FDB=""
 D SEND^W3ASKFD1(FILEINI,URLI,PRM,FDB) ; --> FILE
 ;
 D GL^W3ASK
 D READFILE^W3ASKGET(FILE,GL)
 ;
 S RestStatus="RestStatus"
 N A,A1,DT,TM,N,OKEND
 S DT=$$^W4DZ
 S TM=$ZD($H,"24:60")
 S OKEND=0
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D  Q:OKEND
 .S A=$G(^(N))
 .I A[("</"_RestStatus_">") S OKEND=1 Q
 .I A["<RestStatusData>" D
 ..S A1=$P(A,"<RestStatusData>",2)
 ..S A1=$P(A1,"</RestStatusData>")
 ..I $P(A1,"~")'=MYMSD Q
 ..S ^W4MSDSTA(DT,TM)=A1
 ;
 S OKEND=0
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D  Q:OKEND
 .S A=$G(^(N))
 .I A[("</DlvSends>") S OKEND=1 Q
 .I A["<DlvSendsData>" D
 ..S A1=$P(A,"<DlvSendsData>",2)
 ..S A1=$P(A1,"</DlvSendsData>")
 ..I $P(A1,"~")'=MYMSD Q
 ..S ^W4MSLSTA(DT,TM)=A1
 Q 
 ;
 ;
READASKSND ; 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$G(@$$^W4PRM@("IT4WEB")) Q
 I '$G(@$$^W4PRM@("IT4WEB","MSD")) Q
 I '$G(@$$^W4PRM@("IT4WEB","MSDR")) Q
 ;
 S FILEINI=$$INDBI^W3ASKPTH
 S URLI=$$^W3ASKURL_"w3netsndask.jsp"
 S PRM="MSD="_$G(@$$^W4PRM@("IT4WEB","MSD"))_"&MSDR="_$G(@$$^W4PRM@("IT4WEB","MSDR"))
 ;
 ;;I $$EXIST^%L1ZOS(FILEINI) C FILEINI:(DELETE)
 ;;O FILEINI:(NEWVERSION:REWIND)
 ;;U FILEINI W "url="_URLI_PRM C FILEINI
 ;
 N FILE S FILE=$$OU^W3ASKPTH
 ;;I $$^%L1ZOS(2,FILE)
 ;;N CMD S CMD="curl -s -m 25 -o "_FILE_" -K "_FILEINI
 ;;ZSY CMD
 ;;Q:$ZSY
 ;
 N FDB S FDB=""
 D SEND^W3ASKFD1(FILEINI,URLI,PRM,FDB) ; --> FILE
 ;
 D GL^W3ASK
 D READFILE^W3ASKGET(FILE,GL)
 N N I '$G(JB) S JB=1
 ;
 ;;M ^AA("W3ASK-NTSND",GL)=@GL
 ;;N NOAMER S NOAMER=0
 ;;I '$G(AMER) S NOAMER=1
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D 
 .S A=$G(^(N))
 .I A["<Date>" D 
 ..S DAT=$P(A,"<Date>",2)
 ..S DAT=$P(DAT,"</Date>")
 ..
 ..I DAT,DAT["^" D
 ...N D1,D2
 ...S D1=$$^%L1DC($P(DAT,"^",1),3)
 ...S D2=$$^%L1DC($P(DAT,"^",2),3)
 ...S AMER=$P(DAT,"^",3)
 ...I D2<D1 S D2=D1
 ...N DT F DT=D1:1:D2 D
 ....D SNDGAP^W4ZACT(DT) H 5 ;D ^W4GAPNET(JB,DT)
 ....;;I $G(AMER) D ^W4GAP(JB,DT)
 Q 
 ;
 ;
DOCMD ; 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$G(@$$^W4PRM@("IT4WEB")) Q
 I '$G(@$$^W4PRM@("IT4WEB","MSD")) Q
 I '$G(@$$^W4PRM@("IT4WEB","MSDR")) Q
 ;
 S FILEINI=$$INDBI^W3ASKPTH
 S URLI=$$^W3ASKURL_"w3docmd.jsp"
 ;
 S MYMSD=$G(@$$^W4PRM@("IT4WEB","MSD"))
 S MYMSDR=$G(@$$^W4PRM@("IT4WEB","MSDR"))
 I MYMSD="" S MYMSD=$G(@$$^W4PRM@("WEB","MSD"))
 I MYMSDR="" S MYMSDR=$G(@$$^W4PRM@("WEB","MSDR"))
 I MYMSD=""!(MYMSDR="") Q
 ;
 S PRM="MSD="_MYMSD_"&MSDR="_MYMSDR
 ;
 ;;I $$EXIST^%L1ZOS(FILEINI) C FILEINI:(DELETE)
 ;;O FILEINI:(NEWVERSION:REWIND)
 ;;U FILEINI W "url="_URLI_PRM C FILEINI
 ;;
 N FILE S FILE=$$OU^W3ASKPTH
 ;;I $$^%L1ZOS(2,FILE)
 ;;ZSY "curl -s -m 25 -K "_FILEINI_" -o "_FILE
 ;
 N FDB S FDB=""
 D SEND^W3ASKFD1(FILEINI,URLI,PRM,FDB) ; --> FILE
 ;
 D GL^W3ASK
 D READFILE^W3ASKGET(FILE,GL)
 ;
 S OKEND=0
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S A=$G(^(N))
 .I A["<DoCmd>" D
 ..S A1=$P(A,"<DoCmd>",2)
 ..S A1=$P(A1,"</DoCmd>")
 ..I A1="" Q
 ..S REST=$P(A1,"<>") I REST'=MYMSD Q
 ..S A1=$P(A1,"<>",2,200)
 ..I A1="" Q
 ..S ^W4DOCMD(+$H,$P($H,",",2))=A1
 ..X A1
 Q 
 ;
 ;
RSTGSND(JB,DAT)
 N D1,D2
 S D1=$$^%L1DC($P(DAT,"^",1),3)
 S D2=$$^%L1DC($P(DAT,"^",2),3)
 ;
 I D2<D1 D  Q
 .D ^W4RSTGSN(JB,D1) H 3 D ^W4ZRSTG(JB,D1,D1,1) Q
 ;
 N DT F DT=D1:1:D2 D
 .D ^W4RSTGSN(JB,DT) H 5 D ^W4ZRSTG(JB,DT,DT,1) H 5 Q
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
