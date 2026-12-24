W4MRKMAN(JB,DT1,DT2)  ; [ 18.12.18 06:38 ] [ 23.10.17 18:46 ] [ 22.10.17 11:48 ] 
 N (JB,%ARG,%REM,DT1,DT2)
 ;
 D GLP K @GLP
 ;
 D W("<table dir=""LTR"" align=""center"" >")
 ;
 D GETTOKEN
 ;
 I OKTKN'="true" D  G END
 .D W("<tr><td>Error Get Token Parameters - "_ERRTKN_"</td></tr>")
 .D W("</table>")
 ;
 S DT1=$$^%L1DC(DT1,3)
 S DT2=$$^%L1DC(DT2,3)
 S Z1=$$^W4GL("Z1")
 ;
 F DT=DT1:1:DT2 D
 .S DAT=$$DAT(DT)
 .S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM
 .K @$$^W4GL("W4MRKMAN")@(DT,"P")
 .D REP(DT)
 .D SEND(DT)
 ;
 D W("<tr><td>&nbsp;</td></tr>")
 D W("<tr><td style=""font-weight:bold"">Data sending completed</td></tr>")
 D W("<tr><td>&nbsp;</td></tr>")
 D W("</table>")
END ; 
 D PUT^%W1PRM("MRKMANEND",1)
 ;
 Q
 ;
 ;
REP(DT)
 D ^%L1TS
 D HEADER(DT) ; --> FLIN,BID,FS ( O FLIN U FLIN )
 D REPINFO(DT)
 D MENU
 D MOD
 D SALES(DT)
 D FOOTER()
 Q
 ;
 ;
MASOF(STAM) Q $G(@$$^W4PRM@("ASH","MASOF"))
 ;
FILENM(DT) ;
 Q "mrkfile"_$$DAT(DT)_"_"_$$MASOF_".txt"
 ;
HEADER(DT) ; --> FLIN,BID,FS : O FLIN U FLIN
 S FLIN="/tmp/"_$$FILENM(DT)
 C FLIN:(DELETE)
 O FLIN:(WRITE:NEWVERSION:REWIND)
 U FLIN
 W "{"
 Q
 ;
 ;
REPINFO(DT)
 S MASOF=$E($$MASOF,1,7)
 S Z1=$$^W4GL("Z1")
 S DAT=$$DAT(DT)
 S BNAME=$$HEB($$^%L1HEAD)
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM
 S TOTAL=$$SAH(DT)
 ;
 S FIRSTORD=$O(@$$^W4REF@(DT,""))
 D
 .I FIRSTORD="" S STARTDATE=$ZD($H,"YYYY-MM-DD")_"T06:00:00" Q
 .I $P($$DATCB^W4HZMST(FIRSTORD),"  ")'?2N1"."2N1"."2N S STARTDATE=$ZD($H,"YYYY-MM-DD")_"T06:00:00" Q
 .S STARTDATE=$$DATUICHZ(FIRSTORD)
 ;
 S FINDATE=STARTDATE
 N IND S IND=$O(@Z1@(DAT,999),-1)
 I IND,$D(@Z1@(DAT,IND)) D
 .N ZMAN S ZMAN=$G(^(IND))
 .;
 .S FINDATE=$$DATUIC($P(ZMAN,"\"),$E($P(ZMAN,"\",2),1,5))
 ;
 S STRIN="""Token"":"""_TOKEN_""","
 ;;--DIMA MAKE PROBLEMS  S STRIN=STRIN_"""BuyerGUID"":"""_MASOF_""","
 S STRIN=STRIN_"""UniqueID"":"""_DT_""","
 S STRIN=STRIN_"""FromDateUTC"":"""_STARTDATE_""","
 S STRIN=STRIN_"""ToDateUTC"":"""_FINDATE_""","
 S STRIN=STRIN_"""TotalPriceWithVAT"":"""_TOTAL_""","
 S STRIN=STRIN_"""TotalPriceWithoutVAT"":"""_$$NOVAT(TOTAL,DT)_""","
 W STRIN,!
 Q
 ;
 ;
SAH(DT) ;
 N DAT,SAH S SAH=0
 S DAT=$$DAT(DT) ;
 N NOM S NOM="" F  S NOM=$O(@Z1@(DAT,NOM)) Q:NOM=""  D
 .S SAH=SAH+$G(@Z1@(DAT,NOM,"F",1))+$G(@Z1@(DAT,NOM,"G",1))+$G(@Z1@(DAT,NOM,"V",1))+$G(@Z1@(DAT,NOM,"H",1))
 .I '$$^W4TIPPD(DT) S SAH=SAH-$G(@Z1@(DAT,NOM,"T",1))
 Q SAH
 ;
DATUICHZ(HZ) ;
 N DAT,DAT1,TM S DAT=$$DATCB^W4HZMST(HZ)
 N A S A=$G(@$$^W4ORD@(HZ))
 S DAT1=$P(DAT,"  "),TM=$P(DAT,"  ",2)
 I DAT1?.P S DAT1=$P(A,"\",29),TM=$P(A,"\",25)
 I DAT1?.P,FINDATE Q FINDATE
 I DAT1?.P,STARTDATE Q STARTDATE
 Q $$DATUIC(DAT1,TM)
 ;
DATUIC(DAT,TM)
 S DAT=$$^%L1DC(DAT,2)
 S DAT="20"_$E(DAT,1,2)_"-"_$E(DAT,3,4)_"-"_$E(DAT,5,6)
 Q DAT_"T"_$$TM(TM)
 ;
TM(TM)
 S TM=$TR($J($P(TM,":"),2)," ",0)_":"_$E($P(TM,":",2),1,2)_":00"
 Q TM
 ;
MENU ;
 N STRIN,ITMCOD,ITMNAME,ITMPRC,ITMGRP
 S STRIN="""Dishes"":["
 W STRIN
 S REC=0
 ;
 S ITMCOD="" F  S ITMCOD=$O(@$$^W4GL("PAR")@(ITMCOD)) Q:ITMCOD=""  D
 .S REC=REC+1
 .S ITMNAME=$$HEB($$SHEM(ITMCOD))
 .S ITMPRC=$$MH(ITMCOD)
 .S ITMGRP=$$HEB($$KVZ(ITMCOD))
 .S STRIN=$$JSONITEM(ITMCOD,ITMNAME,ITMPRC,ITMGRP)
 .I REC>1 W ",",!
 .W STRIN,!
 W "],",!
 Q
 ;
 ;
JSONITEM(ITMCOD,ITMNAME,ITMPRC,ITMGRP)
 N STRIN
 S STRIN="{"
 S STRIN=STRIN_"""Name"":"""_ITMNAME_""","
 S STRIN=STRIN_"""ID"":"""_ITMCOD_""","
 S STRIN=STRIN_"""PriceWithVAT"":"""_ITMPRC_""","
 S STRIN=STRIN_"""PriceWithoutVAT"":"""_$$NOVAT(ITMPRC,DT)_""","
 S STRIN=STRIN_"""Code"":"""_ITMCOD_""","
 S STRIN=STRIN_"""Category"":"""_ITMGRP_"""}"
 Q STRIN
 ;
 ;
SHEM(ITMCOD);
 Q $$SHEM^W4P(ITMCOD)
 ;
MH(ITMCOD);
 Q $$MH^W4P(ITMCOD)
 ;
KVZ(ITMCOD)
 Q $$SUG1^W4P(ITMCOD)
 ;
NOVAT(TOT,DT) ;
 N AHMAM,KMAM
 S AHMAM=$$MAMD^W4L(DT)
 Q $J(TOT*100/(100+AHMAM),2,2)
 ;
 ;
MOD ;
 Q
 N STRIN
 S STRIN="{"
  S STRIN=STRIN_"["
  S STRIN=STRIN_"]"
 S STRIN=STRIN_"}"
 W STRIN,!
 Q
 ;
FOOTER();
 W "}"
 C FLIN
 Q
 ;
 ;
SALES(DT);
 W """Transactions"":["
 S REC=0
 N HZ
 S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  I HZ D
 .D HZMITEMS(HZ)
 W "]"
 Q
 ;
 ;
HZMITEMS(HZM)
 N (JB,%ARG,HZM,REC,DT,STARTDATE,FINDATE)
 D ^%L1TS
 S SUM=0
 S DATST0=STARTDATE ;$$DATUICHZ(HZM)
 ;
 S I="" F  S I=$O(@$$^W4ORD@(HZM,I)) Q:I=""  I I D
 .S A=$G(^(I))
 .S CD=$P(A,"\") Q:'$L(CD)
 .I $$ISHNHP^W4HZMST(CD) S ITEMNAME=$$HEB("DISCOUNT TO ITEM "_CD),CD=-1 G C1
 .I CD'?1N.N S CD=0
 .S ITEMNAME=$$HEB($$ITEMNAME(A))
C1 .N QN,ITEMPRC
 .S QN=$$QN(A) S:'QN QN=1
 .S ITEMPRC=$$ITEMPRC(A)
 .I 'ITEMPRC,QN S ITEMPRC=$J(($$ITEMSUM(A)-$$ADDONPRC(A))/QN,2,2)
 .N ST S ST=$P($G(@$$^W4ORD@(HZM,"ST",I)),"\",2)
 .;;I ST?.P S DATST=DATST0
 .;;E  D
 ..N DT1,TM S DT1=DT
 ..S TM=$TR(ST," ","")
 ..I $TR(TM," ","")<6 S DT1=DT+1
 ..S DATST=$ZD(DT1,"YYYY-MM-DD")_"T"_$$TM(TM)
 .S DATST=DATST0
 .D BILLITEM(CD,ITEMNAME,QN,ITEMPRC,DATST)
 .
 .S SUM=SUM+(QN*ITEMPRC)
 .S N2="" F  S N2=$O(@$$^W4ORD@(HZM,I,N2)) Q:N2=""  I N2 D
 ..S B=$G(^(N2))
 ..I '$O(^(N2)) D  Q
 ...S CDT=N2,ITNMT=$$HEB($P(B,"\")),MHT=$P(B,"\",2),QNT=$P(B,"\",3)
 ...I QNT["*" S QNT=QNT*$P(QNT,"*",2)
 ...D BILLITEM(CDT,ITNMT,QNT,MHT,DATST)
 ..
 ..S N3="" F  S N3=$O(@$$^W4ORD@(HZM,I,N2,N3)) Q:N3=""  I N3 D
 ...S C=$G(^(N3))
 ...I $L($P(C,"\")) D  Q
 ....S CDT=$P(C,"\"),ITNMT=$$HEB($P(C,"\",2)),MHT=$P(C,"\",7),QNT=$P(C,"\",3)
 ....I QNT["*" S QNT=QNT*$P(QNT,"*",2)
 ....D BILLITEM(CDT,ITNMT,QNT,MHT,DATST)
 ...
 ...S CDT=$P(C,"\",4) Q:'$L(CDT)
 ...S ITNMT=$$HEB($P(C,"\",5)),MHT=$P(C,"\",7),QNT=$P(C,"\",3)
 ...I QNT["*" S QNT=QNT*$P(QNT,"*",2)
 ...D BILLITEM(CDT,ITNMT,QNT,MHT,DATST)
 ;
 N HNH S HNH=-$$HNH^W4HZMST(HZM)
 I HNH D BILLITEM("-2","BILL DISCOUNT","1",HNH,DATST0)
 ;
 N DMSH S DMSH=$$DMSH^W4HZMST(HZM)
 I DMSH D BILLITEM("-3","DLVFEE","1",DMSH,DATST0)
 Q
 ;
 ;
BILLITEM(CD,ITEMNAME,QNT,ITEMPRC,DATST);
 N (JB,DT,REC,CD,ITEMNAME,ITEMPRC,QNT,DATST,HZM,DATST0)
 I $G(DATST)'?1"20"2N1"-"2N1"-"2N1"T"2N1":"2N.E D
 .S @$$^W4GL("AA")@("W4MRKMAN",HZM,CD)=DATST
 .S DATST=DATST0
 D ^%L1TS
 S ITEMPRC=$J(ITEMPRC,2,2)
 S BILLITEM="""DishCode"":"""_CD_""""
 S BILLITEM=BILLITEM_",""DishID"":"""_CD_""""
 S BILLITEM=BILLITEM_",""DishName"":"""_ITEMNAME_""""
 S BILLITEM=BILLITEM_",""PriceTotalWithVAT"":"""_$J(ITEMPRC,2,2)_""""
 S BILLITEM=BILLITEM_",""PriceTotalWithoutVAT"":"""_$$NOVAT(ITEMPRC,DT)_""""
 S BILLITEM=BILLITEM_",""DateUTC"":"""_DATST_""""
 S BILLITEM=BILLITEM_",""Quantity"":"""_QNT_""""
 S BILLITEM="{"_BILLITEM_"}" ;;  --- {}=JSON OBJECT VAR:VALUE "," -SEPARATOR
 I REC'<1 S BILLITEM=","_BILLITEM
 ;
 N GL S GL=$$^W4GL("W4MRKMAN")_"("_DT_",""P"")"
 ;
 I $L(CD) D
 .S @GL@(CD,"Q")=$G(@GL@(CD,"Q"))+QNT
 .S @GL@(CD,"S")=$G(@GL@(CD,"S"))+(QNT*ITEMPRC)
 .I $G(HZM) D
 ..S @GL@(CD,"Q",HZM)=$G(@GL@(CD,"Q",HZM))+QNT
 ..S @GL@(CD,"S",HZM)=$G(@GL@(CD,"S",HZM))+(QNT*ITEMPRC)
 ;
 W BILLITEM,!
 S REC=REC+1
 Q
 ;
 ;
QN(A) ;
 Q $P(A,"\",5)
 ;
ADDONPRC(A)
 Q $J($P(A,"\",6),2,2)
 ;
ITEMPRC(A) ;
 Q $J($P(A,"\",4),2,2)
 ;
ITEMSUM(A) ;
 Q $J($P(A,"\",7),2,2)
 ;
ITEMNAME(A)
 N NM S NM=$P(A,"\",3)
 Q NM
 ;
HEB(ST)
 S ST=$$RPL^%L1FRM(ST,"""","\""")
 S ST=$$RPL^%L1FRM(ST,"["," ")
 S ST=$$RPL^%L1FRM(ST,"]"," ")
 S ST=$$RPL^%L1FRM(ST,"{"," ")
 S ST=$$RPL^%L1FRM(ST,"}"," ")
 S ST=$$RPL^%L1FRM(ST,","," ")
 S ST=$$INVH^%L1FRM(ST)
 S ST=$TR(ST,TS0,TS1)
 Q ST
 ;
DAT(DT) ;
 Q $ZD(DT,"YYMMDD")
 ;
GETTOKEN ;
 N FL S FL="/tmp/mrkman.prm"
 C FL:(DELETE)
 O FL:(WRITE) U FL
 W "{",!
  W """APIKey"":"""_$G(@$$^W4PRM@("MRKMAN","APIKEY"))_""",",!
  W """APIPassword"":"""_$G(@$$^W4PRM@("MRKMAN","APIPSW"))_"""",!
 W "}",!
 C FL
 ;
 N CMD,CON,A
 S HEADER="""Content-Type:application/json""" 
 S URL="https://api.marketman.co.il/v1/buyers/auth/GetToken"
 S CMD="curl -s -m 120 -H "_HEADER_" -d @"_FL_" "_URL
 S CON="MRKPRM"
 O CON:(COMMAND=CMD:READONLY)::"PIPE"
 U CON
 S (TOKEN,EXPDAT,OKTKN,ERRTKN)=""
 F  R A Q:$ZEOF  D
 .I A["Token" S TOKEN=$$GETVL(A,"""Token""")
 .I A["ExpireDate" S EXPDAT=$$GETVL(A,"""ExpireDate""")
 .I A["IsSuccess" S OKTKN=$$GETVL(A,"""IsSuccess""")
 .I A["ErrorMessage" S ERRTKN=$$GETVL(A,"""ErrorMessage""")
 C CON
 Q
 ;
 ;
GETVL(A,TX) ;
 S VL=$P($P(A,TX,2),",")
 S VL=$P(VL,"}")
 S VL=$P(VL,":",2)
 S VL=$$SPA^%L1FRM(VL)
 I $E(VL)="""" S VL=$E(VL,2,$L(VL)-1)
 Q VL
 ;
SEND(DT) ; 
 N CMD,CON,A
 S HEADER="""Content-Type:application/json"""
 S URL="https://api.marketman.co.il/v1/buyers/sales/SetSales"
 ;
 ZSY "iconv -c -f cp1255 -t utf-8 "_FLIN_" -o "_FLIN_"utf-8"
 S CMD="curl -s -m 120 -H "_HEADER_" -d @"_FLIN_"utf-8 "_URL
 S CON="MRKMAN"
 O CON:(COMMAND=CMD:READONLY)::"PIPE"
 U CON
 S (OKM,ERM)=""
 F  R A Q:$ZEOF  D
 .I A["IsSuccess" S OKM=$$GETVL(A,"""IsSuccess""")
 .I A["ErrorMessage" S ERM=$$GETVL(A,"""ErrorMessage""")
 C CON
 ;
 N IND
 S IND=$O(@$$^W4GL("W4MRKMAN")@(DT,99999),-1)+1
 S @$$^W4GL("W4MRKMAN")@(DT,IND)=OKM_"\"_ERM_"\"_$ZD($H,"DD.MM.YY  24:60")
 ;
 I OKM="true" D W("<tr><td>"_$ZD(DT,"DD.MM.YY")_" - OK</td></tr>")
 E  D W("<tr><td>"_$ZD(DT,"DD.MM.YY")_" - "_ERM_"</td></tr>")
 Q 
 ;
 ;
W(TX) ;
 D GLP
 N IND S IND=$O(@GLP@(999999),-1)+1 
 S @GLP@(IND)=TX
 Q
 ;
GETPRM ;
 N I
 F I="APIKEY","APIPSW" D
 .S @I=$G(@$$^W4PRM@("MRKMAN",I))
 Q
 ;
SAVE(PRM) ;
 D ^%W1GETPR(PRM)
 N VL,RES,I
 S RES=1
 F I="APIKEY","APIPSW" D  Q:RES'=1
 .S VL=$G(@I)
 .S @$$^W4PRM@("MRKMAN",I)=VL
 ;
 Q RES
 ;
GLP ;
 S GLP=$$^W4MAIN("TMPS111")
 Q
 ;
GETPROT(STAM) ;
 D GLP
 N ST S ST=""
 F I=1:1 Q:'$D(@GLP@(I))  D
 .S ST=ST_$G(^(I))
 Q ST
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
