W3MSHORD ; [ 29.06.22 21:17 ] [ 21.01.21 09:43 ] [ 16.12.20 14:12 ] 
 ;---- MEMSHAK LE MISHLOHA
 N (%ARG,%REM,RES) D GL^W3MSH
 S RES="NOK"
 S %W1LNG="H"
 ;
 S TMPORD="^[$$^W3MAIN]TMPORD(JB)"
 ;
 S ORDER="mishloha_order_online"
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
 .S JB=$$^%W1SsID("TMSH")
 .K @TMPORD
 .S BGOI=BGSNG
CYCORD .
 .S K=0
 .S REST=$$GET(BGOI,"rest_id",ORDER) I 'REST S RES="NOREST" Q
 .;
 .S MSD=$G(^[$$^W3MAIN]W3MSH2M(REST)) Q:MSD=""
 .S CALLC=$P(MSD,",",2),MSD=+MSD
 .D PUT^%W1PRM("MSD",MSD)
 .S CITY=$$GET(BGOI,"city",ORDER,"H")
 .S FIRSTNAME=$$GET(BGOI,"first_name",ORDER,"H")
 .S LASTNAME=$$GET(BGOI,"last_name",ORDER,"H")
 .S NAME=FIRSTNAME_" "_LASTNAME
 .S PHONE01=$TR($$GET(BGOI,"phone",ORDER)," ","")
 .I PHONE01="" S RES="NOPHONE"
 .S PHONE02="" ;$$GET(BGOI,"Phone02",ORDER) ; ?????????????
 .
 .S CODE=PHONE01
 .D PUT^%W1PRM("CODE",CODE)
 .
 .S ZMANK=$ZD($H,"DD.MM.YY  24:60")
 .
 .S MYDISC=$$GET(BGOI,"oth_quiky",ORDER)
 .S MYDISC=(MYDISC="true"!(MYDISC="TRUE"))
 .
 .S ASM=$$GET(BGOI,"order_number",ORDER)
 .S ASMU=$$GET(BGOI,"unique_id",ORDER)
 .S CANCEL=$$GET(BGOI,"is_cancel",ORDER)
 .I CANCEL="true"!(CANCEL="TRUE") D  G CYC  
 ..D DELORD(ASM,ASMU,REST)
 .
 .S MSHPAY=$$GET(BGOI,"payment_id",ORDER)
 .
 .S SOADIM=$$GET(BGSNG,"num_of_diners",ORDER)
 .
 .S TOTIME=$$GET(BGSNG,"order_date",ORDER)
 .I TOTIME=0 S TOTIME=$ZD($H,"DD/MM/YEAR 24:60")
 .D
 ..S DAT=$ZD($H,"DD.MM.YY"),SHAA=""
 ..I TOTIME?.E2N1"/"2N1"/"4N1" "2N1":"2N.E D  Q
 ...S DAT=$P(TOTIME," ")
 ...S DAT=$E(DAT,1,2)_"."_$E(DAT,4,5)_"."_$E(DAT,9,10)
 ...S SHAA=$P($P(TOTIME," ",2),":",1,2)
 ..I TOTIME?.E2N1":"2N.E D
 ...S DAT=$ZD($H,"DD.MM.YY")
 ...S SHAA=$P(TOTIME,":",1,2)
 .
 .I SHAA="" S SHAA=$$SHAA($P($H,",",2)\60+60)
 .
 .I DAT=$ZD($H,"DD.MM.YY"),SHAA*3600+($P(SHAA,":",2)*60)-$P($H,",",2)<1800!(SHAA>21) D
 ..N SHAA0 S SHAA0=SHAA
 ..N DLVT S DLVT=$$GET(BGSNG,"estimate_delivery_time",ORDER)
 ..S DLVT=$TR(DLVT," ","")
 ..I DLVT["-" S DLVT=$P(DLVT,"-",2)
 ..N DKT S DKT=SHAA*60+$P(SHAA,":",2)+DLVT
 ..S SHAA=((DKT\60)#24)_":"_$$DOP(DKT#60)
 ..;;S SHAA=$$TM^W3TIME($H,CITY)
 ..I SHAA<SHAA0 S DAT=$ZD($H+1,"DD.MM.YY")
 .
 .D PUT^W3HZMST(JB,"NAME",NAME)
 .D PUT^W3HZMST(JB,"NMB",CODE)
 .D PUT^W3HZMST(JB,"CODE",CODE)
 .D PUT^W3HZMST(JB,"PELE",PHONE02)
 .D PUT^W3HZMST(JB,"DAT",DAT)
 .D PUT^W3HZMST(JB,"SHAA",SHAA)
 .D PUT^W3HZMST(JB,"DATCB",ZMANK)
 .D PUT^W3HZMST(JB,"HZMLAK",ASM_"/"_ASMU_"/"_CALLC)
 .
 .D PUT^W3HZMST(JB,"SOAD",SOADIM)
 .
 .D PUT^W3HZMST(JB,"MKR",12) ;
 .
 .S CODTS=1
 .S CRCARD="",CRMM="",CRYY=""
 .;
 .D
 ..I MSHPAY'[";" D MSHPAY(MSHPAY) Q
 ..
 ..I ";"_MSHPAY_";"'[";3;",";"_MSHPAY_";"'[";5;" D  Q
 ...S CODTS=MSHPAY
 ...D CRCARD(BGOI,ORDER)
 ...D CRSUM(BGOI,ORDER)
 ..
 ..K MP
 ..F J=1:1:$L(MSHPAY,";") D  Q
 ...N VT S VT=$P(MSHPAY,";",J) I VT D MSHPAY(+VT) S MP(+VT)=J
 .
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
 .D PUT^W3HZMST(JB,"CMHD",$G(ASMU)_":MSH "_CMHD)
 .
 .S DMSH=$$GET(BGOI,"delivery_price",ORDER)
 .S HNH=$$GET(BGOI,"discount",ORDER)
 .S TSHL=$$GET(BGOI,"total_order",ORDER)
 .I TSHL<0,HNH>0 S HNH=-HNH ; *** LEV 22/01/20
 .I TSHL<0,DMSH>0 S DMSH=-DMSH ; *** LEV 22/01/20
 .D PUT^W3HZMST(JB,"DMSH",DMSH) ; ?????????? DIAPASON ???
 .D PUT^W3HZMST(JB,"HNH",HNH)
 .D PUT^W3HZMST(JB,"TSHL",TSHL)
 .
 .D PUT^W3HZMST(JB,"MYDISC",MYDISC)
 .;;D SENDOK^W3MSH(MSADDR_"/InProcess",MSD) ; ????????????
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
 .S QNPZ=$$GET(BGSI,"pizza_part",SUBEL)
 .I QNPZ["+" D
 ..S QN=0 N J F J=1:1:$L(QNPZ) I $E(QNPZ,J)="+" S QN=QN+1
 ..S QN=QN_"|"_QNPZ
 ..I QN>1 S PRC=$J(PRC/QN,2,2)
 .
 .S K=K+1
 .N LVL S LVL=$$LVL(MSD,CD)
 .S @TMPORD@(K)=LVL_"~"_CD_"~"_$$INVH^%L1FRM(NM)_"~"_$J(PRC,2,2)_"~"_QN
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
 S RES="OK"
 ;;S ^[$$^W3MAIN]W3MSHORD(ASM,JB)=MSD_";"_$ZD($H,"DD.MM.YY  24:60")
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
 I $P(CD,"=",2),$P(CD,"=",2)>0 S CD=$P(CD,"=",2) Q CD
 Q "0-"_$P(CD,"=")
 ;
LVL(MSD,CD) ;
 I MSD=8001!(MSD=8002)!(MSD=8003),CD>20699,CD<20751 Q 2
 Q 1
 ;
DOP(VL)
 Q $TR($J(VL,2)," ",0)
 ;
SHAA(MIN) ;
 S MIN=MIN#(24*60)
 Q $TR($J(MIN\60,2)," ",0)_":"_$TR($J(MIN#60,2)," ",0)
 ;
DELORD(ASM,ASMU,REST) 
 I $D(^[$$^W3MAIN]MSHDEL(ASMU)) Q
 I '$G(ASMU) Q
 N HZ S HZ=$G(^[$$^W3MAIN]W3LINKU(ASMU)) Q:'HZ
 D DELORD1(HZ)
 S ^[$$^W3MAIN]MSHDEL(ASMU)=JB_"\"_HZ_"\"_$H
 Q
 ;
DELORD1(HZ) ;
 S RES="OK"
 N GL S GL="^[$$^W3MAIN]W3ORD"
 N TMPORD S TMPORD="^[$$^W3MAIN]TMPORD(JB)"
 K @TMPORD
 N A S A=$G(@GL@(HZ))
 S $P(A,"~",4)=$ZD($H,"DD.MM.YY  24:60")
 S @TMPORD=A
 N J F J=8:1:12,17,19,67,68 S $P(@TMPORD,"~",J)=-$P(A,"~",J)
 ;
 N DT S DT=$$^%L1DC($P(@TMPORD,"~",5),3)
 N TIME S TIME=$P(@TMPORD,"~",6)*3600
 I DT<($H-1)!(DT=($H-1)&($P($H,",",2)>(5*3600))) D
 .S $P(@TMPORD,"~",5)=$ZD(+$H,"DD.MM.YY")
 .S $P(@TMPORD,"~",6)="10:00"
 ;
 D MULTMIN(A,54) ; -- TB
 D MULTMIN(A,62) ; -- CA
 ;
 S $P(@TMPORD,"~",7)="IT'S CANCELATION OF ORDER "_HZ
 S $P(@TMPORD,"~",60)=-HZ
 S $P(@TMPORD,"~",71)=$G(MYDISC)
 ;
 N N S N="",I=0 F  S N=$O(@GL@(HZ,N)) Q:N=""  I $E(N)?1N D
 .S I=I+1
 .S @TMPORD@(I)=$G(@GL@(HZ,N))
 .S $P(@TMPORD@(I),"~",5)=-$P(@TMPORD@(I),"~",5)
 ;
 D TERM^W3ORDVW
 K @TMPORD
DELORDE Q
 ;
 ;
CRCARD(BGOI,ORDER) ; 
 N CRCARD S CRCARD=$$GET(BGOI,"cc_number",ORDER)
 N CRTYPE S CRTYPE=$$GET(BGOI,"card_type",ORDER)
 ;
 I CRTYPE'="",CRCARD="" D
 .N J F J=1:1:$L(CRTYPE,";") S CRCARD=CRCARD_1_";"
 .S CRCARD=$E(CRCARD,1,$L(CRCARD)-1)
 ;
 S CRCARD=$TR(CRCARD,"ABCDE",12345)
 I CRCARD'[";" D PUT^W3HZMST(JB,"CREDCARD",$$^W3ENCR(JB_";"_CRCARD))
 I CRCARD[";" D
 .N J,CRCARD1 S CRCARD1="" F J=1:1:$L(CRCARD,";") D
 ..S CRCARD1=CRCARD1_$$^W3ENCR(JB_";"_$P(CRCARD,";",J))_"^"
 .D PUT^W3HZMST(JB,"CREDCARD",$E(CRCARD1,1,$L(CRCARD1)-1))
 Q
 ;
 ;
CRSUM(BGOI,ORDER) ;
 S CRSUM=$$GET(BGOI,"cc_sum",ORDER)
 D PUT^W3HZMST(JB,"CREDSUM",CRSUM)
 Q
 ;
PUTCRSUM(CRSUM,J) ;
 N SUM S SUM=$P($P(CRSUM,"[",J),"]")
 D PUT^W3HZMST(JB,"CREDSUM",SUM)
 Q
 ;
MULTMIN(A,NOM) ;
 N VLO,J S VLO=$P(A,"~",NOM)
 N VLN S VLN="" F J=1:1:$L(VLO,";") S VLN=VLN_-$P(VLO,";",J)_";"
 I $E(VLN,$L(VLN))=";" S VLN=$E(VLN,1,$L(VLN)-1)
 S $P(@TMPORD,"~",NOM)=VLN
 Q 
 ;
MSHPAY(MSHPAY) ; 
 I MSHPAY=4 D  Q
 .S CODTS=4
 .D CRSUM(BGOI,ORDER)
 .D PUT^W3HZMST(JB,"SHULA",CRSUM)
 ;
 I MSHPAY=3!(MSHPAY=5) D
 .S CODTS=3
 .S CRID=$$GET(BGOI,"cc_id",ORDER)
 .I CRID'[";" D PUT^W3HZMST(JB,"CREDTZ",$$^W3ENCR(JB_";"_CRID))
 .
 .I CRID[";" D
 ..N J,CRID1 S CRID1="" F J=1:1:$L(CRID,";") D
 ...S CRID1=CRID1_$$^W3ENCR(JB_";"_$P(CRID,";",J))_"^"
 ..D PUT^W3HZMST(JB,"CREDTZ",$E(CRID1,1,$L(CRID1)-1))
 .
 .D CRCARD(BGOI,ORDER)
 .S CRMM=$$GET(BGOI,"cc_month",ORDER)
 .S CRYY=$$GET(BGOI,"cc_year",ORDER)
 .
 .I CRYY'[";" D
 ..S CRYY=$E(CRYY,3,4)
 ..D PUT^W3HZMST(JB,"CREDMMYY",CRMM_"/"_CRYY)
 .
 .I CRYY[";" D
 ..N J,CRYY1 S CRYY1=""
 ..F J=1:1:$L(CRMM,";") D
 ...S CRYY1=CRYY1_$P(CRMM,";",J)_"/"_$E($P(CRYY,";",J),3,4)_";"
 ..D PUT^W3HZMST(JB,"CREDMMYY",$E(CRYY1,1,$L(CRYY1)-1))
 .S CRCVV2=$$GET(BGOI,"cc_cvv",ORDER)
 .D PUT^W3HZMST(JB,"CREDCVV2",CRCVV2)
 .D CRSUM(BGOI,ORDER)
 ;
 I MSHPAY=11 S CODTS=13 D
 .D CRSUM(BGOI,ORDER)
 ;
 I MSHPAY=12 S CODTS=12 D  ; -- MSH C-A
 .D CRCARD(BGOI,ORDER)
 .D CRSUM(BGOI,ORDER)
 ;
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
