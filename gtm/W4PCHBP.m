W4PCHBP(HZM,MAKOR) ; [ 31.08.26 12:30 ] [ 17.06.26 10:57 ] [ 16.04.26 13:29 ] 
 N (JB,%ARG,%REM,HZM,MAKOR,PR,ISHUR,W4BIGTM,W4BONVW)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S NOMAM=0
 S NCAB=$$NCAB^W4HZMST(HZM)
 S LKHN=$$LKHN^W4HZMST(HZM)
 S DAT=$$DATK^W4HZMST(HZM)
 I $$TRH^W4HZMST(HZM) S DAT=$$TRH^W4HZMST(HZM)
 S PELE=$$PELE^W4HZMST(HZM)
 I '$D(PR) S PR="HMK" ; -- WAS HMKP ??
 I 'NCAB S PR="HZ"
 I $G(%ARG("TM")),$G(@$$^W4ORD@(HZM,"TM")) S PR="TM"
 ;
 I $$HZMH(HZM) D
 .S PR="HZMH",DAT=$$TRH^W4HZMST(HZM)
 .
 .I $$VVMSK^W4PRM D
 ..N N S N="" F  S N=$O(@$$^W4ORD@(HZM,N)) Q:N=""  I N D
 ...N A S A=$G(^(N))
 ...N NM,QN S NM=$P(A,"\",3),QN=$P(A,"\",5)
 ...;;I NM'["[" S NM=NM_" [ "_QN_" ]"
 ...I NM[" [ " S NM=$P(NM," [ ")
 ...S NM=NM_" [ "_QN_" ]"
 ...S $P(@$$^W4ORD@(HZM,N),"\",3)=NM
 ;
 D M^W4CAJ
 ;
 S %ARG("WDTB")=98
 I $$^W4HZMH(HZM)!$$DELIS^W4PRM,$$PICIT^W4PRM,$G(%ARG("SHOWPIC"))="" S %ARG("SHOWPIC")=1
 ;
 D KOT
 ;
 S W4PCHBP=$G(PR)
 ;
 S COMPRADD=$G(%ARG("COMPRADD"))
 ;
 I PR="HZMH" D
 .I COMPRADD="",$G(@$$^W4PRM@("COMPRADDHZMH")) S (COMPRADD,%ARG("COMPRADD"))=^("COMPRADDHZMH")
 .S DESCR=$G(%ARG("DESCR"))
 .I DESCR="",$G(@$$^W4PRM@("DESCRHZMH")) S (DESCR,%ARG("DESCR"))=^("DESCRHZMH")
 .S LMAM=$G(%ARG("LMAM"))
 .I LMAM="",$G(@$$^W4PRM@("LMAMHZMH")) S (LMAM,%ARG("LMAM"))=^("LMAMHZMH")
 .I $G(@$$^W4PRM@("NOMHHZMH")) S %ARG("NOPRC")=2 ; -- 21/11/24
 ;
 S %ARG("NOVWDEL")=1
 ;
 I $G(%ARG("LMAM"))="" S %ARG("LMAM")=+$$LMAM^W4PRM
 ;
 N BO S BO=$S(PR="HZ"!(PR="HZMH"):0,1:1)
 I $G(%ARG("FAXHTM")),$G(@$$^W4PRM@("MM")) S BO=0 ; -- SHOW COMMENTS
 ;
 D ^W4ORDVW(HZM,COMPRADD,1,BO)
 ;
 W "<div>",!
 W " <table dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(12)_"pt;width:"_$$WDTB_"%"" border=""0"">",!
  ;
  ;;N TOT S TOT=$$TOT^W4HZMST(HZM)
  ;;N TOMAM S TOMAM=$$TSHL^W4HZMST(HZM)-$$SHULA^W4HZMST(HZM)
  ;;I $$^W4TIPPD($$DATK^W4HZMST(HZM)) S TOMAM=TOMAM+$$TIP^W4HZMST(HZM)
  ;
  D GETNOMAM(HZM)
  S TOMAM=TOTLMAM+MAM
  N AHMAM S AHMAM=$$AHMAM^W4HZMST(HZM)
  ;;S TOTLMAM=$J(TOMAM*100/(100+AHMAM),2,2)
  ;
  I $$LMAM D  G ENDS
  .Q:$$NOPRC=1 ; -- 21/11/24 --> COMMENT
  .D GETNOMAM(HZM)
  .D HNH
  .D DMSH
  .W "<tr>"
  .D DOPTD
  .W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
  .W "<td>"_$$RKV(TOTLMAM,"NIS",12)_"</td>" 
  .;;D DOPTD
  .W "</tr>",!
  .
  .D TOTLMAM
  .D TAX
  .N TSHL S TSHL=$$TSHL^W4HZMST(HZM)
  .I $$NCAB^W4HZMST(HZM),+TOMAM'=TSHL N SVL S SVL=TOMAM D INVCVALUE
  .D TOPAY
  ;
  ;
  I $$NOPRC'=1 D
  .D TOT
  .D HNH 
  .D DMSH
  ;
  I $$NOMH(HZM)!$$NOPRC G ENDT
  ;
  S TSHL=$$TSHL^W4HZMST(HZM)
  S SHUL=$$SHUL^W4HZMST(HZM)
  S SHULA=$$SHULA^W4HZMST(HZM)
  ;
  I $$DOP(HZM) D TOPAY
  ;
  D TIP
  ;
  S SVL=TOMAM ;;TSHL+TIP-SHULA
  ;
  N AHMAM S AHMAM=$$AHMAM^W4HZMST(HZM)
  S MAM=$J(SVL*AHMAM/(100+AHMAM),2,2)
  ;;I $$NOMAM^W4PRM D GETNOMAM(HZM)
  ;
  S SVL=TOTLMAM+NOMAM+MAM
  D BEFORETAX
  D TAX
  ;
  I '$$DOP(HZM) D TOPAY
  ;
  I $G(NCAB) D INVCVALUE
ENDS  ;
  I $G(PR)="TM" D HR G ENDT
  ;
  I $G(SHUL) D SHUL
  I $G(SHULA) D SHULA
  ;
  D HR
  ;
  I $$DELIS^W4PRM,'$$SHOW D
  .N QNUN1 
  .S QNUN1=$$TOTQN^W4HZMST(HZM,2)
  .N QNUN2 
  .S QNUN2=$$TOTQN^W4HZMST(HZM,3)
  .W "<tr>"
  .D DOPTD
  .W "<td>"_$$^%W1DICT("QNUNITS1")_"</td>"
  .W "<td>"_$$RKV(QNUN1,"",12,"B")_"</td>"
  .W "</tr",!
  .W "<tr>"
  .D DOPTD
  .W "<td>"_$$^%W1DICT("QNUNITS2")_"</td>"
  .W "<td>"_$$RKV(QNUN2,"",12,"B")_"</td>"
  .W "</tr",!
  ;
  D:'$$NOPRC MZM
  D HR
  ;
  D:'$$NOPRC CHECKS
  ;
  D:'$$NOPRC CA
  ;
  D:'$$NOPRC ASR
  ;
ENDT ;
 W "</table>",!
 ;
 I $G(PR)="TM",$G(%ARG("PRINT")) D
 .N PSL S PSL=$$PSL^W4HZMST(HZM) Q:'PSL
 .W "<br><br><br>",!
 .W $$^%W1DICT("COURIER")_" : "_$$NMH2U^W4SL(PSL)
 ;
 I $$^W4HZMH(HZM)!$$DELIS^W4PRM,$L($G(@$$^W4PRM@("BIDCAUT"))) D
 .W "<br>"
 .W "<span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(14)_""">"_$$RPL^%L1FRM($$H2U^%L1FRM($G(@$$^W4PRM@("BIDCAUT"))),"_","<BR>")_"</span>"
 ;
 W "</div>",!
 ;
 I $G(%ARG("MAIL"))!$G(%ARG("FAX")) W "</html>",!
 ;
 D DIVBUT(HZM)
 ;
END Q
 ;
 ;
RKV(VL,NIS,FSZ,WGT) ;
 S WGT=$G(WGT)
 I '$G(FSZ) S FSZ=12
 I $G(NIS)="NIS" S VL=$J(VL,2,2)_" &#8362;" ;;$$H2U^%L1FRM("g""y")
 N RKV
 S RKV="<span style=""font-size:"_$$^W3FSZ(FSZ)_";font-weight:"
 S RKV=RKV_$S($E(WGT)="B":"bold",1:"normal")
 S RKV=RKV_$S($E(WGT,2)="R":";color:red",1:"")_""" >"
 S RKV=RKV_"&nbsp;&nbsp;"_VL_"&nbsp;&nbsp;</span>"
 Q RKV
 ;
 ;
KOT ;
 D KOT^W4KOTHSB
 ;
 I $G(%ARG("MAIL"))!$G(%ARG("FAX")) W "<html>",!
 ;
 W "<div align=""center"" style="""_$$FONTFM^W3CSS_""">",!
 I $$MSDNM!$D(W4BIGTM) D MSDNAME
 S %ARG("LOGODETWD")=$$WDTB
 D MYDETAILS^W4KOTHSB
 W "<br>",!
 W "<table border=""0"" width="""_$$WDTB_"%"" dir="""_$$^%W1DIR_""" >",!
 N MSD S MSD=$$GET^%W1PRM("MSD")
 I $$DEMO^W3PRM(MSD) D STDEMO^W4KOTHSB
 ;
 S NUMBER=""
 D
 .I NCAB D  Q
 ..S NUMBER=NCAB
 ..I $G(PR)="TM" S NUMBER=$$TM^W4HZMST(HZM)
 ..D DOCNMB^W4KOTHSB
 ..W "<tr><td style=""font-weight:bold"">"_$$^%W1DICT("ORDER")_" "_HZM_"</td></tr>"
 .;
 .I $$HZMH(HZM) D  Q
 ..S NUMBER=HZM
 ..D DOCNMB^W4KOTHSB
 .
 .I $G(PR)="TM" S NUMBER=$$TM^W4HZMST(HZM)
 .I $G(PR)'="TM"!'$G(NUMBER) S NUMBER=HZM,PR="HZ"
 .D DOCNMB^W4KOTHSB
 ;
 W "<tr>"
  W " <td colspan=""2"">"_$$^%W1DICT("ISSUETIME")_" "_$ZD($H,"DD.MM.YY  24:60")_"</td>"
  D
  .S ORGTIME=$$MKRTIME^W4HZMST(HZM) I ORGTIME?.P W "<td>&nbsp;</td>" Q
  .W " <td colspan=""2"">"_$$^%W1DICT("ORIGINALTIME")_" "_$ZD(ORGTIME,"DD.MM.YY  24:60")_"</td>"
 W "</tr>",!
 ;
 I $G(PR)="TM" D
 .W "<tr><td colspan=""2"" style=""font-weight:bold"">"_$$^%W1DICT("ORDER")_" "_HZM_"</td></tr>"
 ;
 W "<tr><td>&nbsp;</td></tr>",!
 ;
 S NMB=$$NMB^W4HZMST(HZM)
 ;
 D
 .N LKH S LKH=$$LKHN^W4HZMST(HZM)
 .N NMB S NMB=$$NMB^W4HZMST(HZM)
 .D
 ..I $$HZM^W4MSL(HZM) S LKHNAME=$$NAME^W4HZMST(HZM) Q
 ..S LKHNAME=$$LKHN1^W4HZMST(HZM)
 .I LKHNAME["ogley" S LKHNAME=""
 .I LKHNAME?.P!(LKHNAME?.N) S LKHNAME=$$TOCUSNAME^W4HZMST(HZM)
 .I LKHNAME?.P Q
 .S LKHKTV=$$KTVM^W4HZMST(HZM)
 .I LKHKTV?.P S LKHKTV=$$KTVMM^W4L(LKH)
 .S LKHTZ=$$TZ^W4L(NMB)
 .S LKHTEL=$$TEL^W4L(NMB)
 .S MAZMIN=$$MAZMIN^W4HZMST(HZM)
 .I NMB=$$NMBKSK^W4KIOSKO S LKHTEL=$$TELB^W4HZMST(HZM)
 .S LKHPELE=$$PELE^W4HZMST(HZM)
 .S LKHEMAIL=$$EMAIL^W4HZMST(HZM)
 .S LKHFAX=$$FAX^W4HZMST(HZM)
 .I LKHPELE?.P S LKHPELE=$$PELE^W4L(NMB)
 .;
 .D LKHDET^W4KOTHSB(HZM)
 ;
 W "</table>",!
 Q
 ;
 ;
NOPRC(STAM) ;
 Q $G(%ARG("NOPRC"))
 ;
NOMH(HZM) ;
 N NMB S NMB=$$NMB^W4HZMST(HZM) I 'NMB Q 0
 I $G(PR)="TM",$G(HZM)>0,$$TMBLIMH^W4L(NMB) Q 1
 Q 0
 ;
 ;
TOT ;
 I $$NOMH(HZM) Q
 ;
 N TOT S TOT=$$TOT^W4HZMST(HZM)
 N AHMAM S AHMAM=$$AHMAM^W4HZMST(HZM)
 N TOTLMAM S TOTLMAM=$J(TOT*100/(100+AHMAM),2,2)
 N NOMAM S NOMAM=0
 I $$NOMAM^W4PRM D GETNOMAM(HZM)
 ;
 N TOT1 S TOT1=$S($G(%ARG("LMAM")):TOTLMAM+NOMAM,1:TOT)
 ;
 I '$G(%ARG("LMAM")),$$DOP(HZM) D
 .W "<tr>"
 .D DOPTD W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
 .W "<td>"_$$RKV(TOT1,"NIS",12)_"</td>" ; -- BLI "B"
 .;; D DOPTD
 .W "</tr>",!
 ;
 I $G(%ARG("LMAM")),$$DOP(HZM) D
 .W "<tr>"
 .D DOPTD
 .W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
 .W "<td>"_$$RKV(TOT1,"NIS",12)_"</td>" ; -- BLI "B"
 .;;D DOPTD
 .W "</tr>",!
 . 
 .I $$NOMAM^W4PRM,NOMAM D
 ..W "<tr>"
 ..D DOPTD
 ..W "<td>"_$$^%W1DICT("NOMAM")_"</td>"
 ..W "<td>"_$$RKV($J(NOMAM,2,2),"NIS",12)_"</td>" ; -- BLI "B"
 ..W "</tr>",!
 .
 .W "<tr>"
 .D DOPTD
 .W "<td>"_$$^%W1DICT("TAX",AHMAM_"%")_"</td>"
 .W "<td>"_$$RKV($J(TOTLMAM*AHMAM/100,2,2),"NIS",12)_"</td>" ; -- BLI "B"
  .;;D DOPTD
 .W "</tr>",!
 .
 .W "<tr>"
 .D DOPTD
 .W " <td>"_$$^%W1DICT("AFTERTAX")_"</td>"
 .W " <td>"_$$RKV($J(TOT,2,2),"NIS",12)_"</td>" ; -- BLI "B"
 .;; D DOPTD
 .W "</tr>",!
 Q
 ;
DOP(HZM) ;
 I $$HNH^W4HZMST(HZM)!$$DMSH^W4HZMST(HZM) Q 1
 Q 0
 ;
HNH ;
 S HNH=$$HNH^W4HZMST(HZM)
 I $$LMAM S HNH=$J(HNH*100/(100+AHMAM),2,2)
 I HNH D
 .W "<tr>"
 .D DOPTD 
 .W "<td>"_$$^%W1DICT("DISC")_"</td>"
 .W "<td>"_$$RKV(HNH,"NIS",12,"BR")_"</td>"
 .;;D DOPTD
 .W "</tr>",!
 Q
 ;
DMSH ;
 S DMSH=$$DMSH^W4HZMST(HZM)
 I $$LMAM S DMSH=$J(DMSH*100/(100+AHMAM),2,2)
 I DMSH D
 .N WORD S WORD="SRVFEES"
 .I $$HZM^W4MSL(HZM) S WORD="DLVPAY"
 .W "<tr>"
 .D DOPTD 
 .W "<td>"_$$^%W1DICT(WORD)_"</td>"
 .W "<td>"_$$RKV(DMSH,"NIS",12,"B")_"</td>"
 .;;D DOPTD
 .W "</tr>",!
 Q
 ;
TOPAY ;
 W "<tr>"
 D DOPTD
 W "<td>"_$$^%W1DICT("TOPAY")_"</td>"
 W "<td>"_$$RKV(TSHL,"NIS",16,"B")_"</td>"
 ;;D DOPTD
 W "</tr>",!
 Q
 ;
TIP ;
 S TIP=$$TIP^W4HZMST(HZM)
 I TIP D
 .W "<tr>"
 .D DOPTD
 .W "<td>"_$$^%W1DICT("TIP")_"</td>"
 .W "<td>"_$$RKV(TIP,"NIS",12,"B")_"</td>"
 .;;D DOPTD
 .W "</tr>",!
 Q
 ;
INVCVALUE ;
 ;;I '$$^W4TIPPD S SVL=SVL-TIP
 W "<tr>"
 D DOPTD ; !!
 W "<td>"_$$^%W1DICT("INVOICEVALUE")_"</td>"
 W "<td>"_$$RKV(SVL,"NIS",14,"B")_"</td>"
 W "</tr>"
 Q
 ;
BEFORETAX ;
 I $$NOMAM^W4PRM,NOMAM D
 .W "<tr>"
 .D DOPTD
 .W "<td>"_$$^%W1DICT("NOMAM")_"</td>"
 .W "<td>"_$$RKV($J(NOMAM,2,2),"NIS",12)_"</td>" ; -- BLI "B"
 .W "</tr>",!
 ;
 W "<tr>"
 D DOPTD
 W "<td>"_$$^%W1DICT("BEFORETAX")_"</td>"
 W "<td>"_$$RKV(SVL-MAM-NOMAM,"NIS",12,"N")_"</td>"
 W "</tr>",!
 Q
 ;
 ;
TOTLMAM ;
 ;;I 'DMSH,'HNH Q
 W "<tr>"
 D DOPTD
 W "<td>"_$$^%W1DICT("TOTLMAM")_"</td>"
 ;;W "<td>"_$$RKV(TOTLMAM+DMSH-HNH,"NIS",12,"N")_"</td>"
 W "<td>"_$$RKV(TOTLMAM,"NIS",12,"N")_"</td>"
 W "</tr>",!
 Q
 ;
TAX ;
 W "<tr>"
 D DOPTD
 W "<td>"_$$^%W1DICT("TAX",AHMAM_"%")_"</td>"
 W "<td>"_$$RKV(MAM,"NIS",12,"N")_"</td>"
 ;;D DOPTD
 W "</tr>",!
 Q
 ;
SHUL ;
 W "<tr>"
 D DOPTD
 W "<td>"_$$^%W1DICT("PAID")_"</td>"
 W "<td>"_$$RKV(SHUL,"NIS",12,"B")_"</td>"
 ;;D DOPTD
 W "</tr>",!
 Q
 ;
SHULA ;
 W "<tr>"
 D DOPTD
 W "<td>"_$$^%W1DICT("PAIDCREDIT")_"</td>"
 W "<td>"_$$RKV(SHULA,"NIS",12,"B")_"</td>"
 ;;D DOPTD
 W "</tr>",!
 Q
 ;
MZM ;
 S MZM=$$MZM^W4HZMST(HZM)
 I MZM D
 .W "<tr>"
 .D DOPTD
 .W "<td>"_$$^%W1DICT("PAIDCASH")_"</td>"
 .W "<td>"_$$RKV(MZM,"NIS",12,"B")_"</td>"
 .;;D DOPTD
 .W "</tr",!
 Q
 ;
CHECKS ;
 Q:$G(HZM)=""
 N N,A
 S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","CH",N)) Q:N=""  D
 .S A=$G(^(N))
 .D ^W4GTVCH(A,"CH")
 .;
 .W "<tr>"
 .D DOPTD1 ; !!
 .W " <td>"_$$^%W1DICT("PAIDCHECK")_"</td>"
 .W " <td>"_$$RKV(CHS,"NIS",12,"B")_"</td>",!
 .W " <td>"_$$^%W1DICT("BANK")_$$SPACE
 .W $$RKV($E(BSN,1,2),"",12,"B")_"</td>",!
 .W " <td>"_$$^%W1DICT("SNIF")_$$SPACE
 .W $$RKV($E(BSN,3,5),"",12,"B")_"</td>",!
 .W " <td>"_$$^%W1DICT("ACCOUNT")_$$SPACE
 .W $$RKV(HESH,"",12,"B")_"</td>",!
 .W "</tr>",!
 .
 .W "<tr>",!
 .D DOPTD1 ; !!
 .W " <td colspan=""2"">&nbsp;</td>"
 .W " <td>"_$$^%W1DICT("CHECKNUMBER")_$$SPACE
 .W $$RKV(NCHECK,"",12,"B")_"</td>",!
 .W " <td>"_$$^%W1DICT("PRAON")_$$SPACE
 .W $$RKV($$^%L1DC(DATP,"."),"",12,"B")_"</td>",!
 .W "</tr>",!
 .D HR
 Q
 ;
CA ;
 N N,A
 S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","V",N)) Q:N=""  D
 .S A=$G(^(N))
 .D ^W4GTVCH(A,"V")
 .D CAPAY
 .D HR
 Q
 ;
ASR ;
 I $G(LKHN) N LKHN
 N A,N
 S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","ASR",N)) Q:N=""  D
 .S A=$G(^(N))
 .D ^W4GTVCH(A,"ASR")
 .W "<tr>"
 .D DOPTD1
 .I 'LKAH W "<td>&nbsp;</td>"
 .W " <td>"_$S($$NOPRC:"&nbsp;",1:$$^%W1DICT("PAIDCREDIT"))_"</td>"
 .W " <td>"_$S($$NOPRC:"&nbsp;",1:$$RKV(ASR,"NIS",12,"B"))_"</td>",!
 .W " <td colspan=""2"">"_$$^%W1DICT("CLIENT")_$$SPACE
 .W $$RKV(LKHN_" "_$$H2U^%L1FRM(LKHN1),"",12,"B")_"</td>",!
 .D
 ..I 'LKAH Q  ;;W "<td>&nbsp;</td><td>&nbsp;</td>" Q
 ..W " <td>"_$$^%W1DICT("ASRL")_$$SPACE
 ..W $$RKV($J(ASR+LKHNH,2,2),"",12,"B")_"</td>",!
 .W "</tr>",!
 .
 .W "<tr>"
 .D DOPTD1
 .W " <td colspan=""2"">&nbsp;</td>"
 .W " <td>"_$$^%W1DICT("DISCPERCENT")_"&nbsp;&nbsp;"
 .W $$RKV(LKAH,"",12,"B")_"</td>",!
 .W "<td>"_$$^%W1DICT("DISCASR")_"&nbsp;&nbsp;"
 .W $$RKV(LKHNH,"NIS",12,"B")_"</td>",!
 .W " <td>"_$$^%W1DICT("AUTHNO")_"&nbsp;&nbsp;"
 .W $$RKV($$H2U^%L1FRM(HZMLK),"",12,"B")_"</td>",!
 .W "</tr>",!
 .D HR
 Q
 ;
 ;
DIVBUT(NUMBER) ;
 I $$SHOW Q
 I $$VVMSK^W4PRM G BUTTONS
 ;
 W "<br>",!
 W "<br>",!
 ;
 W "<div id=""divbut"" align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<table id=""TblDets"" width="""_$$WDTB_"%"" "
   W "dir="""_$$^%W1DIR_""" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   D
   .W "<td>"
   . W $$^%W1DICT("PRICESWITHTAX")_"&nbsp;"
   . W "<input type=""radio"" name=""pricetax"" "
   . W " onClick=""PriceTax('0')"" "
   . I '$G(%ARG("LMAM")) D
   . .W "checked=""checked"" "
   . W " >",!
   .W "</td>"
   .
   .W "<td>"
   . W $$^%W1DICT("PRICESWITHOUTTAX")_"&nbsp;"
   . W "<input type=""radio"" name=""pricetax"" "
   . W " onClick=""PriceTax('1')"" "
   . I $G(%ARG("LMAM")) D
   . .W "checked=""checked"" "
   . W " >",!
   .W "</td>"
   .
   .W "<td width=""15%"">"
   . W $$^%W1DICT("ITEMSDESCR")_"&nbsp;"
   . W "<input type=""checkbox"" id=""descr"" "
   . W " onClick=""ItemsDescr()"" "
   . I $G(%ARG("DESCR")) D
   .. W " checked=""checked"" "
   . W ">"
   .W "</td>"
 ;
   W "<td>"
    W $$^%W1DICT("DETAILSHOW")_"&nbsp;"
    W "<input type=""radio"" name=""kindshow"" "
    W " onClick=""Show('0')"" "
    I '$G(%ARG("COMPRADD")) D
    .W "checked=""checked"" "
    W " >",!
   W "</td>"
 ;
   W "<td>"
    W $$^%W1DICT("CONCSHOW")_"&nbsp;"
    W "<input type=""radio"" name=""kindshow"" "
     I $G(%ARG("COMPRADD")) D
     .W "checked=""checked"" "
    W " onClick=""Show('1')"" "
    W " >",!
   W "</td>"
   ;
   W "<td width=""15%"">"
    W $$^%W1DICT("NOITCOMMENTS")_"&nbsp;"
    W "<input type=""checkbox"" id=""nocmnt"" "
    W " onClick=""NoComments()"" "
    I $G(%ARG("NOCMNT")) D
    .W " checked=""checked"" "
   W ">"
  W "</td>"
 W "</tr>",!
 ;
 D DOPPRM
 W "</table>",!
 ;
 W "<br>",!
 ;
 I $G(LKHN)="" S LKHN="0000000000"
 ;
 I '$G(%ARG("SEND2MAIL")) D
 .N EM S EM=$G(LKHEMAIL)
 .I EM["@",EM[".",$G(LKHN)'="" S @$$^W4GL("LKH")@(LKHN,"E",EM)=$H_"\"_HZM
 .D EMAIL(LKHN,HZM,PR,$$WDTB)
 ;
BUTTONS ;
 W "<table dir="""_$$^%W1DIR_""" width="""_$$WDTB_"%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
     D BUT("Print",$$^%W1DICT("PRINT2BIG"),"PrintAndBack()","text-align:center;color:green",",,,100")
   W "</td>"
   ;
   I $$CSRPRINT,'$$^W4HZMH(HZM) D
    .I $$^W4CLOSE(HZM) D
    ..W "<td>&nbsp;</td>",!
    ..W "<td>"
    ..  D BUT("CSRPrintInvc",$$^%W1DICT("CSRPRINTINVC"),"CSRPrintInvc('"_HZM_"')","text-align:center;color:green",",,,120")
    ..W "</td>"
    .
   ;
   I $$^W4HZMH(NUMBER),$G(%ARG("EDIT")) D
   .W "<td>"
   .  D BUT("Back2Order",$$^%W1DICT("CHANGEORDER"),"ChangeOrder()","text-align:center;color:brown",",,,100")
   .W "</td>"
   .
   .I $$ISCR^W4L(LKHN) D
   ..W "<td>"
   ..  D BUT("SubmitCred",$$^%W1DICT("SUBMITCREDIT"),"SubmitCredit('"_HZM_"')","text-align:center;color:green",",,,120")
   ..W "</td>"
   ;
   I '$G(%ARG("NOBACK")) D
   .W "<td>&nbsp;</td>"
   .W "<td>"
   .  D BUT("Back",$$^%W1DICT("EXIT"),"Back()","text-align:center;color:red",",,,100")
   .W "</td>"
   ; 
  W "</tr>",!
  ;
  I $$TM^W4HZMST(HZM) D
  .W "<tr><td>&nbsp;</td></tr>",!
  .W "<tr>"
  . W "<td>"
  .  D BUT("PrintDlv",$$^%W1DICT("PCBIGTM"),"PrintDlv('"_HZM_"')","text-align:center;color:green",",,,120")
  . W "</td>"
  . W "<td>&nbsp;</td>",!
  .
  . W "<td>"
  .  D BUT("CSRPrintDlv",$$^%W1DICT("CSRPRINTDLV"),"CSRPrintDlv('"_HZM_"')","text-align:center;color:green",",,,120")
  . W "</td>"
  .W "</tr>",!
  W "</table>",!
  ;
 Q
 ;
 ;
BUT(ID,VL,FNC,STYLE,DOP)
 ;D ROUNDBUT^%W1JS(ID,VL,FNC,STYLE,DOP)
 W "<input type=""button"" class=""btn"" value="""_VL_""" id="""_ID_""" style="""_STYLE_""" onClick="""_FNC_""" />",!
 Q
 ;
CSRPRINT(STAM) ;
 D ^W4MDPPC
 I $D(W4BONVW),$$MDPMSL^W4PRM>1 S PRINT=$$MDPMSL^W4PRM
 I $G(PRINT) Q 1
 Q 0
 ;
CAPAY ;
  W "<tr>",!
   D DOPTD1 ; !!
   W " <td>",!
    W $$^%W1DICT("PAIDCRCARD")
   W " </td>"
   W " <td>"
    W $$RKV(CAV,"NIS",12,"B")
   W " </td>",!
   ;
   W " <td colspan=""2"">",!
    W $$^%W1DICT("CRCARDNUMBER")_$$SPACE
    N CANMB S CANMB=$E(NCA,$L(NCA)-3,$L(NCA))
    W $$RKV(CANMB_" ...","",12,"B")
   W " </td>",!
   ;
   W " <td>",!
    W $$^%W1DICT("SOLEK")_$$SPACE
    N SOLEK S SOLEK=$G(M($E(VTS,3)))
    W $$RKV($$H2U^%L1FRM(SOLEK),"",12,"B")
   W " </td>",!
   W "</tr>",!
   ;
   ;
   W "<tr>"
   D DOPTD1 ; !!
   ;;W " <td colspan=""2"">&nbsp;</td>"
   W " <td>",!
    W $$^%W1DICT("NOMISKA")_$$SPACE
    W $$RKV(NISKA,"",12,"B")
   W " </td>",!
   ;
   W " <td>"
    ;;W $$^%W1DICT("SUGISKA")_$$SPACE
    W $$RKV($$SUGI1^W4LCBCR(SUG21),"",12,"B")
   W " </td>",!
   ;
   W " <td>"
    W $$^%W1DICT("SUGASR")_$$SPACE
    W $$RKV($$SUGA1^W4LCBCR(SUG1),"",12,"B")
   W " </td>",!
  W "</tr>",!
   ;
  I PN D
  .W "<tr>"
  .D DOPTD1 ; !!
  .;;W " <td colspan=""2"">&nbsp;</td>"
  .W " <td colspan=""2"">"_$$^%W1DICT("QNPAY")_$$NBSP^%L1FRM(5)_$$RKV(PN,"",12,"B")_"</td>",!
  .W " <td colspan=""2"">"_$$^%W1DICT("FIRSTPAY")_$$NBSP^%L1FRM(5)_$$RKV(P1*.01,"NIS",12,"B")_"</td>",!
  .W " <td colspan=""2"">"_$$^%W1DICT("NEXTPAY")_$$NBSP^%L1FRM(5)_$$RKV(PC*.01,"NIS",12,"B")_"</td>",!
  .W "</tr>",!
 Q
 ;
SPACE(QNSP)
 I '$G(QNSP) S QNSP=1
 N SP,J S SP=""
 F J=1:1:QNSP S SP=SP_"&nbsp;"
 Q SP
 ;
HR ;
 W "<tr><td colspan=""9""><hr></td></tr>",! ; ** WAS 6
 Q
 ;
DOPTD ;
 W "<td width=""60%"" colspan=""7"" >&nbsp;</td>"
 Q
 ;
DOPTD1 ;
 W "<td width=""20%"" colspan=""3"" >&nbsp;</td>"
 Q
 ;
HZMH(HZM) ;
 I +$G(%ARG("HZMH")) Q 1
 I $$^W4HZMH(HZM) Q 1
 Q 0
 ;
EMAIL(LKHN,NUMBER,PR,WD) ;
 D ^W4EMAIL(LKHN,NUMBER,$G(PR),$G(WD)) ;
 Q
 ;
 ;
EMAILCONT(PRM) ; 
 N (JB,%ARG,PRM) D ^%L1TS
 S TMPORD=$$^W4TMPORD 
 ;
 S ORD=$P(PRM,";")
 S HDMAIL=$P(PRM,";",2)
 S EMAIL=$P(PRM,";",3)
 I EMAIL="",ORD>0 D
 .S LKH=$$NMB^W4HZMST(ORD)
 .S EMAIL=$$EMAIL^W4L(LKH)
 ;
 S EMAIL=$$CLA^%L1FRM(EMAIL)
 S $P(PRM,";",3)=EMAIL
 ;;S ^AA(JB,"W4PCHBP-EMAILCONT",+ORD,"PRM")=PRM
 ;;S ^AA(JB,"W4PCHBP-EMAILCONT",+ORD,"EMAIL")=EMAIL
 ;
 S ISHUR=$P(PRM,";",4)
 I ISHUR["^" S ISHUR=$P(ISHUR,"^",2)
 S DET='$P(PRM,";",5)
 S LMAM=$P(PRM,";",6)
 S HOWSEND=$P(PRM,";",7)
 I 'HOWSEND S HOWSEND=3
 S DOCS=$P(PRM,";",8)
 ;
 S %ARG("DESCR")=$P(PRM,";",9)
 S %ARG("SHOWPIC")=$P(PRM,";",10)
 S %ARG("NOCMNT")=$P(PRM,";",11)
 S %ARG("NOCD")=$P(PRM,";",12)
 S %ARG("NOPRC")=$P(PRM,";",13)
 S %ARG("LMAM")=LMAM
 S %ARG("MAIL")=1
 S %ARG("WHATSAPP")=$P(PRM,";",14)
 ;
 S COMMENT=$P(PRM,";",15,1000)
 ;
 I $G(%ARG("WHATSAPP"))="",$G(ISHUR)?1N,$G(@$$^W4PRM@("BIDISHWH")) D
 .S %ARG("WHATSAPP")=$$PELE^W4HZMST(ORD)
 ;
 I $G(%ARG("WHATSAPP"))="",EMAIL'["@" Q "EMAILWRONG"
 ;
 S RES=$$^W4GETHZ(ORD) I RES<0 Q RES
 ;
 I $G(EMAIL)'="" D
 .S @$$^W4ORD@(ORD,"SENT2MAIL",EMAIL)=$H_";"_$P(PRM,";",2,1000)
 ;
 I $$PWRLNK^W4PRM,$$^W4HZMH(ORD),'$$DEL^W4DEL(ORD) J SNDBID^W4PWRLNK(JB,ORD)
 ;
 D PRM^W4MAIL ; --> FROM,SMRP,USER,PSW
 ;
 N WEB S WEB=$$WEB^W3MAIN
 I WEB["//" S WEB=$P(WEB,"//",2,20)
 I $E(WEB,$L(WEB))'="/" S WEB=WEB_"/"
 S LINK=WEB_"w4pchbp.jsp?JB="_JB_"&ORD="_ORD_"&RCV=1"
 ;
 N DV S DV=$$^W4MYDVN
 S FILE="/tmp/sndmail"_DV_"_"_$G(JB)
 O FILE:(NEWVERSION:REWIND:WRITE) U FILE
  I LMAM S %ARG("LMAM")=1
  D ECONT(ORD,ISHUR,DET)
 C FILE
 ;
 D PROCFILE^W4EMAIL(FILE,COMMENT,HOWSEND)
 S FILE1=$G(FILE1)
 I $ZSY D MAILRES^W4EMAIL(ORD,EMAIL) Q $ZSY
 ;
 I $G(%ARG("WHATSAPP"))'="" D  I $G(ISHUR)'?1N Q $ZSY
 .N PELE S PELE=$G(%ARG("WHATSAPP"))
 .D SNDWHATSAPP($G(HDMAIL),FILE1,PELE)
 ;
 J SEND^W4EMAIL(JB,PRM,SMTP,USER,PSW,FROM,FILE1,FILEC)
 Q $ZSY
 ;
 ;
ECONT(HZM,ISHUR,DET) ;
 N TXT
 S TXT=$$HRA^W4HZMST(HZM)
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 ;
 I ISHUR=2 D  G ENDECONT
 .I $$^%W1LNG="H" D
 ..W $$CMNT("dpken jly dpnfdd ")
 ..I $$SF^W4PRM D
 ...W $$CMNT("ixehwt 'uieecpqn seq`l `p")
 ...W $$CMNT("dilvxd 16 xwpy dix`")
 ;
 I ISHUR=1 D
 .I $$^%W1LNG="H" D
 ..W $$CMNT("! dxye` mkly dpnfd ")
 ..I $$SF^W4PRM W $$CMNT("! ixehwt 'uieecpqn dax dcez")
 ;
 I ISHUR=0 D
 .I $$^%W1LNG="H" D
 ..W $$CMNT("! dlhea dpnfd ")
 ;
 D ORDCONTENT(HZM)
ENDECONT W "</div>",!
 Q
 ;
 ;
CMNT(TXT) ;
 N ST
 S ST="<br><span style=""color:red;font-size:"_$$^W3FSZ(18)_";font-weight:bold"">"
 S ST=ST_$$H2U^%L1FRM(TXT)_"</span>"
 Q ST
 ;
ORDCONTENT(HZM)
 N (JB,%ARG,%REM,HZM,DET)
 S %ARG("MAIL")=1
 I $$^W4HZMH(HZM) S %ARG("HZMH")=1
 S %ARG("COMPRADD")='$G(DET)
 ;
 S MKR=1
 I $G(@$$^W4ORD@(HZM,"MKRSND")) S MKR=0
 D W4PCHBP(HZM,MKR)
 S @$$^W4ORD@(HZM,"MKRSND")=$H
 Q
 ;
WDTB(STAM) 
 Q $G(%ARG("WDTB"),98)
 ;
MSDNM()
 I $G(@$$^W4PRM@("MSDNAME")) Q 1
 I '$$LOGO^W4KOTHSB Q 1
 Q 0
 ;
MSDNAME ;
 D ^W4MSDNAM
 Q
 ;
LMAM(STAM) ; 
 N LMAM S LMAM=$G(%ARG("LMAM"))
 I $G(PR)="HZMH",LMAM="",$G(@$$^W4PRM@("LMAMHZMH")) S LMAM=^("LMAMHZMH")
 I LMAM="" S LMAM=$$LMAM^W4PRM
 Q LMAM 
 ;
SHOW(STAM) ;
 I $G(%ARG("PRINT"))!$G(%ARG("MAIL"))!$G(%ARG("FAX")) Q 1
 Q 0 
 ;
DOPPRM ;
 W "<tr>"
 W "<td>"
  W $$^%W1DICT("SHOWITCODES")_"&nbsp;"
  W "<input type=""radio"" name=""showcodes"" "
  W " onClick=""ShowCodes('0')"" "
  I '$G(%ARG("NOCD")) D
  .W "checked=""checked"" "
  W " >",!
 W "</td>"
 ;
 W "<td>"
  W $$^%W1DICT("NOSHOWITCODES")_"&nbsp;"
  W "<input type=""radio"" name=""showcodes"" "
  W " onClick=""ShowCodes('1')"" "
  I $G(%ARG("NOCD")) D
  .W "checked=""checked"" "
  W " >",!
 W "</td>"
 ;
 I $$NOVWPRC^W4PRM D
 .W "<td>"
 . W $$^%W1DICT("SHOWPRICES")_"&nbsp;"
 . W "<input type=""radio"" name=""showprices"" "
 . W " onClick=""ShowPrices('0')"" "
 . I '$G(%ARG("NOPRC")) D
 . .W "checked=""checked"" "
 . W " >",!
 .W "</td>"
 .
 .W "<td>"
 . W $$^%W1DICT("NOSHOWPRICES")_"&nbsp;"
 . W "<input type=""radio"" name=""showprices"" "
 . W " onClick=""ShowPrices('1')"" "
 . I $G(%ARG("NOPRC")) D
 . .W "checked=""checked"" "
 . W " >",!
 .W "</td>"
 ;
 I $$VWPICHM^W4PRM D
 .W "<td>"
 . W $$^%W1DICT("SHOWPICTURES")_"&nbsp;"
 . W "<input type=""radio"" name=""showpic"" "
 . W " onClick=""ShowPic('1')"" "
 . I $G(%ARG("SHOWPIC")) D
 . .W "checked=""checked"" "
 . W " >",!
 .W "</td>"
 .
 .W "<td>"
 . W $$^%W1DICT("NOSHOWPICTURES")_"&nbsp;"
 . W "<input type=""radio"" name=""showpic"" "
 . W " onClick=""ShowPic('0')"" "
 . I '$G(%ARG("SHOWPIC")) D
 . .W "checked=""checked"" "
 . W " >",!
 .W "</td>"
 W "</tr>",!
 Q
 ;
PUTCOMM(PRM) ;
 N DT,TIME,HZM
 S DT=$P(PRM,";") 
 S TIME=$P(PRM,";",2) 
 S TIME=$$DOP^%L1FRM($P(TIME,":"))_":"_$$DOP^%L1FRM($P(TIME,":",2))
 S HZM=$$GETP^%W1PRM("HZM")
 I HZM<1 Q "ORDERNOTDEFINED"
 S @$$^W4ORD@(HZM,"WHENCOMM")=$ZD(DT,"DD.MM.YY")_" "_TIME
 I 'DT K @$$^W4ORD@(HZM,"WHENCOMM")
 N MIN S MIN=TIME*60+$P(TIME,":",2)
 N ZMAN S ZMAN=DT_","_MIN
 S @$$^W4GL("W4WHEN")@(HZM)=ZMAN
 D PUT^%W1PRM("SAVEORD",HZM)
 ;
 N D,M
 S D="" F  S D=$O(@$$^W4GL("W4WHENI")@(D)) Q:D=""  D
 .S M="" F  S M=$O(@$$^W4GL("W4WHENI")@(D,M)) Q:M=""  D
 ..K @$$^W4GL("W4WHENI")@(D,M,HZM)
 ;
 I DT S @$$^W4GL("W4WHENI")@(DT,MIN,HZM)=""
 Q 1 
 ;
 ; 
ACNTDOWN ; 
 N (JB,%ARG,%REM)
 I '$G(%ARG("PRINT")),'$G(%ARG("MAIL")) Q
 S TOP=1240
 I $G(%ARG("MAIL")),$$SGNPDF^W4PRM S TOP=1070
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" style=""position:absolute;top:"_TOP_"px;width:850px;left:50px"">",!
  S ST=$G(@$$^W4GL("W4ACNT")@(1))
  D PRS^%L1FRM(ST,"BANK\BANKNAME\SNIF\ACCOUNT","\")
  S TZ=$G(@$$^W4PL@("ESEK",4))
  W "<hr>",!
  W "<table>",!
    W "<tr>"
     W "<td width=""3%"">&nbsp;</td>"
     W "<td width=""15%"">"
       W $$^%W1DICT("BANK")_" : "_BANK   
     W "</td>"
     ;
     W "<td width=""20%"" >"
       W $$^%W1DICT("BANKNAME")_" : "_$$H2U^%L1FRM(BANKNAME)
     W "</td>"
     ;
     W "<td width=""15%"">"
       W $$^%W1DICT("SNIF")_" : "_SNIF   
     W "</td>"
     ;
     W "<td width=""20%"">"
       W $$^%W1DICT("TZ")_" : "_TZ
     W "</td>"
     ;
     W "<td width=""15%"">"
       W $$^%W1DICT("ACCOUNT")_" : "_ACCOUNT
     W "</td>"
    W "</tr>",!
  W "</table>",!
  W "<hr>",!
 W "</div>"
 Q
 ;
 ;
SNDWHATSAPP(HD,FILE1,PELE) 
 N (JB,%ARG,%REM,HD,FILE1,PELE)
 S PELE=$TR(PELE,"-","")
 I $E(PELE,1,4)'="+972" D
 .S PELE="+972"_$S($E(PELE)="0":$E(PELE,2,20),1:PELE)
 ;
 L +^TMPWSAPP:5
 S ^TMPWSAPP=HD_"/"_PELE
 ;
 S PATH=$$WEBL^W3MAIN_"tmp/" ; *** WAS WEBL
 S PATH2=$$WEB^W3MAIN(1)_"tmp/"
 ;
 S URL1="https://api.wassenger.com/v1/messages"
 S URL2=PATH2
 S TOKEN="dcff444024e87b6010f4baa5f20498fbe15a6f9ec2e8c2d08d5b16045db5a79fac3d4ecbd77e241e" 
 ;
 S FLNM=FILE1
 I FLNM["/" S FLNM=$P(FLNM,"/",$L(FLNM,"/"))
 ;
 S DZ=$$^W4DZ,DV=$$^W4MYDVN
 S FL2NM="whatsapp"_DZ_"-"_DV_"-"_$G(JB)_"-"_$P($H,",",2)
 ;
 S FL=PATH_FL2NM
 S FILE2=FL_".pdf"
 ZSY "cp "_FILE1_" "_FILE2 ; -- WAS mv - 18.12.24
 ;
 S FLOU=FL_".ou"
 ;
 N DZ,IND
 ;
 I $G(@$$^W4PRM@("WHATSAPPNEW")) D  G PROT
 .N VDOC S VDOC=""
 .N HDB S HDB=$$FUNC^%UCASE(HD)
 .D
 ..I HDB["QUOTATION"!(HDB["BID"),HDB["APPROVED" S VDOC="HMIS" Q
 ..I HDB["QUOTATION"!(HDB["BID"),HDB["CANCELED" S VDOC="HMBT" Q
 ..I HDB["QUOTATION"!(HDB["BID") S VDOC="HM" Q
 ..I HDB["INVOICE",HDB["ORDER" S VDOC="HMK" Q
 ..I HDB["ORDER",HDB["CANCELED" S VDOC="HZBT" Q
 ..I HDB["ORDER" S VDOC="HZ" Q
 ..I HDB["INVOICE" S VDOC="HB" Q
 ..I HDB["RECEIPT" S VDOC="CB" Q 
 .
 .S CMD="curl -X POST "
 .S CMD=CMD_"""https://hook.eu2.make.com/96417iexq2uttysuh061855ijyquuidl"""
 .S CMD=CMD_" -F ""file=@"_FILE2_";type=application/pdf"" -F ""clientPhone="_PELE_""" "
 .I $L(VDOC) S CMD=CMD_"-F ""documentType="_VDOC_""" " 
 .ZSY CMD
 .S DZ=$$^W4DZ
 ;
 C FL:(DELETE)
 O FL:(NEWVERSION:REWIND:WRITE)
 U FL
 W "{",!
  W """phone"":"""_PELE_""",",!
  W """media"":{",!
  W """message"":""From Delis - "_HD_""",",! 
  W """url"":"""_URL2_FL2NM_".pdf"",",!
  W """expiration"":""30d""",!
  W "}",!
 W "}",!
 C FL
 ;
 N DZ S DZ=$$^W4DZ
 N IND S IND=$O(^W4PWRCMD(DZ,99999999),-1)+1
 ;
 O FL:(REWIND:READONLY) U FL
 N A,I S I=0
 F  R A Q:$ZEOF  D 
 .S I=I+1
 .S ^[$$^W3MAIN]W4PWRCMD(DZ,IND,"CONT",I)=A
 C FL
 ;
 S CMD="curl --request POST"
 S CMD=CMD_" --url '"_URL1_"'"
 S CMD=CMD_" --header 'Content-Type:application/json'"
 S CMD=CMD_" --header 'Token:"_TOKEN_"'"
 S CMD=CMD_" --data @"_FL
 S CMD=CMD_" > "_FLOU
 ZSY CMD
 ;
PROT ;
 D PROT^W4PWRLNK(CMD)
 ;
 S IND=$O(^W4PWRCMD(DZ,99999999),-1)+1
 Q:'$$EXIST^%L1ZOS(FLOU)
 O FLOU:(REWIND:READONLY) U FLOU
 N A,I S I=0
 F  R A Q:$ZEOF  D 
 .S I=I+1
 .S ^[$$^W3MAIN]W4PWRCMD(DZ,IND,"RESP",I)=A
 C FLOU
 ;
 K %ARG("WHATSAPP")
 L -^TMPWSAPP
 Q 
 ;
 ;
GETNOMAM(HZM) ;
 N (JB,%ARG,HZM,MAM,TOTLMAM,NOMAM)
 ;;I '$$NOMAM^W4PRM Q
 N SHUL S SHUL=$$SHUL^W4HZMST(HZM)
 N TSHL S TSHL=$$TSHL^W4HZMST(HZM)
 
 I $$NCAB^W4HZMST(HZM) S TOMAM=$S(SHUL>TSHL:TSHL+$S($$^W4TIPPD($$DTK(HZM))&'$$^W4TIPCBU($$DTK(HZM)):$G(TIP),1:""),1:SHUL)
 I '$$NCAB^W4HZMST(HZM) S TOMAM=TSHL
 N DT S DT=$$^%L1DC($$DATK^W4HZMST(HZM),3)
 N AHMAM S AHMAM=$$MAMD^W4L(DT)
 ;
 S MAM=$J(TOMAM*AHMAM/(100+AHMAM),2,2)
 I '$$NOMAM^W4PRM S TOTLMAM=TOMAM-MAM Q
 ;
 D SMAM^W4DMAM(DT,HZM)
 N KMAM S KMAM=$G(@$$^W4ORD@(HZM,"KMAM"))
 S TOTLMAM=TOMAM-MAM
 I KMAM<1 D
 .S NOMAM=TOMAM-(TOMAM*KMAM)
 .S MAM=MAM*KMAM
 .S TOTLMAM=TOMAM*KMAM-MAM;;+NOMAM
 Q
 ;
 ;
DTK(HZM) ;
 Q $$^%L1DC($$DATK^W4HZMST(HZM),3)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
