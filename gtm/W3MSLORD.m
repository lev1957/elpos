W3MSLORD ; [ 04.07.23 16:34 ] [ 01.02.18 13:41 ] [ 08.11.16 10:14 ] 
 ;---- MEMSHAK LE MISHLOHA
 N (%ARG,RES) D GL^W3MSL
 S RES="NOK::"
 S %W1LNG="H"
 ;
 S TMPORD="^[$$^W3MAIN]TMPORD(JB)"
 ;
 S ORDER="mishlohim_order_online"
 S DISHES="order_details"
 S DISHEL="order_item"
 S CHOICES="options"
 S SUBEL="extra"
 S SUBS="extras"
 ;                    GROUP ORDERS -- ????????????????
 S I=0
CYC S I=I+1
 I '$D(@GL@(I)) G END
 S A=$G(^(I))
 ;;U 0 W A,!
 I A[("<"_ORDER) D
 .S BGSNG=I
 .S JB=$$^%W1SsID("TMSL")
 .K @TMPORD
 .S BGOI=BGSNG
CYCORD .
 .S K=0
 .S ASM=$$GET(BGOI,"order_number",ORDER)
 .S REST=$$GET(BGOI,"rest_id",ORDER) I 'REST S RES="NOREST::"_ASM Q
 .S MSD=$G(^[$$^W3MAIN]W3MSL2M(REST)) Q:MSD=""
 .D PUT^%W1PRM("MSD",MSD)
 .S CITY=$$GET(BGOI,"city",ORDER,"H")
 .S FIRSTNAME=$$GET(BGOI,"first_name",ORDER,"H")
 .S LASTNAME=$$GET(BGOI,"last_name",ORDER,"H")
 .S NAME=FIRSTNAME_" "_LASTNAME
 .S PHONE01=$TR($$GET(BGOI,"phone",ORDER)," ","")
 .I PHONE01="" S RES="NOPHONE::"_ASM
 .S PHONE02="" ;$$GET(BGOI,"Phone02",ORDER) ; ?????????????
 .
 .S CODE=PHONE01
 .D PUT^%W1PRM("CODE",CODE)
 .
 .S ZMANK=$ZD($H,"DD.MM.YY  24:60")
 .
 .S MSLPAY=$$GET(BGOI,"payment_id",ORDER,"H")
 .
 .N CRTIME,DLVTIME,TAWTIME,SHAA0
 .S CRTIME=$$GET(BGSNG,"order_date",ORDER)
 .S SHAA0=$TR($P($P(CRTIME," ",2),":",1,2)," ","")
 .S DLVTIME=$$GET(BGSNG,"estimate_delivery_time",ORDER)
 .S TAWTIME=$$GET(BGSNG,"take_away_time",ORDER)
 .S DAT=$ZD($H,"DD.MM.YY"),SHAA=""
 .D
 ..I TAWTIME D  Q
 ...S DAT=$P(TAWTIME," ")
 ...S DAT=$E(DAT,1,2)_"."_$E(DAT,4,5)_"."_$E(DAT,9,10)
 ...S SHAA=$TR($P($P(TAWTIME," ",2),":",1,2)," ","")
 ...S CITY="TAKEAWAY"
 ..
 ..I CRTIME?.E2N1"/"2N1"/"4N1" "2N1":"2N.E D  Q
 ...S DAT=$P(CRTIME," ")
 ...S DAT=$E(DAT,1,2)_"."_$E(DAT,4,5)_"."_$E(DAT,9,10)
 ...S SHAA=$TR($P($P(CRTIME," ",2),":",1,2)," ","")
 ...I $L(SHAA),DLVTIME S SHAA=$$SHAA($$MIN(SHAA)+DLVTIME) Q
 ...S SHAA=$$SHAA($P($H,",",2)\60+$S(DLVTIME:DLVTIME,1:60))
 ..
 ..I CRTIME?.E2N1":"2N.E D
 ...S DAT=$ZD($H,"DD.MM.YY")
 ...S SHAA=$P(CRTIME,":",1,2)
 ...I DLVTIME,SHAA S SHAA=$$SHAA($$MIN(SHAA)+DLVTIME) Q
 ...S SHAA=$$SHAA($P($H,",",2)\60+$S(DLVTIME:DLVTIME,1:60))
 ..
 .
 .I SHAA="" S SHAA=$$SHAA($P($H,",",2)\60+60)
 .I SHAA<SHAA0 S DAT=$$^%L1DC($$^%L1DC(DAT,3)+1,1)
 .
 .D PUT^W3HZMST(JB,"NAME",NAME)
 .D PUT^W3HZMST(JB,"NMB",CODE)
 .D PUT^W3HZMST(JB,"CODE",CODE)
 .D PUT^W3HZMST(JB,"PELE",PHONE02)
 .D PUT^W3HZMST(JB,"DAT",DAT)
 .D PUT^W3HZMST(JB,"SHAA",SHAA)
 .D PUT^W3HZMST(JB,"DATCB",ZMANK)
 .D PUT^W3HZMST(JB,"HZMLAK",ASM)
 .
 .D PUT^W3HZMST(JB,"MKR",2) ;
 .
 .S CODTS=1
 .S CRCARD="",CRMM="",CRYY=""
 .;
 .I MSLPAY=3 D
 ..S CODTS=3
 ..S CRID=$$GET(BGOI,"cc_id",ORDER)
 ..D PUT^W3HZMST(JB,"CREDTZ",$$^W3ENCR(JB_";"_CRID))
 ..S CRCARD=$$GET(BGOI,"cc_number",ORDER)
 ..S CRCARD=$TR(CRCARD,"ABCDE",12345)
 ..D PUT^W3HZMST(JB,"CREDCARD",$$^W3ENCR(JB_";"_CRCARD))
 ..S CRMM=$$GET(BGOI,"cc_month",ORDER)
 ..S CRYY=$$GET(BGOI,"cc_year",ORDER)
 ..S CRYY=$E(CRYY,3,4)
 ..D PUT^W3HZMST(JB,"CREDMMYY",CRMM_"/"_CRYY)
 ..S CRCVV2=$$GET(BGOI,"cc_cvv",ORDER)
 ..D PUT^W3HZMST(JB,"CREDCVV2",CRCVV2)
 ..
 .D PUT^W3HZMST(JB,"CODTS",CODTS)
 .
 .S STREET=$$GET(BGOI,"street",ORDER,"H")
 .S HOME=$$GET(BGOI,"street_number",ORDER,"HH")
 .S COMMENT=$$GET(BGOI,"address_comments",ORDER,"H")
 .S CMHD=$$GET(BGOI,"order_comment",ORDER,"H") ; ???????????
 .S FLAT=$$GET(BGOI,"apartment",ORDER,"HH")
 .S COMP="" ;;S COMP=$$GET(BGOI,"CompanyName",ORDER) ; ???????
 .S ENTRANCE=$$GET(BGOI,"entrance",ORDER,"H")
 .S FLOOR=$$GET(BGOI,"floor",ORDER,"H")
 .
 .D PUT^W3HZMST(JB,"CITY",CITY)
 .D PUT^W3HZMST(JB,"STREET",STREET)
 .D PUT^W3HZMST(JB,"COMMENT",COMMENT)
 .D PUT^W3HZMST(JB,"HOME",HOME)
 .D PUT^W3HZMST(JB,"FLAT",FLAT)
 .D PUT^W3HZMST(JB,"FLOOR",FLOOR)
 .D PUT^W3HZMST(JB,"ENTRANCE",ENTRANCE)
 .D PUT^W3HZMST(JB,"COMP",COMP)
 .D PUT^W3HZMST(JB,"CMHD",ASM_":REST "_CMHD)
 .
 .S DMSH=$$GET(BGOI,"delivery_price",ORDER)
 .S HNH=$$GET(BGOI,"discount",ORDER)
 .S TSHL=$$GET(BGOI,"total_order",ORDER)
 .
 .D PUT^W3HZMST(JB,"DMSH",DMSH) ; ?????????? DIAPASON ???
 .D PUT^W3HZMST(JB,"HNH",HNH)
 .D PUT^W3HZMST(JB,"TSHL",TSHL)
 .
 .;;D SENDOK^W3MSL(MSADDR_"/InProcess",MSD) ; ????????????
 .
 .S BGDI=BGOI
CYCD .S BGDI=$$FIND(BGDI,DISHEL,ORDER)
 .I 'BGDI D NEWHZ G CYC
 .;
 .S CD=$$GET(BGDI,"food_id",DISHEL)
 .;;U 0 W "CD="_CD,!
 .D
 ..S NM=$$GET(BGDI,"food_title",DISHEL)
 ..I NM?1N.N1"-".E S NM=$P(NM,"-")_"-"_$$INVH^%L1FRM($P(NM,"-",2,200)) Q
 ..I NM?1N.N1".".E S NM=$P(NM,".")_"."_$$INVH^%L1FRM($P(NM,".",2,200)) Q
 ..S NM=$$INVH^%L1FRM(NM)
 .;;I $$CDTXT S CD=$$CD(NM,CD),NM=$$DESC(NM)
 .S CD=$$CONVCD(CD)
 .S PRC=$$GET(BGDI,"food_price",DISHEL)
 .S QN=1 ;;$$GET(BGDI,"food_qn",DISHEL) ; ?????????
 .S CMNT=$$GET(BGDI,"user_food_comments",DISHEL)
 .S CMNT=$TR(CMNT,"*!","")
 .S CMNT=$$SPA^%L1FRM(CMNT)
 .S CMNT=$$SP1^%L1FRM(CMNT)
 .S MAZMIN="" ;$$GET(BGDI,"AssignedUserName",DISHEL) ; - ?????????
 .I MAZMIN'="" S CMNT=CMNT_"  [ "_MAZMIN_" ]"
 .S K=K+1
 .S @TMPORD@(K)="0~"_CD_"~"_NM_"~"_$J(PRC,2,2)_"~"_QN_"~~"_$$INVH^%L1FRM(CMNT)
 .
 .S BGSI=BGDI
CYCSUBS .S BGSI=$$FIND(BGSI,SUBEL,DISHEL)
 .I 'BGSI S BGDI=$$FINDEND(BGDI,DISHEL,ORDER) G CYCD
 .;
 .S CD=$$GET(BGSI,"extra_id",SUBEL)
 .;;U 0 W "CDEX="_CD,!
 .S NM=$$GET(BGSI,"extra_title",SUBEL)
 .;;I $$CDTXT S CD=$$CD(NM,CD),NM=$$DESC(NM)
 .S CD=$$CONVCD(CD)
 .S PRC=$$GET(BGSI,"extra_price",SUBEL)
 .S QN=1
 .S K=K+1
 .S @TMPORD@(K)="1~"_CD_"~"_$$INVH^%L1FRM(NM)_"~"_$J(PRC,2,2)_"~"_QN
 .S BGSI=$$FINDEND(BGSI,SUBEL,DISHEL)
 .G CYCSUBS
 ;
 G CYC
END Q
 ;
GET(I,EL,PARENT,PRHB)
 N IND
 S IND=$$FIND(I,EL,PARENT)
 I 'IND Q ""
 Q $$GETVL(IND+1,EL,$G(PRHB))
 ;
FIND(I,EL,PARENT,PR) ;
 N OK,A,J S OK=0
 F J=I+1:1 Q:'$D(@GL@(J))  S A=$G(^(J)) Q:A[("</"_PARENT_">")  D  Q:OK
 .I '$G(PR)!($G(PR)=2),A[("<"_EL_">") S OK=J ;;+1
 .I $G(PR),A[("<"_EL_" ") S OK=J
 ;;W "FIND: I="_I_"  EL="_EL_"  PARENT="_PARENT_"  OK="_OK,!
 Q OK
 ;
FINDEND(I,EL,PARENT) ;
 N OK,J S OK=0
 F J=I+1:1 Q:'$D(@GL@(J))  S A=$G(^(J)) Q:A[("</"_PARENT_">")  I A[("</"_EL_">") S OK=J Q
 ;;W "FINDEND: I="_I_"  EL="_EL_"  PARENT="_PARENT_"  OK="_OK,!
 I 'OK Q 99999
 Q OK
 ;
GETVL(I,EL,PR) ;
 N A,ZN
 S A=$G(@GL@(I))
 I A="" Q ""
 I A["<![CDATA[" S A=$P($P(A,"<![CDATA[",2),"]]")
 S ZN=A
 I A[("<"_EL) D
 .S ZN=$P(A,"<"_EL_">",2)
 .S ZN=$P(ZN,"</"_EL_">")
 ;
 S ZN=$P(ZN,"</")
 ;
 S ZN=$$REG(ZN)
 S ZN=$$SPA^%L1FRM(ZN)
 I ZN="UNDEFINED" Q ""
 I $G(PR)="H" D
 .S ZN=$$INVH^%L1FRM(ZN)
 I $G(PR)="HH",ZN'?.E1N.N.E D
 .S ZN=$$INVH^%L1FRM(ZN)
 Q ZN
 ;
NEWHZ ;
 S MEMSHAK=""
 D TERM^W3ORDVW
 S RES="OK:"_JB_":"_$G(ASM)
 K ^[$$^W3MAIN]TMPORD(JB)
 Q
 ;
CD(TXT,CD) ;
 I TXT?1N.N1" - ".E Q $P(TXT," - ")
 I TXT?1N.N1".".E Q $P(TXT,".")
 Q "0-"_CD
 ;
DESC(TXT) ;
 I TXT?1N.N1" - ".E Q $P(TXT," - ",2,20)
 I TXT?1N.N1".".E Q $P(TXT,".",2,20)
 Q TXT
 ;
REG(TXT) ;
 N ENG S ENG=0
 I '$D(TSS) D ^%L1TS
 I $G(TXT)="" Q $G(TXT)
 S TXT=$$RPL^%L1FRM(TXT,"&amp;","&")
 S TXT=$$RPL^%L1FRM(TXT,"&qout;","'")
 S TXT=$$RPL^%L1FRM(TXT,"&nbsp;"," ")
 S TXT=$TR(TXT,"`","'")
 S TXT=$$FUNC^%UCASE(TXT)
 S TXT=$TR(TXT,TSS,TS0)
 Q TXT
 ;
CDTXT(STAM) ;
 Q 1
 ;I MSD=1!(MSD=99999) Q 1
 Q 0
 ;
CONVCD(CD) ;
 I CD="" Q 0
 I $P(CD,"=",2) S CD=$P(CD,"=",2) Q CD
 Q "0-"_$P(CD,"=")
 ;
SHAA(MIN) ;
 S MIN=MIN#(24*60)
 Q $TR($J(MIN\60,2)," ",0)_":"_$TR($J(MIN#60,2)," ",0)
 ;
MIN(SHAA) ;
 S SHAA=$$SPA^%L1FRM(SHAA)
 Q SHAA*60+$P(SHAA,":",2)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
