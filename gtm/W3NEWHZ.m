W3NEWHZ(HZW) ; [ 30.06.25 12:16 ] [ 11.07.23 12:13 ] [ 06.12.17 15:53 ] 
 ; -- PARAMETERS : ^P1PRM("WEB","MKBL") (99)
 ;                 ^P1PRM("WEB","MSD") (1)
 ;                 ^P1PRM("WEB","10BIS") (101010)
 ;                 ^P1PRM("WEB","CPHON") (55000)
 ;
 N (HZW) N $ZT
 S $ZT="ZG "_$ZL_":ER^W3NEWHZ"
 ;I 1/0
 I '$D(^W3ORD(HZW)) Q -1
 I $D(^W3ORD(HZW))'=11 Q -2
 ;
 I $G(^W3ORD(HZW,"HZRSD")) D  Q HZ
 .S HZ=$G(^("HZRSD"))
 .N ASM S ASM=$P(^W3ORD(HZW),"~",30)
 .I $L(ASM) S ASM="W"_HZW_":"_ASM
 .E  S ASM="W"_HZW
 .S $P(^P1HZ(HZ,"WEB"),";")=HZW
 .D SETEND(HZW,HZ)
 ;
 D ^P1IN
 S HZM="ycg",ER=0
 S %SCRN="P1HZ"
 ;;I '$D(^W3ORD(HZW,"CS")) Q -3
 ;;I $D(^W3ORD(HZW,"CS")),'$$CS(^("CS")) Q -4
 I HZW<1 Q "00000"
 ;
 D HZLINKW ; --- BDIKA EIZE HAZMANOT SHULMU
 ;
 N WB S WB=$$^%L3MYDVN ;"HZW"_HZW
 K ^THZ(WB,HZM),^THZ1(WB)
 N A,B,C,I S A=^W3ORD(HZW)
 ;
 I $L($P(A,"~")) D
 .N LK S LK=$$SPA^%L1FRM($P(A,"~"))
 .I '$$SF,$L(LK)>3,$D(^LKH(LK)),$$MAZAV^P1L(LK) S $P(A,"~")=LK Q
 .S LK=$TR(LK,"-\*","")
 .I '$$SF,$L(LK)>3,$D(^LKH(LK)),$$MAZAV^P1L(LK) S $P(A,"~")=LK Q
 .I $$SF,$L(LK)=7,$D(^LKH("03"_LK)),$$MAZAV^P1L("03"_LK) S $P(A,"~")="03"_LK Q
 .I $$SF,$L($P(A,"~"))=7,$P(A,"~",31)="aia` lz" S $P(A,"~")="03"_$P(A,"~") Q
 .I $$SF,$L(LK)>3,$D(^LKH(LK)),$$MAZAV^P1L(LK) S $P(A,"~")=LK Q
 .N PELE S PELE=$P(A,"~",32)
 .I $L(PELE)>3,'$D(^LKH(LK)),$D(^LKH(PELE)),$$MAZAV^P1L(PELE),'$$STAMTEL(PELE) D NMB2PELE S $P(A,"~")=PELE Q
 .S PELE=$TR(PELE,"-","")
 .I $L(PELE)>3,'$D(^LKH(LK)),$D(^LKH(PELE)),$$MAZAV^P1L(PELE),'$$STAMTEL(PELE) D NMB2PELE S $P(A,"~")=PELE Q
 .I $L(LK)=7,$D(^LKH("03"_LK)),$$MAZAV^P1L("03"_LK) S $P(A,"~")="03"_LK Q
 .I $L(LK)=7,$D(^LKH("03-"_LK)),$$MAZAV^P1L("03-"_LK) S $P(A,"~")="03-"_LK Q
 .I $L(LK)>7,$D(^LKH($E(LK,3,13))),$$MAZAV^P1L($E(LK,3,13)) S $P(A,"~")=$E(LK,3,13) Q
 .I $L(LK)>7,$D(^LKH($E(LK,4,13))),$$MAZAV^P1L($E(LK,4,13)) S $P(A,"~")=$E(LK,4,13) Q
 .N CODE S CODE=$P(A,"~",27)
 .I $L(CODE)>3,'$D(^LKH(LK)),$D(^LKH(CODE)),$$MAZAV^P1L(CODE),'$$STAMTEL(CODE) S $P(A,"~")=CODE Q
 .S CODE=$TR(CODE,"-!","")
 .I $L(CODE)>3,'$D(^LKH(LK)),$D(^LKH(CODE)),$$MAZAV^P1L(CODE),'$$STAMTEL(CODE) S $P(A,"~")=CODE Q
 .I $$^W4MSD(LK) S LK=1111111
 .S $P(A,"~")=LK
 ;
 I $G(^P1PRM("WEB","DEFIS")) D
 .N LK S LK=$P(A,"~")
 .I $E(LK)="0",LK'["-" D
 ..I $E(LK,2)=5 S $P(A,"~")=$E(LK,1,3)_"-"_$E(LK,4,12) Q
 ..S $P(A,"~")=$E(LK,1,2)_"-"_$E(LK,3,12) Q
 ;
 I $P(A,"~",3)?1N.N S $P(A,"~",3)=$$SNIFA^W3SNIF($P(A,"~",3))
 S $P(A,"~",3)=$$SPA^%L1FRM($P(A,"~",3))
 ;
 I $P(A,"~",3)?.P D
 .S $P(A,"~",3)="TAKEAWAY"
 .N DM,TS S DM=$P(A,"~",9) Q:'DM
 .S TS=$P(A,"~",11)
 .S $P(A,"~",9)=0
 .S $P(A,"~",11)=$J(TS-DM,2,2)
 .S $P(^W3ORD(HZW),"~",9)=0
 .S $P(^W3ORD(HZW),"~",11)=$J(TS-DM,2,2)
 ;
 I $P(A,"~",4)?.P S $P(A,"~",4)=$ZD($H,"DD.MM.YY  24:60")
 I $P(A,"~",6)'?2N1":"2N.E S $P(A,"~",6)=$P(A,"~",42)_":"_$P(A,"~",43)
 S $P(A,"~",30)="W"_HZW
 I '$P(A,"~",18) D
 .S $P(A,"~",18)=$TR($J($G(^P1PRM("WEB","MKBL"),99),5)," ",0)
 .I $$HZMH2(HZW),$G(^P1PRM("MKBLHZ")) S $P(A,"~",18)=$TR($J($G(^P1PRM("MKBLHZ")),5)," ",0)
 I $P(A,"~",21)=5 S $P(A,"~",21)=8 ;  -- CIBUS
 I $P(A,"~",21)="T" S $P(A,"~",21)=5 ;  --TLUSH
 I $P(A,"~",21)=6 S $P(A,"~",21)=4,$P(A,"~",27)=$G(^P1PRM("WEB","CPHON"),55000) ; 55000 ; -- COUPONPHONE
 I $P(A,"~",21)=7 S $P(A,"~",21)=4,$P(A,"~",27)=$G(^P1PRM("WEB","10BIS"),101010) ;101010 ; -- TENBIS
 I $P(A,"~",21)=11 S $P(A,"~",21)=4,$P(A,"~",27)=$G(^P1PRM("WEB","CLRX"),3017) ; -- CELLARIX
 ;
 I $P(A,"~",51)=8 D
 .S $P(A,"~",21)=4,$P(A,"~",27)=$G(^P1PRM("WEB","CIBUS"),191919)
 .S ^THZ(WB,HZM,"CIBINT")=1
 ;
 I $P(A,"~",51)=4!($P(A,"~",51)=1) D  ; SEF OH OR TAFN
 .S $P(A,"~",21)=4
 .S $P(A,"~",27)=$G(^P1PRM("WEB","FOOD"))
 .S ^THZ(WB,HZM,"FOODPAY")=$P(A,"~",11)
 ;
 I $L($P(A,"~",56)) D  ; EMAIL
 .S ^THZ(WB,HZM,"EMAIL")=$P(A,"~",56)
 I $L($P(A,"~",57)) D  ; MIKUD
 .S ^THZ(WB,HZM,"MIKUD")=$P(A,"~",57)
 I $L($P(A,"~",58)) D  ; FAX
 .S ^THZ(WB,HZM,"FAX")=$P(A,"~",58)
 I $L($P(A,"~",59)) D  ; TELB
 .S ^THZ(WB,HZM,"TELB")=$P(A,"~",59)
 ;
 S $P(A,"~",27)=$TR($P(A,"~",27),"-!","")
 D
 .I $P(A,"~",27)="" S $P(A,"~",27)=$P(A,"~",1) Q
 .I $P(A,"~",27)=$G(^P1PRM("WEB","FOOD")) Q
 .I $P(A,"~",27)=$G(^P1PRM("WEB","CPHON")) Q
 .I $P(A,"~",27)=$G(^P1PRM("WEB","10BIS")) Q
 .I $L($P(A,"~",27))<4 S $P(A,"~",27)=$P(A,"~",1) Q
 .I '$D(^LKH($P(A,"~",27))),$D(^LKH($P(A,"~",1))) S $P(A,"~",27)=$P(A,"~",1) Q
 ;
 S TSHL=$P(A,"~",11)
 S AHHN=$P(A,"~",38)
 S DM=$P(A,"~",9)
 S TOTORD=0
 D
 .N I
 .F I=1:1 Q:'$D(^W3ORD(HZW,I))  D
 ..N A S A=$G(^(I))
 ..S TOTORD=TOTORD+($P(A,"~",4)*$P(A,"~",5))
 ;
 I $P(A,"~",8)="",AHHN D
 .S HN=$J(TOTORD*AHHN*.01,2,2)_"="_AHHN_"%"
 .S $P(A,"~",8)=HN
 .S TSHL=TOTORD+DM-HN
 ;
 D ^P1IGUL
 S $P(A,"~",11)=TSHL
 I $G(HNH2) S $P(A,"~",8)=$J($P(A,"~",8)+HNH2,2,2)
 S MAZMIN=""
 ;
 I $L($P(A,"~",47)) D
 .S MAZMIN=$TR($P(A,"~",2),"\","/")
 .S $P(A,"~",2)=$TR($P(A,"~",47),"\","/")
 ;
 S A=$TR(A,"\","/")
 S ^THZ(WB,HZM)=$TR($P(A,"~",1,30),"~","\")
 ;;I $P(A,"~",35)?2N1":"2N S $P(^THZ(WB,HZM),"\",6)=$P(A,"~",35) ; - ZMAN MEUSHAR
 S B=""
 S $P(B,"\\",6)=$TR($P(A,"~",34),"\","/") ; HRA
 S IR=$TR($P(A,"~",31),"\","/") ; IR
 I +$G(^P1PRM("WEB","MSD"))=1,IR["gezit dilvxd" S IR="dilvxd"
 S MSDTO=""
 ;
 I $G(^P1PRM("MM")) D
 .I $G(^W3ORD(HZW,"MSDTO")) S MSDTO=^("MSDTO")
 .E  S MSDTO=$G(^W3ORD(HZW,"MSD"))-$G(^P1PRM("WEB","RESTSHIFT"))
 .S $P(B,"\\",3)=MSDTO
 ;
 S $P(B,"\\",4)=$$SPA^%L1FRM(IR)
 S $P(B,"\\",5)=MAZMIN
 S $P(B,"\\",7)=$TR($P(A,"~",32),"\","") ; PELE
 S ^THZ(WB,HZM,"HR2")=B
 ;
 S CIBCARD=""
 I $L($P(A,"~",46)) D
 .S CIBCARD=$$DESCR^W3ENCR(HZW,$P(A,"~",46))
 .S ^THZ(WB,HZM,"CIBCARD")=$TR(CIBCARD,"\","")
 ;
 S TNBCARD=""
 I $L($P(A,"~",53)) D
 .S TNBCARD=$$DESCR^W3ENCR(HZW,$P(A,"~",53))
 .S ^THZ(WB,HZM,"TNBCARD")=$TR(TNBCARD,"\","")
 ;
 S TNBPAY=$P(A,"~",54)
 ;
 I $L($P(A,"~",48)) D
 .N CVV,SUM S CVV=$P(A,"~",61),SUM=$P(A,"~",62)
 .I 'CVV S CVV=""
 .;;I 'SUM S SUM=$P(A,"~",11)
 .S ^THZ(WB,HZM,"CREDCARD")=$$DESCR^W3ENCR(HZW,$P(A,"~",48))_"~"_$P(A,"~",49)_"~"_$$DESCR^W3ENCR(HZW,$P(A,"~",50))_"~"_CVV_"~"_SUM
 .S $P(^THZ(WB,HZM),"\",21)=3
 ;
 S I=0 S (CD,CDT,CDTO,NM)=""
 ;
 I $G(^P1PRM("MM")) D
 .S I=1
 .S ^THZ1(WB,I)=":"_MSDTO_"\\"_$G(^P1MSD(MSDTO))_"\\\\\\@@!"
 ;
 S N="" F  S N=$O(^W3ORD(HZW,N)) Q:N=""  D
 .S C=$G(^(N))
 .
 .I $P(C,"~")=0 D  Q
 ..S I=I+1 K CDT
 ..S CD=$P(C,"~",2),NM=$TR($$SPA^%L1FRM($P(C,"~",3)),"\","/")
 ..Q:CD=""
 ..I CD,$G(^P1PRM("W3CDNM")),$D(^PAR(CD)) S NM=$$SHEM^P1P(CD)
 ..S MH=$P(C,"~",4),CM=$TR($P(C,"~",5),"\","/")
 ..S CMNT=$TR($P(C,"~",7),"\","/")
 ..S TSF=0,SUM=MH*CM
 ..S N1=N F  S N1=$O(^W3ORD(HZW,N1)) Q:N1=""  I N1 Q:$P($G(^(N1)),"~")=0  D
 ...S D=$G(^(N1)) Q:D=""
 ...N CMT S CMT=$P(D,"~",5)
 ...I CMT["*" S CMT=$P(CMT,"*",2)
 ...S TSF=TSF+($P(D,"~",4)*CM*CMT)
 ..N ATTN S ATTN="" I $D(^PRTNO(CD)) S ATTN="[! lerp]"
 ..E  I $D(^PRTEND(P1DZ,CD)),$G(^PRTEND(P1DZ,CD))<CM S ATTN="[!xnbp]"
 ..S ^THZ1(WB,I)=CD_"\\"_NM_"\"_MH_"\"_CM_"\"_TSF_"\"_(SUM+TSF)_"\"_CMNT_ATTN_"\"
 .
 .I $P(C,"~")=1 D  Q
 ..N NMT,CMNT
 ..S CDT=$P(C,"~",2),NMT=$$SPA^%L1FRM($P(C,"~",3)) Q:CDT=""  S CDTO=CDT
 ..I $E(CDT)="A" Q
 ..I $E(CDT)="H" D  Q
 ...S CMNT=$P(^THZ1(WB,I),"\",8)
 ...S $P(^THZ1(WB,I),"\",8)=$S(CMNT="":NMT,1:CMNT_";"_NMT)
 ..I CDT["-C",CDT?1N.E D  Q
 ...I $P($G(^W3ORD(HZW,N-1)),"~")=0 D  Q
 ....S CMNT=$P(^THZ1(WB,I),"\",8)
 ....S $P(^THZ1(WB,I),"\",8)=$S(CMNT="":NMT,1:CMNT_";"_NMT)
 ...
 ...I CDT,$G(^P1PRM("W3CDNM")),$D(^PAR(CDT)) S NMT=$$SHEM^P1P(CDT)
 ...S CMNT=$P($G(^THZ1(WB,I,$P(CDT,"-C"))),"\",4)
 ...S $P(^THZ1(WB,I,$P(CDT,"-C")),"\",4)=$S(CMNT="":NMT,1:CMNT_";"_NMT)
 ..
 ..S MHT=$P(C,"~",4),CMT=$P(C,"~",5)
 ..I CMT["+" N CPZ S CPZ=$$CMTPZ(CMT) D  Q
 ...S ^THZ1(WB,I,CDT)=NMT_"\"_MHT_"\"_$P(CPZ,";")_($P(CPZ,";",2)*MHT)
 ..
 ..I CMT["*" S CMT=$P(CMT,"*")*$P(CMT,"*",2)
 ..N CMTO S CMTO=$P($G(^THZ1(WB,I,CDT)),"\",3)
 ..S ^THZ1(WB,I,CDT)=NMT_"\"_MHT_"\"_(CMT+CMTO)_"\\"
 ..;
 ..I $G(^P1PRM("TSFNEW")) D
 ...N SH2 S SH2=$O(^THZ1(WB,I,CDT,9999),-1)+1
 ...S ^THZ1(WB,I,CDT,SH2)=CDT_"\"_NMT_"\"_CMT_"\\\\"_MHT
 .
 .I $P(C,"~")=2,$L($G(CDT)) D SET2(C,I,CDT)
 ;
 I $D(^P1PRM("WEB","PAR")) D CRFL
 ;
 ;;I $G(^P1PRM("HZMH")),^P1PRM("HZMH")'=$G(^P1PRM("WEB","PAR")) D
 .I '$D(^THZ(WB,HZM,"CREDCARD")) Q
 .N WB S WB=$$^%L3MYDVN
 .N CD S CD=$G(^P1PRM("HZMH")) Q:CD=""
 .N LAST S LAST=$O(^THZ1(WB,9999),-1)+1
 .N ST S ST=CD_"\\"_$$SHEM^P1P(CD)_"\0\1\0\0\"_$$HRA^P1P(CD)
 .S ^THZ1(WB,LAST)=ST
 ;
 S %L1SCREF("N")=1
 S %L1SCREF("S")=^THZ(WB,HZM)
 D GET^%L1SCREF
 S %L1SCREF("N")=4
 S %L1SCREF("S")=^THZ(WB,HZM,"HR2")
 D GET^%L1SCREF
 ;
 S P1HZIMP="WEB" N %L3MYDVN S %L3MYDVN=WB
 ;
 I $G(CIBCARD) S ^THZ(WB,HZM,"CIBCARD")=$G(CIBCARD)
 I $G(TNBCARD) S ^THZ(WB,HZM,"TNBCARD")=$G(TNBCARD)
 I $G(^[$$^%L1GLD]W3ORD(HZW,"SHUL")) S ^THZ(WB,HZM,"SHUL")=^[$$^%L1GLD]W3ORD(HZW,"SHUL")
 ;
 I $G(TNBPAY) D
 .S ^THZ(WB,HZM,"TNBPAY")=$G(TNBPAY)
 .I TNBPAY+$P(TNBPAY,":",2)<TSHL S $P(^THZ(WB,HZM),"\",21)=1
 ;
 I $G(^P1PRM("WEB","10BIS")) D
 .I '$G(TNBPAY),$P($G(A),"~",27)=$G(^P1PRM("WEB","10BIS")) D
 ..S $P(^THZ(WB,HZM),"\",21)=1
 ;
 I $$^P1TFN D TOZK
 ;
 L +^P1HZ:2
 D PUT^P1HZ
 L -^P1HZ
 ;
 S HZM=HZMS
 I 'HZM D TOMAIN S ER=-6 Q ER
 I $$^P1HZMH(HZM) S $P(^P1HZ(HZM,"WEB"),";")=HZW
 ;
 S (GLBV,GLBV1)="^P1HZ(HZM)"
 ;
 I '$D(^THZ(WB,"NOPC")) D ^P3HZM(HZM) ; -- PRINT ORDER
 ;
 I $$^P1HZMH(HZM) G END
 ;
 ;;I $L($G(^P1HZ(HZM,"CIBCARD"))) S ^P3TSAUTO(HZM)=""
 ;;I $G(^P1HZ(HZM,"TNBPAY")) S ^P3TSAUTO(HZM)=""
 ;;I $G(^P1HZ(HZM,"FOODPAY")) S ^P3TSAUTO(HZM)=""
 ;;I $$CODTS^P3HZMST(HZM)=5!$G(^P1HZ(HZM,"SHUL")) S ^P3TSAUTO(HZM)="" ; -- TLUSH
END ;
 D TOMAIN
 D SETEND(HZW,HZM)
 Q HZM
 ;
CS(CS) ;
 I $$CSS(HZW)'=CS Q 0
 Q 1
CSH(A) N J F J=1:1:$L(A) S I=I+1,CSH=CSH+($A(A,J)*I)
 Q
CSS(HZW) N I,II S I=0,CSH=0
 F II=1:1:$L(^W3ORD(HZW))  D CSH(^(HZW))
 N N,N1
 S N="" F  S N=$O(^W3ORD(HZW,N)) Q:N=""  I N'="CS" D CSH($G(^(N))) D
 .S N1="" F  S N1=$O(^W3ORD(HZW,N,N1)) Q:N1=""  D CSH($G(^(N1)))
 Q CSH
 ;
CMTPZ(CMT) ;
 N CMPZ,CMPZ1 S CMPZ="",CMPZ1=0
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
 D ^P1IN
 N DT S DT=P1DZ-2
 N N
 F  S DT=$O(^P1H(DT)) Q:DT=""  D
 .S N="" F  S N=$O(^P1H(DT,N)) Q:N=""  D
 ..I $D(^HZLINKW(N)),$G(^(N))'["\*" D  ; -- WAS SENDED FROM SERVER & NOT PAID
 ...N HW S HW=$P($G(^(N)),"\") Q:HW=""
 ...N TSHL,SHULAM
 ...N A S A=$G(^P1HZ(N)) Q:A=""
 ...S TSHL=$$TSHL^P3HZMST(N)
 ...S SHULAM=$$SHUL^P3HZMST(N)+$$SHULA^P3HZMST(N) Q:'SHULAM&(TSHL>.5)
 ...S $P(^HZLINKW(N),"\",3)=TSHL
 ...S $P(^HZLINKW(N),"\",4)=SHULAM
 ...S ^HZLINKWI(HW)=N_"\"_$H_"\"_TSHL_"\"_SHULAM
 ;
 Q
SF(STAM) ;
 I +$G(^P1PRM("WEB","MSD"))=1 Q 1
 Q 0
HZMH2(HZW)
 I '$G(^P1PRM("HZMH2")) Q 0
 N OK S OK=0
 N I F I=1:1 Q:'$D(^W3ORD(HZW,I))  D
 .I $P($G(^(I)),"~",2)=^P1PRM("HZMH2") S OK=2
 N I F I=1:1 Q:'$D(^W3ORDA(HZW,I))  D
 .I $P($G(^(I)),"~",2)=^P1PRM("HZMH2") S OK=2
 Q OK
 ;
NMB2PELE ;
 S $P(A,"~",32)=$P(A,"~")
 Q
 ;
CRFL ;
 N WB S WB=$$^%L3MYDVN
 N CD S CD=$G(^P1PRM("WEB","PAR")) Q:CD=""
 N LAST S LAST=$O(^THZ1(WB,9999),-1)+1
 N ST S ST=CD_"\\"_$$SHEM^P1P(CD)_"\0\1\0\0\"_$$HRA^P1P(CD)
 ;W ST,!
 S ^THZ1(WB,LAST)=ST
 Q
 ;
SETEND(HZW,HZ)
 M ^W3ORDA(HZW)=^W3ORD(HZW)
 K ^W3ORD(HZW)
 S ^HZLINK(HZ)=HZW_"\\\"_$ZD($H,"DD/MM/YEAR 24:60")
 S ^HZLINKW(HZ)=HZW_"\"_$H
 S ^HZLINKI(HZW)=HZ_"\"_$H
 ;
 I $$SMS2BAAL^W4PRM,'$D(@$$^W4ORD@(HZ,"SMS2BAAL")) D
 .N TELBAAL S TELBAAL=$$SMS2BAAL^W4PRM
 .N RES S RES=$$MMSMS^W4SMSSND(HZ,TELBAAL)
 .S @$$^W4ORD@(HZ,"SMS2BAAL")=$H_"\"_TELBAAL
 ;
 Q
 ;
TOZK ;
 Q:'$$^P1TFN  Q:'$G(MSDTO)
 N NUCI,UCI
 S NUCI=$G(^[$$^%L1GLD]MSDZK(MSDTO)) I 'NUCI Q
 S UCI=$$^P1ZKUCI(NUCI) I UCI="" Q
 ;;D SIGN2ZK^P1TFN
 S $ZGBLDIR=UCI
 K ^THZ(WB)
 M ^THZ(WB)=^[$$^%L1GLD]THZ(WB) K ^[$$^%L1GLD]THZ(WB)
 K ^THZ1(WB)
 M ^THZ1(WB)=^[$$^%L1GLD]THZ1(WB) K ^[$$^%L1GLD]THZ1(WB)
 S MIR1=$$NAME^P1TFN
 S P1MMMPRM=2
 D ^P1IN
 Q
 ;
TOMAIN ;
 Q
 Q:'$$^P1TFN
 S UCI=$$^P1ZKUCI(0)
 S $ZGBLDIR=UCI
 Q
 ;
SET2(C,I0,CDT) ;
 N CDT2,NMT2,CMNT2,QNT2,MHT2
 S CDT2=$P(C,"~",2),NMT2=$$SPA^%L1FRM($P(C,"~",3))
 Q:CDT2=""  S CDTO2=CDT2
 I $E(CDT2)="A" Q
 S CDT=$P(CDT,"-")
 N THZ1 S THZ1="^THZ1(WB)"
 ;
 I CDT2["-C" D  Q  ; -- HEARA LE TOSEFET
 .N SHL S SHL=$O(@THZ1@(I0,CDT,99999),-1) Q:'SHL
 .N CMNT S CMNT=$P($G(@THZ1@(I0,CDT,SHL)),"\",6)
 .S $P(@THZ1@(I0,CDT,SHL),"\",6)=NMT2_$S('$L(CMNT):"",1:" "_CMNT)
 ;
 I CDT2,$G(^P1PRM("W3CDNM")),$D(^PAR(CDT2)) S NMT2=$$SHEM^P1P(CDT2)
 S MHT2=$P(C,"~",4),QNT2=$$SPA^%L1FRM($P(C,"~",5))
 I QNT2["*" S QNT2=$P(QNT2,"*")*$P(QNT2,"*",2)
 I 'QNT2 S QNT2=1
 ;
 S STT2="\\"_QNT2_"\"_CDT2_"\"_NMT2_"\\"_MHT2_"\"
 S SH2=$O(@THZ1@(I0,CDT,9999),-1)+1
 S @THZ1@(I0,CDT,SH2)=STT2
 Q
 ;
STAMTEL(TEL) ; 
 S TEL=$TR(TEL,"-","")
 I TEL?1"0"."0"!(TEL?1"1"."1") Q 1
 I TEL?.P Q 1
 Q 0 
 
 
 
 
 
