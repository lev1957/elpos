W3SORD(RESTID) ; [ 04.07.13 04:43 ] [ 18.06.13 17:56 ] [ 22.04.13 22:38 ]
 N (%ARG,%REM,M,RESTID)
 D ^%L1TS
 ;
 I RESTID'=0 D GETMENU(RESTID)
 ;
 D GETORDS^W3SOFUNC(RESTID)
 ;
 D GL^W3SOCON
 D GLMENU
 S GLTMP="^[$$^W3MAIN]TMPSORD($J)"
 S GLHD="^[$$^W3MAIN]TMPSOHD($J)"
 I $G(SOER) W $G(SOER1),! G END
 ;
 S GL0=GL,PTR=" ",IDORD="",I=0
 ;
 K @GLTMP,@GLHD,PTRID
 F  S GL0=$Q(@GL0) Q:GL0=""  D
 .;W GL0,"=",$G(@GL0),!
 .S UR=$L(GL0,",")
 .F U=UR+1:1:11 K PTRID(U)
 .S GL00=$P(GL0,",",1,$L(GL0,",")-1)_")"
 .S PTR=$P($G(@GL00),",") S:PTR="" PTR=" "
 .S A=$G(@GL0)
 .I A["=" S PTRID(UR)=$P(A,"=")
 .
 .I UR=5 D
 ..I A["=" S A=$P(A,"=",2,200)
 ..S IDORD=$$GET(A,"id") Q:IDORD=""
 ..S @GLHD@(IDORD,"id-comment")=$$GET(A,"comment")
 ..S @GLHD@(IDORD,"id-status")=$$GET(A,"status")
 ..S @GLHD@(IDORD,"id-price")=$$GET(A,"price")
 ..S @GLHD@(IDORD,"id-rest")=$$GET(A,"restaurantId")
 .
 .I UR=6!(UR=7)!(UR=8),'$$ITEM(A) D GETRKV(IDORD,A,UR) S PTR=$P(A,",")
 .
 .I UR=7!(UR=10),$$ITEM(A) D  Q
 ..N MAIN S MAIN=0 I UR=7 S MAIN=1 K MAINQN
 ..I A["=" S A=$P(A,"=",2,200)
 ..S CD=$$GET(A,"itemId") Q:CD=""
 ..S CDR=$S($G(@GLMENU@(CD,"EXT")):^("EXT"),1:"0-"_CD)
 ..S NAME=$TR($G(@GLMENU@(CD)),"()","")
 ..S NAME=$TR(NAME,"\~*","/-X")
 ..S PRC=$$GET(A,"price")
 ..S CMNT=$$GET(A,"comment")
 ..S QN=$$GET(A,"count") I 'QN S QN=$S(MAIN:1,$G(MAINQN):MAINQN,1:1)
 ..I MAIN S MAINQN=QN
 ..S ST=$S(MAIN:"0",1:1)_"~"_CDR_"~"_NAME_"~"_$J(PRC*.01,2,2)_"~"_QN
 ..S $P(ST,"~",7)=CMNT
 ..I IDORD S I=I+1,@GLTMP@(IDORD,I)=ST
 .
 D ZAP
 ;
 I $D(@GL@(1,1,1))>9 D
 .N GLA S GLA="^[$$^W3MAIN]W3SOA(+$H,"
 .N COUNT S COUNT=$O(^[$$^W3MAIN]W3SOA(+$H,99999),-1)+1
 .S GLA=GLA_COUNT_")"
 .M @GLA=@GL
 .M ^[$$^W3MAIN]W3SOM(RESTID,+$H,COUNT)=@GLMENU
 ;
END K @GL,@GLTMP,@GLMENU,@GLHD
 Q
 ;
 ;
GETRKV(PTR,A,UR) ;
 N T S T=""
 I A["=" S T=$$CLRQ($P(A,"=")),A=$P(A,"=",2,40)
 I T="",$G(PTRID(UR))'="" S T=$$CLRQ(PTRID(UR))
 S A=$$CLRZPT(A)
 N J F J=1:1:$L(A,",") D
 .S COUPLE=$P(A,",",J) Q:COUPLE=""  Q:COUPLE'[":"
 .S IND=$P(COUPLE,":") Q:IND=""
 .S IND=$$CLRQ(IND)
 .S PTR=$$CLRQ(PTR)
 .S:PTR="" PTR=" " Q:IND=""
 .S CONT=$P(COUPLE,":",2)
 .S CONT=$$FUNC^%UCASE(CONT)
 .S CONT=$$CLRQ(CONT)
 .I T'="" S IND=T_"="_IND
 .I $D(@GLHD@(PTR,IND)) D
 ..N J1 F J1=1:1 Q:'$D(@GLHD@(PTR,$P(IND,"-")_"-"_J1))
 ..S IND=$P(IND,"-")_"-"_J1
 .S @GLHD@(PTR,IND)=CONT
 Q
 ;
GET(A,RKV) ;
 N COUPLE,IND,CONT,OK,BG S OK=0
 S A=$$CLRZPT(A)
 N J,J1 F J=1:1:$L(A,",") D  Q:OK
 .S COUPLE=$P(A,",",J) Q:COUPLE=""  Q:COUPLE'[":"
 .S IND=$P(COUPLE,":") Q:IND=""
 .S BG=$F(A,IND)
 .S IND=$$CLRQ(IND)
 .Q:IND=""
 .I IND=RKV S OK=1 S CONT=$P(COUPLE,":",2)
 I OK Q $$CLRQ($$FUNC^%UCASE(CONT))
 Q ""
 ;
ITEM(A) ;
 I $TR($P($P(A,","),":"),"""","")["itemId" Q 1
 Q 0
 ;
CLRQ(TXT) ;
 S:$E(TXT)="""" TXT=$TR(TXT,"""","")
 I TXT[$C(215) S TXT=$$W2L(TXT)
 S TXT=$TR(TXT,"\~*","/-X")
 Q TXT
 ;
W2L(TXT) ;
 N OU S OU=""
 N J S J=0
W2LC ;
 S J=J+1 I J>$L(TXT) G W2LCE
 I $A(TXT,J)=215 S OU=OU_$C($A(TXT,J+1)-48),J=J+1 G W2LC
 S OU=OU_$E(TXT,J) G W2LC
W2LCE
 Q $$^%W1H2U(OU)
 ;
 ;
ZAP ;
 N ORD,I,JB
 S ORD="" F  S ORD=$O(@GLHD@(ORD)) Q:ORD=""  D
 .S JB=$$^%W1SsID("TMPSO")
 .K ^[$$^W3MAIN]TMPORD(JB) S I=0
 .N N S N="" F  S N=$O(@GLTMP@(ORD,N)) Q:N=""  D
 ..S I=I+1 M ^[$$^W3MAIN]TMPORD(JB,I)=@GLTMP@(ORD,N)
 .K @GLTMP@(ORD)
 .D ZAPHD(ORD) K @GLHD@(ORD)
 .W "ORD:"_ORD_" OK="_OK,!
 Q
 ;
ZAPHD(ORD) ;
 N (JB,%ARG,ORD,GLHD,OK,RESTID) S OK=0
 S REST=$G(@GLHD@(ORD,"id-rest")) Q:REST=""
 S REST=$$FUNC^%LCASE(REST)
 ;
 I RESTID'=0 Q:REST'=RESTID
 I RESTID=0 D GETMENU(REST)
 ;
 S MSD=^[$$^W3MAIN]W3SOR2M(REST) Q:MSD=""
 S ^[$$^W3MAIN]TMPORD(JB,"MSD")=MSD
 S CITY=$G(@GLHD@(ORD,"address=city"))
 S DLVMETHOD=$G(@GLHD@(ORD,"delivery=type"))
 S NAME=$G(@GLHD@(ORD,"contact=lastName"))_" "_$G(@GLHD@(ORD,"contact=firstName"))
 S PHONE01=$G(@GLHD@(ORD,"contact=phone"))
 S PHONE01=$$RPL^%L1FRM(PHONE01,"+972",0)
 S PHONE02=""
 S CODE=$S(PHONE01:PHONE01,1:1111111)
 D PUT^%W1PRM("CODE",CODE)
 S ZMANK=$ZD($H,"DD.MM.YY  24:60")
 S ASM=ORD
 ;
 S DMSH=$G(@GLHD@(ORD,"delivery=charge"))*.01
 S HNH=-$G(@GLHD@(ORD,"charges=amount"))*.01
 S AHUZ="" ;;-$G(@GLHD@(ORD,"charges=amountRule"))*.01
 S TOTIME=""
 D
 .S DAT=$ZD($H,"DD.MM.YY"),SHAA=""
 .I TOTIME?.E2N1"/"2N1"/"4N1" "2N1":"2N1":"2N.E D  Q
 ..S DAT=$P(TOTIME," ")
 ..S DAT=$E(DAT,1,2)_"."_$E(DAT,4,5)_"."_$E(DAT,9,10)
 ..S SHAA=$P($P(TOTIME," ",2),":",1,2)
 .I TOTIME?.E2N1":"2N1":"2N.E D
 ..S DAT=$ZD($H,"DD.MM.YY")
 ..S SHAA=$P(TOTIME,":",1,2)
 ;
 I DAT=$ZD($H,"DD.MM.YY"),SHAA*3600+($P(SHAA,":",2)*60)-$P($H,",",2)<1800,DLVMETHOD'="TAKEOUT" D
 .S SHAA=$$TM^W3TIME($H,CITY)
 ;
 S TOPAY=0
 S TOPAY=$G(@GLHD@(ORD,"id-price"))
 ;
 I TOPAY D
 .D PUT^W3HZMST(JB,"TSHL",$G(TOPAY))
 ;
 D PUT^W3HZMST(JB,"NAME",NAME)
 D PUT^W3HZMST(JB,"NMB",CODE)
 D PUT^W3HZMST(JB,"CODE",CODE)
 D PUT^W3HZMST(JB,"PELE",PHONE01)
 D PUT^W3HZMST(JB,"DAT",DAT)
 D PUT^W3HZMST(JB,"SHAA",SHAA)
 D PUT^W3HZMST(JB,"DATCB",ZMANK)
 D PUT^W3HZMST(JB,"HZMLAK",ASM)
 D PUT^W3HZMST(JB,"MKR","15") ; SOI
 D PUT^W3HZMST(JB,"DMSH",$G(DMSH))
 D PUT^W3HZMST(JB,"HNH",$G(HNH))
 D PUT^W3HZMST(JB,"AHUZ",$G(AHUZ))
 ;
 S HOME=$G(@GLHD@(ORD,"address=number"))
 S STREET=$G(@GLHD@(ORD,"address=street"))
 I DLVMETHOD="TAKEOUT" S STREET="TAKEAWAY"
 S COMMENT=$G(@GLHD@(ORD,"address=comment"))
 S CMHD=$G(@GLHD@(ORD,"id-comment"))
 S FLAT=$G(@GLHD@(ORD,"address=apt"))
 S COMP=""
 S ENTRANCE=$G(@GLHD@(ORD,"address=entrance"))
 S FLOOR=$G(@GLHD@(ORD,"address=floor"))
 ;
 D PUT^W3HZMST(JB,"CITY",CITY)
 D PUT^W3HZMST(JB,"STREET",STREET)
 D PUT^W3HZMST(JB,"COMMENT",COMMENT)
 D PUT^W3HZMST(JB,"HOME",HOME)
 D PUT^W3HZMST(JB,"FLAT",FLAT)
 D PUT^W3HZMST(JB,"FLOOR",FLOOR)
 D PUT^W3HZMST(JB,"ENTRANCE",ENTRANCE)
 D PUT^W3HZMST(JB,"COMP",COMP)
 D PUT^W3HZMST(JB,"CMHD",ASM_":SO "_CMHD)
 ;
 S PYTYPE(0)=$G(@GLHD@(ORD,"payments=type"))
 S AMOUNT(0)=$G(@GLHD@(ORD,"payments=amount"))*.01
 S CARD(0)=$G(@GLHD@(ORD,"card=number"))
 S CVV(0)=$G(@GLHD@(ORD,"card=csc"))
 S MM(0)=$G(@GLHD@(ORD,"card=expireMonth"))
 S YY(0)=$G(@GLHD@(ORD,"card=expireYear"))
 S TZ(0)=$G(@GLHD@(ORD,"card=holderId"))
 ;
 S EJ=0,CASH=0
 I PYTYPE(0)="CASH",AMOUNT(0) S CASH=1
 F J=1:1:10 D  Q:EJ
 .S PYTYPE(J)=$G(@GLHD@(ORD,"payments=type-"_J))
 .I PYTYPE(J)="CASH" S CASH=1
 .I PYTYPE(J)="" S EJ=1 K PYTYPE(J) Q
 .S CARD(J)=$G(@GLHD@(ORD,"card=number-"_J))
 .S CVV(J)=$G(@GLHD@(ORD,"card=csc-"_J))
 .S AMOUNT(J)=$G(@GLHD@(ORD,"payments=amount-"_J))*.01
 .S MM(J)=$G(@GLHD@(ORD,"card=expireMonth-"_J))
 .S YY(J)=$G(@GLHD@(ORD,"card=expireYear-"_J))
 .S TZ(J)=$G(@GLHD@(ORD,"card=holderId-"_J))
 ;
 S CI=0,CREDCARD="",CREDSUM="",CREDMMYY="",CREDTZ="",CREDCVV=""
 F J=0:1 Q:'$D(PYTYPE(J))  D
 .I PYTYPE(J)="CREDIT" D
 ..S CI=CI+1
 ..S CREDCARD=CREDCARD_$$^W3ENCR(JB_";"_$G(CARD(J)))_"^"
 ..S CREDSUM=CREDSUM_$G(AMOUNT(J))_";"
 ..S CREDMMYY=CREDMMYY_$TR($J($G(MM(J)),2)," ",0)_$E($G(YY(J)),3,4)_";"
 ..S CREDTZ=CREDTZ_$$^W3ENCR(JB_";"_$G(TZ(J)))_"^"
 ..S CREDCVV=CREDCVV_$G(CVV(J))_";"
 ;
 I CREDSUM D
 .D PUT^W3HZMST(JB,"CREDCARD",$E(CREDCARD,1,$L(CREDCARD)-1))
 .D PUT^W3HZMST(JB,"CREDSUM",$E(CREDSUM,1,$L(CREDSUM)-1))
 .D PUT^W3HZMST(JB,"CREDMMYY",$E(CREDMMYY,1,$L(CREDMMYY)-1))
 .D PUT^W3HZMST(JB,"CREDTZ",$E(CREDTZ,1,$L(CREDTZ)-1))
 .D PUT^W3HZMST(JB,"CREDCVV2",$E(CREDCVV,1,$L(CREDCVV)-1))
 ;
 N CODTS S CODTS=$S(CASH:1,1:3)
 D PUT^W3HZMST(JB,"CODTS",CODTS)
 ;
 ;
 I $D(^[$$^W3MAIN]W3SO(REST,ORD)) K ^[$$^W3MAIN]TMPORD(JB) G EZ
 ;
 D NEWHZ
 S ^[$$^W3MAIN]W3SO(REST,ORD)=$H
 I $G(OK)=1 D SENDOK(REST,ORD)
EZ Q
 ;
SENDOK(REST,ORD) ;
 D CHORDSTA^W3SOFUNC(REST,ORD,"accepted")
 Q
 ;
NEWHZ ;
 D TERM^W3ORDVW ; -- OK=1
 K ^[$$^W3MAIN]TMPORD(JB)
 Q
 ;
CLRZPT(A) ;
 N J,QU
 S A=$$CLRKV(A)
 S J=0,QU=0
CLRZPTC
 S J=J+1 I J>$L(A) G CLRZPTE
 I $E(A,J)="""" S QU='QU G CLRZPTC
 I $E(A,J)=",",QU S $E(A,J)=" " G CLRZPTC
 I $E(A,J)=":",QU S $E(A,J)="-" G CLRZPTC
 G CLRZPTC
CLRZPTE Q A
 ;
CLRKV(A) ;
 N J
 F J=1:1:$L(A) D
 .I $E(A,J)="""",$E(A,J-1)="\" S $E(A,J-1)="'" S $E(A,J)="'"
 Q A
 ;
GETMENU(REST) ;
 D ^W3SOMENU(REST)
 D GLMENU
 ;
 I $D(@GLMENU)<10 D
 .N LASTD,LASTIND S (LASTD,LASTIND)=""
LAST .S LASTD=$O(^[$$^W3MAIN]W3SOM(REST,LASTD),-1) Q:LASTD=""
 .S LASTIND=$O(^[$$^W3MAIN]W3SOM(REST,LASTD,LASTIND),-1) Q:LASTIND=""
 .I $D(^[$$^W3MAIN]W3SOM(REST,LASTD,LASTIND))<10 G LAST
 .M @GLMENU=^[$$^W3MAIN]W3SOM(REST,LASTD,LASTIND)
 ;
 Q
 ;
GLMENU ;
 S GLMENU="^[$$^W3MAIN]TMPMENU($J)"
 Q
