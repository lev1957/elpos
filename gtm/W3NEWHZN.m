W3NEWHZN(HZW) ; [ 08.12.26 09:45 ] [ 04.12.26 11:22 ] [ 24.11.26 18:20 ] 
 ; -- PARAMETERS : @$$^W4PRM@("WEB","MKBL") (99)
 ;                 @$$^W4PRM@("WEB","MSD") (1)
 ;                 @$$^W4PRM@("WEB","10BIS") (101010)
 ;                 @$$^W4PRM@("WEB","CPHON") (55000)
 ;
 N (HZW) N $ZT
 S JB=$$^%W1SsID("W3NEWHZN")
 S $ZT="ZG "_$ZL_":ER^W3NEWHZN"
 S W3ORD=$$^W4GL("W3ORD")_"(HZW)"
 ;
 S MAINMSD=$G(^[$$^W3MAIN]P1PRM("MAINMSD"))
 I MAINMSD D PUT^%W1PRM("MSD",MAINMSD,HZW) ; -------------- ZMANI !!!!!
 ; 
 I '$D(@W3ORD) Q -1
 I $D(@W3ORD)'=11 Q -2
 ;
 L @W3ORD:4 ; --- WAS 2 -- 07/06/22
 ;
 I $D(@$$^W4GL("W3ORDA")@(HZW)) L  Q -3
 ;
 I $P($G(@W3ORD),"~",30)["EMAIL:" Q -4  ; --- HUKAM BE KUPA LE MAIL
 ;
 I $G(@$$^W4PRM@("INTLOCK")) D
 .N LOCK S LOCK=$G(^|$$^W3MAIN|TMPLOCK)
 .F I=1:1:10 Q:'$G(^|$$^W3MAIN|TMPLOCK)  Q:$G(^|$$^W3MAIN|TMPLOCK)=$J  H 1
 .S ^|$$^W3MAIN|TMPLOCK=$J
 ;
 ;
 I $G(@W3ORD@("HZRSD")) D  D EX Q HZ
 .S HZ=$G(^("HZRSD"))
 .N ASM S ASM=$P($G(@W3ORD),"~",30)
 .I $L(ASM) S ASM="W"_HZW_":"_ASM
 .E  S ASM="W"_HZW
 .S $P(@$$^W4ORD@(HZ,"WEB"),";")=HZW
 .D SETEND(HZW,HZ)
 ;
 I '$G(@$$^W4PRM@("WEB","10BIS")),$G(@$$^W4PRM@("10BIS")) D
 .S @$$^W4PRM@("WEB","10BIS")=@$$^W4PRM@("10BIS")
 ;
 I '$G(@$$^W4PRM@("WEB","CIBUS")),$G(@$$^W4PRM@("CIBUS")) D
 .S @$$^W4PRM@("WEB","CIBUS")=@$$^W4PRM@("CIBUS")
 ;
 D ^W4IN
 S HZM="ycg",ER=0
 S %SCRN="P1HZ"
 I HZW<1 D EX Q "00000"
 ;
 D HZLINKW ; --- BDIKA EIZE HAZMANOT SHULMU
 D CHKSTRUCT
 ;
 N WB S WB=$$^W4MYDVN ;"HZW"_HZW
 D THZ^W4NEWHZ(JB)
 D PUT^%W1PRM("THZ",THZ)
 D PUT^%W1PRM("THZ1",THZ1)
 K @THZ,@THZ1
 ;
 N A,B,C,I S A=$G(@W3ORD)
 ;
 D CORLK
 ;
 I $P(A,"~",6)'?2N1":"2N.E,$P(A,"~",42)?1N.E,$P(A,"~",43)?1N.E D
 .S $P(A,"~",6)=$P(A,"~",42)_":"_$P(A,"~",43)
 ;
 I $P(A,"~",6)'?2N1":"2N.E,$P(A,"~",6)[":" D
 .N TM S TM=$P(A,"~",6)
 .S TM=$TR($J($P(TM,":"),2)," ",0)_":"_$TR($J($P(TM,":",2),2)," ",0)
 .S $P(A,"~",6)=TM
 ;
 D
 .N DATCB S DATCB=$P(A,"~",4)
 .N SHAACB S SHAACB=$P(DATCB,"  ",2)
 .N SECCB S SECCB=SHAACB*3600+($P(SHAACB,":",2)*60)
 .S DATCB=$P(DATCB," ")
 .S DTCB=$$^%L1DC(DATCB,3)
 .N TRH S TRH=$P(A,"~",5)
 .N TRHD S TRHD=$$^%L1DC(TRH,3)
 .N TM S TM=$P(A,"~",6)
 .
 .I TRHD=DTCB,SHAACB>10,TM<$$SHAAZ^W4PRM D
 ..I TM="00:00" D  Q
 ...N PLUS S PLUS=40
 ...N TAW S TAW=$$TAKEAWAY^W3HZMST(HZW)
 ...I $G(@$$^W4PRM@("ZAZA")) S PLUS=$S(TAW:30,1:45)
 ...;;S SECCB=$P($H,",",2)
 ...S TM=$$T^%L1TIME(SECCB+(PLUS*60))
 ...S $P(A,"~",6)=TM
 ...I TM="24:00" Q
 ...I $E(TM,1,2)>23 D
 ....S $E(TM,1,2)="00"
 ....S TRH=$$^%L1DC(TRHD+1,1)
 ....S $P(A,"~",5)=TRH
 ....S $P(A,"~",6)=TM
 ..
 ..S TRH=$$^%L1DC(TRHD+1,1)
 ..S $P(A,"~",5)=TRH
 ;
 S $P(A,"~",30)="W"_HZW
 ;
 D ^W4CRLK(HZW,$$^W4GL("W3ORD")) ; -- CREATE CUSTOMER IF NOT EXIST
 ;
 N MKR S MKR=$$MKR^W3MKR($P(A,"~",51))
 S @THZ@("MKRDLV")=MKR
 ;
 D  ; I MKR=10 D  ; -- TENBIS
 .N DATCB S DATCB=$P(A,"~",4)
 .N SHAACB S SHAACB=$P(DATCB,"  ",2)
 .S DATCB=$P(DATCB," ")
 .N DAT S DAT=$P(A,"~",5)
 .N SHAA S SHAA=$P(A,"~",6)
 .N CITY S CITY=$P(A,"~",31)
 .N TVAH S TVAH=$G(@$$^W4PRM@("TIMEHZ"))
 .I $P(A,"~",3)="TAKEAWAY"!(CITY="TAKEAWAY")!(CITY="TAW")!(CITY="") D
 ..S TVAH=$$THZTAW^W3TIME
 .S TVAH=TVAH*60
 .
 .I DAT=DATCB,DAT=$ZD($H,"DD.MM.YY"),SHAACB>10,SHAA*3600+($P(SHAA,":",2)*60)-$P($H,",",2)<TVAH D
 ..N SHAA0 S SHAA0=SHAA
 ..S SHAA=$$TM^W3TIME($H,CITY,1)
 ..I SHAA<SHAA0,SHAA<6 S DAT=$ZD($H+1,"DD.MM.YY")
 ..S $P(A,"~",5)=DAT
 ..S $P(A,"~",6)=SHAA
 ;
 I '$P(A,"~",18) D
 .S $P(A,"~",18)=$TR($J($G(@$$^W4PRM@("WEB","MKBL"),99),5)," ",0)
 .I $$SF^W4PRM,'MKR S $P(A,"~",18)="00099"
 .I $$HZMH2(HZW),$G(@$$^W4PRM@("MKBLHZ")) S $P(A,"~",18)=$TR($J($G(@$$^W4PRM@("MKBLHZ")),5)," ",0)
 ;
 S CODTS=$P(A,"~",21)
 ;
 I CODTS=5 S $P(A,"~",21)=8 ;  -- CIBUS
 ;
 I CODTS=15,$P(A,"~",17),'$P(A,"~",12) D
 .S $P(A,"~",12)=$P(A,"~",17)
 .S $P(A,"~",17)=""
 ;
 I CODTS="T" S $P(A,"~",21)=5 ;  --TLUSH
 ;
 I CODTS=6,$G(@$$^W4PRM@("WEB","CPHON")) D
 .S $P(A,"~",21)=4,$P(A,"~",27)=@$$^W4PRM@("WEB","CPHON")
 ;
 S TNBPAY=$P(A,"~",54)
 ;
 S CODTS=$TR(CODTS,5,8)
 I +CODTS=7,CODTS'["7;7" D
 .N TBIS S TBIS=$G(@$$^W4PRM@("WEB","10BIS"))
 .I TBIS="" S TBIS=$G(@$$^W4PRM@("10BIS"))
 .Q:'TBIS
 .S $P(A,"~",27)=TBIS
 .I 'TNBPAY,MKR=31!(MKR=30)!(MKR=98) S TNBPAY=$P(A,"~",11) ; -- PAIDIT
 .
 .I $P(CODTS,";",2),TNBPAY,TNBPAY<$P(A,"~",11) D
 ..S $P(A,"~",21)=$P(CODTS,";",2,20)
 .
 .I '$P(CODTS,";",2),TNBPAY,TNBPAY<$P(A,"~",11) D
 ..S $P(A,"~",21)=1
 .
 .N TBCARD S TBCARD=$P(A,"~",53)
 .
 .I TNBPAY,'TBCARD,CODTS'["7;5",CODTS'["7;8" D  ; -- 09/09/25 --> COMMENT
 ..S $P(A,"~",17)=TNBPAY
 ..S $P(A,"~",54)=""
 ..S TNBPAY=0
 .
 .S CODTS=$P(A,"~",21)
 ;
 I $G(TNBPAY) D
 .S @THZ@("TNBPAY")=$G(TNBPAY)
 ;
 I CODTS=11,$G(@$$^W4PRM@("WEB","CLRX")) D
 .S $P(A,"~",21)=4,$P(A,"~",27)=$G(@$$^W4PRM@("WEB","CLRX")) ; -- CELLARIX
 ;
 S TNBPAY=$P(A,"~",54)
 ;
 I +CODTS=14,$G(@$$^W4PRM@("WEB","BUYME")) D
 .S $P(A,"~",27)=@$$^W4PRM@("WEB","BUYME")
 .S BUYMEPAY=$P(A,"~",17)
 .I 'BUYMEPAY S BUYMEPAY=$P(A,"~",11)
 .S @THZ@("BUYMESUM")=BUYMEPAY
 ;
 I MKR=8 D  ; -- CIBUS
 .N CIB S CIB=$G(@$$^W4PRM@("WEB","CIBUS"))
 .I CIB="" S CIB=$G(@$$^W4PRM@("CIBUS"))
 .Q:'CIB
 .S $P(A,"~",21)=8,$P(A,"~",27)=CIB
 .S @THZ@("CIBINT")=1
 ;
 I $P(A,"~",68) D 
 .S @THZ@("CIBSUM")=$P(A,"~",68)
 ;
 I $P(A,"~",75) D  ; -- COORD
 .S @THZ@("COORD")=$TR($P(A,"~",75),";",",")
 ;
 I MKR=4!(MKR=1) D  ; SEF OH OR TAFN
 .S $P(A,"~",21)=4
 .D
 ..N LK,LKN S LK=$P(A,"~",27)
 ..I MKR=1 D  S $P(A,"~",27)=LKN Q
 ...I LK=6132120,$G(@$$^W4PRM@("WEB","CPHON")) S LKN=^("CPHON") Q
 ...I LK=1700701011,$G(@$$^W4PRM@("WEB","10BIS")) S LKN=^("10BIS") Q
 ...I LK=1700701130,$G(@$$^W4PRM@("WEB","CIBUS")) S LKN=^("CIBUS") Q
 ...S LKN=$G(@$$^W4PRM@("WEB","FOOD"))
 ..
 ..S $P(A,"~",27)=$G(@$$^W4PRM@("WEB","FOOD"))
 .
 .S @THZ@("FOODPAY")=$P(A,"~",11)
 ;
 I CODTS=12 D
 .I $G(@$$^W4PRM@("WEB","PAIDIT")) D
 ..S $P(A,"~",27)=$G(@$$^W4PRM@("WEB","PAIDIT"))
 .S $P(A,"~",21)=3
 .S $P(A,"~",51)=12
 ;
 I CODTS=13 D  ; -- MISHLOHA C-A
 .S $P(A,"~",21)=4,$P(A,"~",27)=$G(@$$^W4PRM@("WEB","MSH"))
 .S $P(A,"~",51)=12
 .N CRSUM S CRSUM=$$CRSUM(A)
 .I 'CRSUM,CRSUM'[";" S CRSUM=$P(A,"~",11)
 .S @THZ@("MSHPAY")=CRSUM
 ;
 S CODTSM=CODTS
 I CODTS[";" S CODTSM=";"_CODTS_";"
 ;
 I CODTS[";",CODTSM[";11;"!(CODTSM[";12;")!(CODTSM[";13;") D  ; -- MISHLOHA C-A
 .;;S $P(A,"~",21)=4,$P(A,"~",27)=$G(@$$^W4PRM@("WEB","MSH"))
 .S $P(A,"~",51)=12
 .N CRSUM S CRSUM=$$CRSUM(A)
 .I 'CRSUM,CRSUM'[";" S CRSUM=$P(A,"~",11)
 .S @THZ@("MSHPAYM")=CODTS_"~"_$P(A,"~",48)_"~"_CRSUM
 ;
 I $G(@$$^W4PRM@("WEB","CPHON")),$P(A,"~",27)=@$$^W4PRM@("WEB","CPHON") D
 .;;I $P(A,"~")'=$$NMBKSK^W4KIOSKO S @THZ@("MKRDLV")=55
 .S @THZ@("CPHPAY")=$S($P(A,"~",73):$P(A,"~",73),1:$P(A,"~",11))
 ;
 I $G(@$$^W4PRM@("WEB","WOLT")),$P(A,"~",27)=$G(@$$^W4PRM@("WEB","WOLT")) D
 .S @THZ@("MKRDLV")=18
 ;
 I $G(@THZ@("MKRDLV"))=18 S @THZ@("ASR")=$P(A,"~",11)
 ;
 I MKR D SHINUYSHAA
 ;
 I $L($P(A,"~",56)) D  ; EMAIL
 .S @THZ@("EMAIL")=$P(A,"~",56)
 I $L($P(A,"~",57)) D  ; MIKUD
 .S @THZ@("MIKUD")=$P(A,"~",57)
 I $L($P(A,"~",58)) D  ; FAX
 .S @THZ@("FAX")=$P(A,"~",58)
 I $L($P(A,"~",59)) D  ; TELB
 .S @THZ@("TELB")=$P(A,"~",59)
 ;
 I $L($P(A,"~",60)) D  ; EMAIL
 .N HZMLAK S HZMLAK=$P(A,"~",60)
 .S @THZ@("HZMLAK")=HZMLAK
 ;
 I $L($G(@W3ORD@("MKBN"))) D
 .S @THZ@("MKBN")=$G(@W3ORD@("MKBN"))
 ;
 S $P(A,"~",27)=$TR($P(A,"~",27),"-!","")
 I $P(A,"~",27)="" S $P(A,"~",27)=$P(A,"~",1)
 S AHHN=$P(A,"~",38)
 ;
 I $P(A,"~",3)["TAKEAWAY" S $P(A,"~",9)=""
 ;
 S DM=$P(A,"~",9)
 S HN=$P(A,"~",8)
 S TOTORD=$$TOTORD^W3HZMST(JB,"",W3ORD)
 ;
 I HN="",AHHN D
 .S HN=$J(TOTORD*AHHN*.01,2,2)_"="_AHHN_"%"
 .S $P(A,"~",8)=HN
 ;
 N TSHL0 S TSHL0=$P(A,"~",11)
 S TSHL=TOTORD+DM-HN
 ;
 I TSHL-TSHL0 D
 .N HN1 S HN1=TSHL-TSHL0
 .I HN1<1,HN1>-1 D
 ..S $P(A,"~",19)=$J($P(A,"~",19)+HN1,2,2)
 .E  S $P(A,"~",8)=$J($P(A,"~",8)+HN1,2,2)
 ;
 ;;D ^W4IGUL ; --- 10.06.20
 ;;
 ;;S $P(A,"~",11)=TSHL
 ;
 I $G(HNH2) S $P(A,"~",8)=$J($P(A,"~",8)+HNH2,2,2)
 S MAZMIN=""
 ;
 I $L($P(A,"~",47)) D
 .S MAZMIN=$TR($P(A,"~",2),"\","/")
 .S $P(A,"~",2)=$TR($P(A,"~",47),"\","/")
 ;
 I MKR=66,+CODTS=3!(+CODTS=4),$G(@$$^W4PRM@("WEB","HAAT")) D  ; -- HAAT
 .S $P(A,"~",48)=""
 .S $P(A,"~",21)=4
 .S $P(A,"~",27)=$G(@$$^W4PRM@("WEB","HAAT"))
 .S @THZ@("ASR")=$S($P(A,"~",62):$P(A,"~",62),$P(A,"~",17):$P(A,"~",17),1:$P(A,"~",11))
 .S $P(A,"~",17)=@THZ@("ASR")
 .S @THZ@("MKRDLV")=MKR
 .K @THZ@("CREDCARD")
 ;
 S A=$TR(A,"\","/")
 S @THZ=$TR($P(A,"~",1,30),"~","\")
 ;
 S @THZ@("TRIDCA")=$$TRIDCR(A)
 S @THZ@("TRIDMZ")=$$TRIDMZ(A)
 I $$STAGE^W4PRM,$$STAGE^W4PRM S @THZ@("STAGE")=$$STAGE(A)
 ;
 I $$STAGE(A)=1 D
 .N PAR,PAR1 S PAR=$$HZMH^W4PRM,PAR1="" Q:'PAR
 .S @THZ1@(1)=PAR_"\"_$$SHEM^W4P(PAR)
 .S @THZ@("TSHSTAGE")=$P(A,"~",11)
 ;
 I $P(A,"~",8) D
 .N HN S HN=$P(A,"~",8)
 .S @THZ@("CB","HNH1",1)=HN_"*"_$H_"*INTERNET*"_$$^W4MYDVN_"*INTERNET"
 ;
 ;;I $P(A,"~",35)?2N1":"2N S $P(@THZ@(HZM),"\",6)=$P(A,"~",35) ; - ZMAN MEUSHAR
 S B=""
 S $P(B,"\\",6)=$TR($P(A,"~",34),"\","/") ; HRA
 S IR=$TR($P(A,"~",31),"\","/") ; IR
 S MSDTO=""
 ;
 I $$MM^W4PRM D
 .I $G(@W3ORD@("MSDTO")) S MSDTO=^("MSDTO")
 .E  S MSDTO=$G(@W3ORD@("MSD"))-$G(@$$^W4PRM@("WEB","RESTSHIFT"))
 .S $P(B,"\\",3)=MSDTO
 ;
 S $P(B,"\\",4)=IR
 S $P(B,"\\",5)=MAZMIN
 S $P(B,"\\",7)=$TR($P(A,"~",32),"\","") ; PELE
 S @THZ@("HR2")=B
 ;
 I $L($P(A,"~",17)) D
 .S @THZ@("ASR")=$P(A,"~",17)
 ;
 I $P(A,"~",21)=4,'$P(A,"~",17) D  ; -- 26/03/24
 .N OST S OST=$P(A,"~",11)-$P(A,"~",12) Q:OST'>0
 .S @THZ@("ASR")=OST
 ;
 I $P(A,"~",70) D
 .S @THZ@("POOLED")=$P(A,"~",70)
 ;
 I $P(A,"~",71) D  ;OTH_QUIKY
 .S @THZ@("MYDISC")=$P(A,"~",71)
 ;
 S CIBCARD=""
 I $L($P(A,"~",46)) D
 .S CIBCARD=$$DESCR^W3ENCR(HZW,$P(A,"~",46))
 .S @THZ@("CIBCARD")=$TR(CIBCARD,"\","")
 ;
 S TNBCARD=""
 I $L($P(A,"~",53)) D
 .S TNBCARD=$$DESCR^W3ENCR(HZW,$P(A,"~",53))
 .S @THZ@("TNBCARD")=$TR(TNBCARD,"\","")
 ;
 I $L($$CRCARD(A)) D
 .N CVV,SUM,TRID S CVV=$$CRCVV(A),SUM=$$CRSUM(A)
 .S TRID=$$TRIDCR(A)
 .I 'CVV S CVV=""
 .S @THZ@("CREDCARD")=$$DESCR^W3ENCR(HZW,$$CRCARD(A))_"~"_$$CRMMYY(A)_"~"_$$DESCR^W3ENCR(HZW,$$CRTZ(A))_"~"_CVV_"~"_SUM_"~"_TRID
 .S $P(@THZ,"\",21)=3
 ;
 S I=+$O(@THZ1@(99999),-1)
 S (CD,CDT,CDTO,NM)=""
 ;
 N HRA S HRA=$$HRA^W3HZMST(JB,W3ORD)
 N CODHRA S CODHRA=$$CODHRA^W4PRM
 I $$SF^W4PRM,CODHRA,$L(HRA)>2 D
 .S I=I+1
 .S @THZ1(I)=CODHRA_"\\"_$$SHEM^W4P(CODHRA)_"\\\\\"_HRA_"\@@!"
 ;
 N HNPA S HNPA=0
 D SETHDADDS
 ;;D CHKCDADDS
 S PRA=0
 ;
 D OBR(HZW)
 ;
 I $$PAPJ^W4PRM,MKR=10 D BDKUR
 S PR14=0
 ;
 S N="" F  S N=$O(@W3ORD@(N)) Q:N=""  I $E(N)?1N D
 .S C=$G(^(N))
 .
 .I $P(C,"~")=0 D  Q
 ..I HNPA D SETHNP
 ..S PRA=0
 ..S I=I+1 K CDT
 ..S CD=$P(C,"~",2),NM=$$CLR($P(C,"~",3))
 ..S CD=$TR(CD,$C(9),"")
 ..S CD=$$SPA^%L1FRM(CD) ; --- 16.11.23
 ..Q:CD=""
 ..
 ..I $$PAPJ^W4PRM D
 ...N NM1 S NM1=$$SHEM^W4P(CD)
 ...I $$PZ14(NM1) S PR14=$G(PR14)+$P(C,"~",5)
 ..
 ..I $G(MSDTO),$$MM^W4PRM,CD'[">" S CD=MSDTO_">"_CD
 ..S MH=$P(C,"~",4),CM=$TR($P(C,"~",5),"\","/")
 ..S CMNT=$TR($P(C,"~",7),"\","/")
 ..;;I CMNT["[[" S CMNT=$$CLRDLM^%L1FRM(CMNT,"[[","]]")
 ..S TSF=0,SUM=MH*CM
 ..S N1=N F  S N1=$O(@W3ORD@(N1)) Q:N1=""  I N1 Q:$P($G(^(N1)),"~")=0  D
 ...S D=$G(^(N1)) Q:D=""
 ...N CMT S CMT=$$QNMH^W3HZMST(D)
 ...I CMT["*" S CMT=$P(CMT,"*",2)
 ...;;S TSF=TSF+($P(D,"~",4)*CM*CMT)
 ...S TSF=TSF+($P(D,"~",4)*CMT)
 ..N ATTN S ATTN="" I $$NL^W4PRTVW(CD) S ATTN="[! lerp]"
 ..E  I $G(@$$^W4GL("PRTEND")@(P1DZ,CD))?1N.N,$G(@$$^W4GL("PRTEND")@(P1DZ,CD))<CM S ATTN="[!xnbp]"
 ..S @THZ1@(I)=CD_"\\"_NM_"\"_MH_"\"_CM_"\"_TSF_"\"_(SUM+TSF)_"\"_CMNT_ATTN_"\"
 ..S HNPA=$P(C,"~",6)_"\"_(SUM+TSF)
 ..
 ..I $$STAGE($G(@W3ORD)) S $P(@THZ1@(I),"\",19)=$J(CM,3,3)
 .
 .
 .I $P(C,"~")=1 D  Q
 ..S CDT=$P(C,"~",2),NMT=$$CLR($P(C,"~",3)) Q:CDT=""  S CDTO=CDT
 ..S CDT=$TR(CDT,$C(9),"")
 ..S CDT=$$SPA^%L1FRM(CDT) ; --- 16.11.23
 ..
 ..I $E(CDT)="A" D  Q
 ...N NS,ENDA S NS=$E(CDT,2,20),ENDA=0
 ...S @THZ@("SETA",NS)=NMT
 ...S PRA="1^"_NS_"^"_NMT
 ..
 ..I $E(CDT)="H" D  Q
 ...S CMNT=$P($G(@THZ1@(I)),"\",8)
 ...S $P(@THZ1@(I),"\",8)=$S(CMNT="":NMT,1:CMNT_";"_NMT)
 ..
 ..I $$PAPJ^W4PRM D
 ...N NM1 S NM1=$$SHEM^W4P(CDT)
 ...I $$PZ14(NM1) S PR14=$G(PR14)+$P(C,"~",5)
 ..
 ..I $G(MSDTO),$$MM^W4PRM,CDT'[">" S CDT=MSDTO_">"_CDT
 ..
 ..S MHT=$P(C,"~",4),CMT=$P(C,"~",5)
 ..N DOP S DOP=$P(CMT,"|",2)
 ..N CM0 S CM0=$P($G(@THZ1@(I)),"\",5)
 ..;;I $$^W4MULTY,CM0,(CMT\CM0*CM0)'=CMT S CMT=CMT*CM0 
 ..N DOP S DOP=$P(CMT,"|",2)
 ..I CM0,(CMT\CM0*CM0)'=+CMT,CMT'["*" S CMT=CMT*CM0 
 ..I DOP'="",$P(CMT,"|",2)="" S $P(CMT,"|",2)=DOP 
 ..
 ..I CDT["-C",CDT?1N.E D  Q
 ...I $P($G(@$$^W4GL("W3ORD")@(HZW,N-1)),"~")=0 D  Q
 ....S CMNT=$P(@THZ1@(I),"\",8)
 ....S $P(@THZ1@(I),"\",8)=$S(CMNT="":NMT,1:CMNT_";"_NMT)
 ...S CMNT=$P($G(@THZ1@(I,$P(CDT,"-C"))),"\",4)
 ...S $P(@THZ1@(I,$P(CDT,"-C")),"\",4)=$S(CMNT="":NMT,1:CMNT_";"_NMT)
 ..
 ..I CMT["+" N CPZ S CPZ=$$CMTPZ(CMT) D  Q
 ...S @THZ1@(I,CDT)=NMT_"\"_MHT_"\"_CPZ
 ...;;S $P(@THZ1@(I,CDT),"\",7)=CPZ*MHT
 ..
 ..I CMT["*" S CMT=$P(CMT,"*")*$P(CMT,"*",2)
 ..N CMTO S CMTO=$P($G(@THZ1@(I,CDT)),"\",3)
 ..S @THZ1@(I,CDT)=NMT_"\"_MHT_"\"_(CMT+CMTO)_"\\"
 ..S $P(@THZ1@(I,CDT),"\",7)=N ; --- 10/10/18 LEV
 ..I PRA S $P(@THZ1@(I,CDT),"\",18)=$P(PRA,"^",2,20) ;;S PRA=0 ; *** 21/11/23
 ..;
 ..D
 ...N PAR S PAR=$P($G(@THZ1@(I)),"\") Q:'PAR  Q:'$$EZAT(PAR,CDT,I,N)&'$G(PRA)
 ...N LI S LI=$O(@THZ1@(I,CDT,9999),-1)+1
 ...S @THZ1@(I,CDT,LI)=CDT_"\"_NMT_"\"_CMT_"\\\\"_MHT
 ...N K,SK S K="",SK=0 F  S K=$O(@THZ1@(I,CDT,K)) Q:K=""  D
 ....I $P(^(K),"\")=CDT S SK=SK+CMT
 ...I SK S $P(@THZ1@(I,CDT),"\",3)=SK
 .
 .I $P(C,"~")=2 I $L($G(CDT)) D SET2(C,I,CDT)
 ;
 I $G(PR14),$H<67775 D
 .N SH S SH=$O(@THZ1@(99999),-1)+1
 .N CD S CD=2508
 .N NM S NM=$$SHEM^W4P(CD)
 .S @THZ1@(SH)=CD_"\\"_NM_"\0\1\\0\"
 ;
 I $G(PR14) D
 .N SH S SH=$O(@THZ1@(99999),-1)+1
 .N CD S CD=3395
 .N NM S NM=$$SHEM^W4P(CD)
 .S PR14=1 ; -- 17/11/26
 .S @THZ1@(SH)=CD_"\\"_NM_"\0\"_$G(PR14)_"\\0\"
 ;
 D SETHNP
 ;
 I $D(@$$^W4PRM@("WEB","PAR")) D CRFL
 ;
 S %L1SCREF("N")=1
 S %L1SCREF("S")=$G(@THZ)
 D GET^W4SCREF
 S %L1SCREF("N")=4
 S %L1SCREF("S")=$G(@THZ@("HR2"))
 D GET^W4SCREF
 ;
 S P1HZIMP="WEB" N %L3MYDVN S %L3MYDVN=WB
 ;
 I $G(CIBCARD) S @THZ@("CIBCARD")=$G(CIBCARD)
 I $G(TNBCARD) S @THZ@("TNBCARD")=$G(TNBCARD)
 I $G(@W3ORD@("SHUL")) S @THZ@("SHUL")=@W3ORD@("SHUL")
 ;
 L +@$$^W4GL("W3ORDA")@(HZW):2
 I $D(@$$^W4GL("W3ORDA")@(HZW)) K @THZ,@THZ1 D EX Q -3
 L -@$$^W4GL("W3ORDA")@(HZW)
 ;
 S %ARG("W3NEWHZN")=1
 ;
 D
 .N NOPRINT S NOPRINT=2
 .S HZM=$$ZAP^W4NEWHZ(HZW,HZM)
 ;
 I HZM>0,$$NEWINET^W4PRM D SETNEWINET(HZM)
 ;
 K @$$^W3TMPORD@(HZW)
 K @THZ,@THZ1
 I HZM<0 D EX Q HZM
 ;
 D PUT^%W1PRM("BGJ",HZM)
 ;
 I $$STAGE^W4PRM,$$STAGE^W4HZMST(HZM)=1 D
 .D ^W4HZM(HZM,HZW)
 ;
 I '$$^W4HZMH(HZM) D ^W4TSAUTO(HZM) D
 .I $D(@$$^W4ORD@(HZM,"PCAFTPAY")) Q
 .I '$$^W4HZAFTP(HZM) Q
 .I $$GETP^%W1PRM("BGJ")'=HZM Q
 .D ^W4HZM(HZM,HZW)
 ;
 D KILL^%W1PRM("BGJ")
 ;
 I $$^W4HZMH(HZM) S $P(@$$^W4ORD@(HZM,"WEB"),";")=HZW
 ;
 D SETEND(HZW,HZM)
 ;
END ;
 ;;D SETEND(HZW,HZM)
 D EX Q HZM
 ;
 ;
EX ;
 L  ;
 I $G(^|$$^W3MAIN|TMPLOCK)=$J S ^|$$^W3MAIN|TMPLOCK=0
 Q
 ;
PZ14(NM) ;
 I NM[14,NM["()" Q 1
 Q 0
 ;
CS(CS) ;
 I $$CSS(HZW)'=CS Q 0
 Q 1
 ;
CSH(A) N J F J=1:1:$L(A) S I=I+1,CSH=CSH+($A(A,J)*I)
 Q
 ;
CSS(HZW) N I,II S I=0,CSH=0
 F II=1:1:$L(@$$^W4GL("W3ORD")@(HZW))  D CSH(^(HZW))
 N N,N1
 S N="" F  S N=$O(@W3ORD@(N)) Q:N=""  I N'="CS" D CSH($G(^(N))) D
 .S N1="" F  S N1=$O(@W3ORD@(N,N1)) Q:N1=""  D CSH($G(^(N1)))
 Q CSH
 ;
EZAT(PAR,CDT,I,N) ;
 I $$^W4EZAT(PAR) Q 1
 I $D(@THZ1@(I,CDT))>9 Q 1
 N OK S OK=0
 N A,N1 S N1=N F  S N1=$O(@W3ORD@(N1)) Q:N1=""  I N1 D  Q:OK
 .S A=$G(^(N1)) Q:$P(A,"~")=0
 .I $P(A,"~")=2 S OK=1
 Q OK
 ;
CLR(TX) ;
 S TX=$TR($$SPA^%L1FRM(TX),"\","/")
 S TX=$TR(TX,$C(9)," ")
 S TX=$$RPL^%L1FRM(TX,$C(63,179),$C(39))
 S TX=$$RPL^%L1FRM(TX,$C(63,98,215),"g""y")
 Q TX
 ;
CMTPZ(CMT) ;
 N CMPZ,CMPZ1 S CMPZ="",CMPZ1=0
 I CMT Q CMT
 I 'CMT,CMT["+" D  Q CMT 
 .I $L(CMT)<3 S CMT=$L(CMT,"+")-1_"|"_CMT Q
 .I $L(CMT)<5 S CMT=$L(CMT,"+")-1_":"_CMT Q
 ;
 N J F J=1:1:4 D
 .I $E(CMT,J)="+" S CMPZ=CMPZ_"+\",CMPZ1=CMPZ1+1 Q
 .S CMPZ=CMPZ_"\"
 Q CMPZ_";"_CMPZ1
 ;
ER N $ZT S $ZT="" D SVER^%L1X
 Q -99
 ;
HZLINKW ;
 ; - CREATE FILES FOR SENDING TO SERVER
 ; --- ^HZLINKW - ORDER LIST WAS SENDED FROM SERVER
 ; --- ^HZLINKWI - ORDER LIST WAS SENDED FROM SERVER & NOT PAID
 ;
 D DEFHZLINK
 ;
 D ^W4IN
 N DT S DT=P1DZ-2
 N N
 F  S DT=$O(@$$^W4REF@(DT)) Q:DT=""  D
 .S N="" F  S N=$O(@$$^W4REF@(DT,N)) Q:N=""  D
 ..I $D(^HZLINKW(N)),$G(^(N))'["\*" D  ; -- WAS SENDED FROM SERVER & NOT PAID
 ...N HW S HW=$P($G(^(N)),"\") Q:HW=""
 ...N TSHL,SHULAM
 ...N A S A=$G(@$$^W4ORD@(N)) Q:A=""
 ...S TSHL=$$TSHL^W4HZMST(N)
 ...S SHULAM=$$SHUL^W4HZMST(N)+$$SHULA^W4HZMST(N) Q:'SHULAM&(TSHL>.5)
 ...S $P(@HZLINKW@(N),"\",3)=TSHL
 ...S $P(@HZLINKW@(N),"\",4)=SHULAM
 ...S @HZLINKWI@(HW)=N_"\"_$H_"\"_TSHL_"\"_SHULAM
 ;
 Q
 ;
SF(STAM) ;
 I $$SF^W4PRM Q 1
 Q 0
 ;
HZMH2(HZW)
 I '$G(@$$^W4PRM@("HZMH2")) Q 0
 N OK S OK=0
 N I F I=1:1 Q:'$D(@W3ORD@(I))  D
 .I $P($G(^(I)),"~",2)=@$$^W4PRM@("HZMH2") S OK=2
 N I F I=1:1 Q:'$D(@$$^W4GL("W3ORDA")@(HZW,I))  D
 .I $P($G(^(I)),"~",2)=@$$^W4PRM@("HZMH2") S OK=2
 Q OK
 ;
NMB2PELE ;
 S $P(A,"~",32)=$P(A,"~")
 Q
 ;
CRFL ;
 N WB S WB=$$^%L3MYDVN
 N CD S CD=$G(@$$^W4PRM@("WEB","PAR")) Q:CD=""
 N LAST S LAST=$O(@THZ1@(9999),-1)+1
 N ST S ST=CD_"\\"_$$SHEM^W4P(CD)_"\0\1\0\0\"_$$HRA^W4P(CD)
 ;W ST,!
 S @THZ1@(LAST)=ST
 Q
 ;
 ;
SETEND(HZW,HZ)
 D DEFHZLINK
 ;
 M @$$^W4GL("W3ORDA")@(HZW)=@$$^W4GL("W3ORD")@(HZW)
 K @$$^W4GL("W3ORD")@(HZW)
 ;
 S @HZLINK@(HZ)=HZW_"\\\"_$ZD($H,"DD/MM/YEAR 24:60")
 S @HZLINKW@(HZ)=HZW_"\"_$H
 S @HZLINKI@(HZW)=HZ_"\"_$H
 ;
 N TELBAAL S TELBAAL=$$SMS2BAAL^W4PRM
 I TELBAAL,'$D(@$$^W4ORD@(HZ,"SMS2BAAL")) D
 .N RES S RES=$$MMSMS^W4SMSSND(HZ,TELBAAL)
 .I RES="OK" S @$$^W4ORD@(HZ,"SMS2BAAL")=$H_"\"_TELBAAL
 ;
 I $$MM^W4PRM D
 .I $G(MSDTO),$$ARMFAX^W3R(MSDTO) Q
 .I $$TSHL^W4HZMST(HZ)<0 Q
 .D SEND^W4FAXHTM(HZ)
 .N II,FC Q:'$G(MSDTO)
 .I $$SNDY^W4PRM=1 D CR^WQDLV(HZ)
 .S FC=$$FAXCOPY^W3R(MSDTO) Q:'FC
 .F II=1:1:FC D
 ..D SENDTRY^W4FAXHTM(HZ,0)
 ..I $$ER^W4FAXHTM(HZ) D SENDTRY^W4FAXHTM(HZ,0) ; -- ERROR
 ..I $$ER^W4FAXHTM(HZ) D SENDTRY^W4FAXHTM(HZ,0) ; -- ERROR
 ;
 I $$ZAHI^W4PRM,$G(MKR)=21 D ZAHIRESP(A)
 Q
 ;
 ;
SET2(C,I0,CDT) ;
 N CDT2,NMT2,CMNT2,QNT2,MHT2
 S CDT2=$P(C,"~",2),NMT2=$$SPA^%L1FRM($P(C,"~",3))
 S CDT2=$TR(CDT2,$C(9),"")
 S CDT2=$$SPA^%L1FRM(CDT2) ; --- 16.11.23
 Q:CDT2=""  S CDTO2=CDT2
 I $E(CDT2)="A" Q
 S CDT=$P(CDT,"-")
 S CDT=$TR(CDT,$C(9),"")
 S CDT=$$SPA^%L1FRM(CDT)
 ;
 I $G(MSDTO),$$MM^W4PRM,CDT2'[">" S CDT2=MSDTO_">"_CDT2
 I $G(MSDTO),$$MM^W4PRM,CDT'[">" S CDT=MSDTO_">"_CDT
 ;
 S SH2=$O(@THZ1@(I0,CDT,9999),-1)+1
 ;
 I SH2=1 D
 .S STT2=CDT_"\"_$G(NMT)_"\"_$G(CMT)_"\\\\"_$G(MHT)
 .S @THZ1@(I0,CDT,SH2)=STT2
 .S SH2=SH2+1
 ;
 N THZ1 S THZ1=$$^W4THZ1
 ;
 I CDT2["-C" D  Q  ; -- HEARA LE TOSEFET
 .N SHL S SHL=SH2 Q:'SHL
 .N CMNT S CMNT=$P($G(@THZ1@(I0,CDT,SHL)),"\",6)
 .S $P(@THZ1@(I0,CDT,SHL),"\",6)=NMT2_$S('$L(CMNT):"",1:" "_CMNT)
 ;
 S MHT2=$P(C,"~",4),QNT2=$$SPA^%L1FRM($P(C,"~",5))
 I QNT2["*" S QNT2=$P(QNT2,"*")*$P(QNT2,"*",2)
 I 'QNT2 S QNT2=1
 ;
 S STT2="\\"_QNT2_"\"_CDT2_"\"_NMT2_"\\"_MHT2_"\"
 S @THZ1@(I0,CDT,SH2)=STT2
 Q
 ;
CORLK ;
 I $L($P(A,"~")) D
 .N LK S LK=$$NUM^%L1FRM($P(A,"~"))
 .I $L(LK)<4!($$SPA^%L1FRM($TR(LK,"-",""))?1"0"."0") S LK=1111111111
 .I '$$SF,$L(LK)>3,$$D^W4L(LK),$$MAZAV^W4L(LK) S $P(A,"~")=LK Q
 .I '$$SF,$L(LK)>3,$$D^W4L(LK),$$MAZAV^W4L(LK) S $P(A,"~")=LK Q
 .I $$SF,$L(LK)=7,$$D^W4L("03"_LK),$$MAZAV^W4L("03"_LK) S $P(A,"~")="03"_LK Q
 .I $$SF,$L($P(A,"~"))=7,$P(A,"~",31)="aia` lz" S $P(A,"~")="03"_$P(A,"~") Q
 .I $$SF,$L(LK)>3,$$D^W4L(LK),$$MAZAV^W4L(LK) S $P(A,"~")=LK Q
 .N PELE S PELE=$P(A,"~",32)
 .I $L(PELE)>3,'$$D^W4L(LK),$$D^W4L(PELE),$$MAZAV^W4L(PELE),'$$STAMTEL(PELE) D NMB2PELE S $P(A,"~")=PELE Q
 .S PELE=$TR(PELE,"-","")
 .I $L(PELE)>3,'$$D^W4L(LK),$$D^W4L(PELE),$$MAZAV^W4L(PELE),'$$STAMTEL(PELE) D NMB2PELE S $P(A,"~")=PELE Q
 .I $L(LK)=7,$$D^W4L("03"_LK),$$MAZAV^W4L("03"_LK) S $P(A,"~")="03"_LK Q
 .I $L(LK)=7,$$D^W4L("03-"_LK),$$MAZAV^W4L("03-"_LK) S $P(A,"~")="03-"_LK Q
 .I $L(LK)>7,$$D^W4L($E(LK,3,13)),$$MAZAV^W4L($E(LK,3,13)) S $P(A,"~")=$E(LK,3,13) Q
 .I $L(LK)>7,$$D^W4L($E(LK,4,13)),$$MAZAV^W4L($E(LK,4,13)) S $P(A,"~")=$E(LK,4,13) Q
 .N CODE S CODE=$P(A,"~",27)
 .I $L(CODE)>3,'$$D^W4L(LK),$$D^W4L(CODE),$$MAZAV^W4L(CODE),'$$STAMTEL(CODE) S $P(A,"~")=CODE Q
 .S CODE=$TR(CODE,"-!","")
 .I $L(CODE)>3,'$$D^W4L(LK),$$D^W4L(CODE),$$MAZAV^W4L(CODE),'$$STAMTEL(CODE) S $P(A,"~")=CODE Q
 .S $P(A,"~")=LK
 ;
 I $G(@$$^W4PRM@("WEB","DEFIS")) D
 .N LK S LK=$P(A,"~")
 .I $E(LK)="0",LK'["-" D
 ..I $E(LK,2)=5 S $P(A,"~")=$E(LK,1,3)_"-"_$E(LK,4,12) Q
 ..S $P(A,"~")=$E(LK,1,2)_"-"_$E(LK,3,12) Q
 Q
 ;
DEFHZLINK ;
 S HZLINK=$$^W4GL("HZLINK")
 S HZLINKI=$$^W4GL("HZLINKI")
 S HZLINKW=$$^W4GL("HZLINKW")
 S HZLINKWI=$$^W4GL("HZLINKWI")
 Q
 ;
SHINUYSHAA ; 
 N SHINUY S SHINUY=$G(@$$^W4PRM@("SHINUYSHAA",MKR)) 
 I SHINUY D  ; -- SO NET 
 .N SHAA S SHAA=$P(A,"~",6) 
 .N MIN S MIN=SHAA*60+$P(SHAA,":",2) 
 .S MIN=MIN-SHINUY I MIN<0 D 
 ..S MIN=MIN+(24*60) 
 ..N DAT S DAT=$$^%L1DC($$^%L1DC($P(A,"~",5),3)-1,1) 
 ..S $P(A,"~",5)=DAT 
 .S SHAA=$TR($J(MIN\60,2)," ",0)_":"_$TR($J(MIN#60,2)," ",0) 
 .S $P(A,"~",6)=SHAA 
 Q 
 ;
STAMTEL(TEL) ; 
 S TEL=$TR(TEL,"-","") 
 I TEL?1"0"."0"!(TEL?1"1"."1") Q 1 
 I TEL?.P Q 1 
 Q 0 
 ;
SETHNP ;
 S HNPA=$G(HNPA)
 N SUM S SUM=$P(HNPA,"\",2),HNPA=+HNPA Q:'SUM  Q:'HNPA
 S I=I+1 Q:I<2
 N HNP S HNP=$J(-SUM*HNPA*.01,2,2)
 S @THZ1@(I)=-HNPA_"%\\hixtl dgpd\"_HNP_"\1\\"_HNP
 Q
 ;
CRCARD(A) N CA S CA=$P(A,"~",48)
 S CA=$$RPL^%L1FRM(CA,"visa",2)
 Q CA
 ;
CRMMYY(A) Q $P(A,"~",49)
CRTZ(A) Q $P(A,"~",50)
CRCVV(A) Q $P(A,"~",61)
CRSUM(A) Q $P(A,"~",62)
 ;
TRIDCR(A) ;
 I '$$TRID^W4PRM,'$$STAGE^W4PRM Q ""
 N A1,A2 S A1=$P(A,"~",78)
 N SUGT S SUGT=$P(A,"~",21)
 N A2 S A2=""
 N J F J=1:1:$L(SUGT,";") D
 .I $P(SUGT,";",J)=3 S A2=A2_$P(A1,";",J)_";"
 Q $P(A2,";",1,$L(A2,";")-1)
 ;
TRIDMZ(A) ;
 I '$$TRID^W4PRM,'$$STAGE^W4PRM Q ""
 N A1,A2 S A1=$P(A,"~",78)
 N SUGT S SUGT=$P(A,"~",21)
 N A2 S A2=""
 N J F J=1:1:$L(SUGT,";") D
 .I $P(SUGT,";",J)=1 S A2=A2_$P(A1,";",J)_";"
 Q $P(A2,";",1,$L(A2,";")-1)
 ;
STAGE(A) Q $P(A,"~",79)
 ;
SETHDADDS ;
 N N,N1,C,ENDA,LV1,NS,NMS
 S N="" F  S N=$O(@W3ORD@(N)) Q:N=""  I $E(N)?1N D
 .S C=$G(^(N))
 .I $P(C,"~")=0 Q
 .I $P(C,"~")=1 D
 ..N CDT S CDT=$P(C,"~",2)
 ..S CDT=$TR(CDT,$C(9),"") Q:'CDT
 ..I CDT?1"A"1N.N D
 ...S NS=$E(CDT,2,20)
 ...S NMS=$P(C,"~",3)
 ...S ENDA=0
 ...S N1=N F  S N1=$O(@W3ORD@(N1)) Q:N1=""  Q:ENDA  D  S N=N1
 ....S C=$G(^(N1))
 ....N LVN S LVN=$P(C,"~")
 ....I LVN=0 S ENDA=1 Q
 ....N CDTN S CDTN=$P(C,"~",2) I $E(CDTN)="A" S ENDA=1 Q
 ....I LVN>1 Q
 ....S $P(@W3ORD@(N1),"~",7)=$$GETI^W4DEFMN(NS)_" "_$P(@W3ORD@(N1),"~",7)
 Q
 ;
CHKCDADDS ;
 N N,C,ADDS
 S N="" F  S N=$O(@W3ORD@(N)) Q:N=""  I $E(N)?1N D
 .S C=$G(^(N))
 .I $P(C,"~")=0 K ADDS Q
 .I $P(C,"~")=1 D
 ..N CDT S CDT=$P(C,"~",2) Q:CDT=""  Q:CDT["-"  Q:'CDT
 ..S CDT=$TR(CDT,$C(9),"") Q:'CDT
 ..N MHT S MHT=$P(C,"~",4)
 ..I CDT,$D(ADDS(CDT)),+MHT'=+ADDS(CDT) D  Q
 ...N J F J=1:1 Q:'$D(ADDS("0-"_CDT_"-"_J))
 ...S CDT="0-"_CDT_"-"_J
 ...S $P(@W3ORD@(N),"~",2)=CDT
 ..I CDT,'$D(ADDS(CDT)) S ADDS(CDT)=$P(C,"~",4) Q
 Q
 ;
SETNEWINET(HZM) ; 
 S FL=$$WEBL^W3MAIN_"newinetord"
 O FL:(REWIND:NEWVERSION:WRITE)
 U FL W HZM,!
 C FL
 Q
 ;
OBR(HZW) ; 
 N W3ORD0 S W3ORD0=$$^W4GL("W3ORD0")_"(HZW)"
 N W3ORD1 S W3ORD1=$$^W4GL("W3ORD1")_"(HZW)"
 K @W3ORD1
 K @W3ORD0 M @W3ORD0=@W3ORD
 N N,A,PRMVC S PRMVC=0
 ;
 S @W3ORD1=$$CLRSMB(@W3ORD)
 ;
 S N="" F  S N=$O(@W3ORD@(N)) Q:N=""  I $E(N)?1N D
 .S A=$G(@W3ORD@(N))
 .S A=$$CLRSMB(A) 
 .N LV S LV=$P(A,"~")
 .N CD S CD=$P(A,"~",2)
 .I $$PAPJ^W4PRM,LV=0 S PRMVC=0
 .I $$PAPJ^W4PRM,LV=0,CD=3053 S PRMVC=1
 .I $$PAPJ^W4PRM,LV=1,PRMVC,CD["A",PRMVC=1 Q
 .S @W3ORD1@(N)=A
 .I $$PAPJ^W4PRM,LV=1,PRMVC,CD'="",PRMVC=1 D
 ..N SUG S SUG=$$SUG^W4P(CD)
 ..I SUG=1!(SUG=2)!(SUG=5)!(SUG=12)!(SUG=13)!(SUG=24)!(SUG=44) Q
 ..S $P(@W3ORD1@(N),"~")=2 
 ;
 K @W3ORD M @W3ORD=@W3ORD1
 Q 
 ;
 ; 
CLRSMB(A) ; 
 N B,J,K,SMB
 S B="",K=0
 F J=1:1:$L(A) S SMB=$A(A,J) I SMB>31,SMB<127,SMB'=63 S B=B_$C(SMB)
 Q B 
 ;
 ;
CHKSTRUCT  ;
 N MST
 N N,A,A0,K S A0="",K=0
 S N="" F  S N=$O(@W3ORD@(N)) Q:N=""  I N D
 .S A=$G(^(N))
 .I $E($P(A0,"~",2))="A",$P(A,"~")=2 K MST(K) 
 .S K=K+1,MST(K)=A
 .S A0=A
 ; 
 S N="" F  S N=$O(@W3ORD@(N)) Q:N=""  I N K ^(N)
 S K="" F  S K=$O(MST(K)) Q:K=""  S @W3ORD@(K)=MST(K)
 Q
 ;
 ;
CLRCD(ST) ;
 S CD=$P(ST,"~",2)
 S CD=$TR(CD,$C(9),"")
 S CD=$$SPA^%L1FRM(CD)
 Q CD
 ;
BDKUR ; 
 N N,N1,C,D,E,CD,CDT,CDT2,END
 S N="" F  S N=$O(@W3ORD@(N)) Q:N=""  I $E(N)?1N D
 .S C=$G(^(N))
 .I $P(C,"~")=0,$P(C,"~",2)=3746 D
 ..K CDT
 ..S CD=$$CLRCD(C)
 ..S CD=$TR(CD,$C(9),"") Q:CD=""
 ..S END=0 
 ..S N1=N F  S N1=$O(@W3ORD@(N1)) Q:N1=""  I N1 Q:$P($G(^(N1)),"~")=0  D  Q:END
 ...S D=$G(^(N1)) Q:D=""
 ...I $P(D,"~")=1 D
 ....S CDT=$$CLRCD(D)
 ....Q:CDT=""  Q:CDT'?1N.N
 ....N END,BG S END=0,BG=0
 ....I $$PIZZA(CDT) D
 .....S N2=N1 F  S N2=$O(@W3ORD@(N2)) Q:N1=""  I N2 Q:$P($G(^(N2)),"~")=0  D  Q:END
 ......S E=$G(^(N2))
 ......S CDT2=$$CLRCD(E) Q:CDT2=""  Q:CDT2'?1N.N
 ......I BG,'$$SUGTSF(CDT2) S END=1 Q
 ......I $$SUGTSF(CDT2) D
 .......S $P(@W3ORD@(N2),"~")=2,BG=1
 .......N NM2 S NM2=$P(E,"~",3)
 .......N CDP S CDP=$P($G(@W3ORD@(N2-1)),"~",2)
 .......I CDP?1"A"1N.E K @W3ORD@(N2-1)
 .......N QNT S QNT=$P(@W3ORD@(N2),"~",5)
 .......I NM2["oini ivg",QNT'["+" D
 ........S QNT=QNT_"|-+"
 .......I NM2["l`ny ivg",QNT'["+" D
 ........S QNT=QNT_"|+-"
 .......I QNT'["+" S QNT=$S(QNT#2:QNT*2,1:QNT)_"|++"
 .......S $P(@W3ORD@(N2),"~",5)=QNT
 Q
 ;
PIZZA(CD) ;
 N NM S NM=$$SHEM^W4P(CD) ;
 I NM["()"!(NM["[]") Q 1 
 Q 0
 ;
SUGTSF(CDT) ;
 N SUG S SUG=$$SUG^W4P(CDT) 
 I SUG=7!(SUG=9)!(SUG=10)!(SUG=11)!(SUG=14) Q 1
 Q 0
 ;
ZAHIRESP(A) ;
 N URL,FLTO,RESP,Timeout,Type,Token 
 ;
 I $$ZAHI^W4PRM=1!($$ZAHI^W4PRM=3) D
 .S URL="https://tzahib.click-eat.co.il/damka/order-confirmed"
 .S Token="yajglbBabQvcGsYEDNxjnMSqfI2Q7zV4UC9uyxt6fz7NcUPo97mt2gLyu8BdSLp2"
 ;
 I $$ZAHI^W4PRM=2 D
 .S URL="https://tzahik.co.il/damka/order-confirmed"
 .S Token="u4nJhfMmujuFrupSYvCBEhngLriA6Pt19uEU68TGNADXPq28qXKClsUbM14IiEfA"
 ;
 S Timeout=45
 S Type="application/json"
 N ORD S ORD=$P($P(A,"~",60),"^")
 S FLTO="/tmp/tmpresp_"_+$H_"_"_$P($H,",",2)_"_"_$$^W4MYDVN_"_"_HZW_"_"_$G(HZ)
 C FLTO:(DELETE)
 O FLTO:(REWIND:NEWVERSION:WRITE)
 U FLTO
 W "{",!
 W """status"": ""ok"",",!
 W """order_number"": """_ORD_""",",!
 W """order_status"": ""ORDER_CONFIRMED"",",!
 W """status_id"": 4,",!
 W """already_confirmed"": false",!
 W "}",!
 ;;C FLTO:(DELETE) ; ***
 C FLTO 
 S RES=$$^W1CURL(URL,FLTO,.RESP,Timeout,Type,Token)
Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 





