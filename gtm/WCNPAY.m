WCNPAY(HZM,COMP,CARD,ASRL0,ASRL) ; [ 17.06.26 11:00 ] [ 16.11.25 14:48 ] [ 13.08.24 09:35 ] 
 N (JB,%ARG,%REM,HZM,COMP,CARD,ASRL,ASRL0,RES)
 ;;S ^AA("WCNPAY",HZM,"ASRL0")=ASRL0
 ;;S ^AA("WCNPAY",HZM,"ASRL")=ASRL
 I '$G(ASRL),$G(ASRL0) S ASRL=ASRL0
 ;
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S SEC=$P($H,",",2)
 S DOP=HZM_"-"_SEC
 ;
 D OPFL("cibn") ; --> O FL U FL
 ;
 D HEADER
 D BODY
 D FOOTER
 ;
 C FL
 ;
 D SEND(FL,"AddOrder-"_HZM_"-"_COMP_"-"_CARD_"-"_ASRL0_"-"_ASRL)
 Q
 ;
 ;
OPFL(PREF) ;
 S FL=$$FL(PREF)
 C FL:DELETE
 O FL:(WRITE:NEWVERSION:REWIND:GROUP="rw")
 U FL
 Q
 ;
HEADER ;
 W "<?xml version=""1.0"" encoding=""utf-8""?>",!
 W "<soap:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" "
 W "xmlns:xsd=""http://www.w3.org/2001/XMLSchema"" "
 W "xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"">",!
 W " <soap:Body>",!
 Q
 ;
BODY ;
 W "<AddOrder xmlns=""www.cibusnet.co.il"">",!
 W " <restaurantID>"_$$REST_"</restaurantID>",!
 W " <posID>"_$$POSID_"</posID>",!
 W " <companyCode>"_+COMP_"</companyCode>",!
 W " <companyCard>"_CARD_"</companyCard>",!
 W " <vatFreePrice>"_$S($$MAM^W4PRM:0,1:ASRL)_"</vatFreePrice>",!
 W " <price>"_ASRL0_"</price>",!
 W " <budget></budget>",!
 W " <orderID>0</orderID>",!
 W " <companyName></companyName>",!
 W " <outCompanyCard></outCompanyCard>",!
 W " <errorMessage></errorMessage>",!
 W "</AddOrder>",!
 Q
 ;
REST() ;
 N REST 
 S REST=$G(@$$^WCG@("RID"))
 Q REST
 ;
POSID() ;
 N POSID
 S POSID=$G(@$$^WCG@("PID"))
 Q POSID
 ;
 ;
FOOTER ;
 W "</soap:Body>",!
 W "</soap:Envelope>",!
 Q
 ;
 ;
SEND(FL,FUNC) ;
 N (JB,%ARG,%REM,FL,FUNC,TMP,RES)
 S FLDATA=FL_"utf-8"
 ZSY "iconv -c -f cp1255 -t utf-8 "_FL_" -o "_FLDATA
 ;
 I FUNC["-" S HZM=$P(FUNC,"-",2)
 I FUNC["AddOrder" D
 .S HZM=$P(FUNC,"-",2)
 .S COMP=$P(FUNC,"-",3)
 .S CARD=$P(FUNC,"-",4)
 .S ASRL0=$P(FUNC,"-",5)
 .S ASRL=$P(FUNC,"-",6)
 .I $G(ASRL0),$G(ASRL)="" S ASRL=ASRL0
 .S FUNC=$P(FUNC,"-")
 ;
 S HD1="Content-Type:text/xml"
 S HD2="SOAPAction:www.cibusnet.co.il/"_$P(FUNC,"-")
 ;
 S URL="https://poslb.mysodexo.co.il/poswebservice/posws.asmx" ; ***
 I $$^W4DZ>$$^%L1DC("200924",3) S URL="https://api.poslb.pluxee.co.il/poswebservice/posws.asmx"
 ;
 S DIR=$$DIR
 ;
 S FLOU=$$DIR_"cibnou"_"-"_$P(FL,"-",2,20)
 ;
 S H=$$DT
 N GLPROT,NP S GLPROT=$$^W4GL("WCNPR")
 ;
 S ST="curl "
 S ST=ST_" -L -X POST -m 30 -s """_URL_""" "
 S ST=ST_" -H """_HD1_""" "
 S ST=ST_" -H """_HD2_""" "
 S ST=ST_" -d@"_FLDATA
 S ST=ST_" -o "_FLOU
 ;;S ST=ST_" --format xmllint"
 ;
 S FLCMD=$$DIR_"cibncmd"_"-"_$P(FL,"-",2,20)
 ;
 O FLCMD:(WRITE:NEWVERSION:REWIND:GROUP="rw")
 U FLCMD
  W ST
 C FLCMD
 ;
 S CMD="/bin/sh "_FLCMD
 ZSY CMD
 ;
 ;;ZSY "rm -f "_FLCMD ; ***
 ;
 N HZ S HZ=+$G(HZM)
 S NP=$O(@GLPROT@(H,99999),-1)+1
 S @GLPROT@(H,NP)=$ZD($H,"DD.MM.YY 24:60")_" "_$TR($J("",30)," ","-")_"\"_$G(HZM)
 S @GLPROT@(H,NP,"A_ST")=ST
 S @GLPROT@(H,NP,"CMD")=CMD
 S @GLPROT@(H,NP,"CMD","ZSY")=$ZSY
 ;
 S TMP=$$^W4MAIN("TMP") K @TMP
 S K=0
 I $$EXIST^%L1ZOS(FL) D
 .C FL O FL:(REWIND:READONLY)
 .F  U FL R A Q:$ZEOF  D 
 ..S K=K+1,@TMP@(K)=A
 .C FL
 ;
 M @GLPROT@(H,NP,"CONT")=@TMP
 ;
 S TMP=$$^W4MAIN("TMP") K @TMP
 S K=0
 ;
 I $$EXIST^%L1ZOS(FLOU) D
 .C FLOU O FLOU:(REWIND:READONLY)
 .I FUNC'["LoadComp",FUNC'["GetPOSDet" D
 ..F  U FLOU R A Q:$ZEOF  D 
 ...S K=K+1,@TMP@(K)=A
 ..
 .I FUNC["LoadComp" D READCOMP
 .I FUNC["GetPOSDet" D READPOS
 .
 .C FLOU
 .;;ZSY "rm -f "_FLOU ; ***
 .M @GLPROT@(H,NP,"RESP")=@TMP
 .;
 .N NC,TAG
 .;
 .I $G(HZM)>0,FUNC["AddOrder" D PAYCIB(HZM,CARD,COMP,ASRL)
 .I FUNC["CancelOrder" D CNCCIB(FUNC)
 ;
 K @TMP Q
 ;
 ;
FL(PREF)
 N DV,DZ
 S DV=$$^W4MYDVN
 S DZ=$$^W4DZ
 Q $$DIR_PREF_"-"_DZ_"-"_DV_"-"_DOP
 ;
DT() ;
 Q +$H ;;$$^W4DZ 
 ;
 ;
LOAD ;
 N (JB,%ARG,%REM,RES)
 S DOP=""
 D OPFL("cibnld") ; --> O FL U FL
 D HEADER
 ;
 W "<LoadCompanies1255 xmlns=""www.cibusnet.co.il"">",!
 W " <restaurantID>"_$$REST_"</restaurantID>",!
 W " <posID>"_$$POSID_"</posID>",!
 W "  <companyCodeList>",!
  F I=1:1:100 W "<int>0</int>",!
 W "  </companyCodeList>",!
 ;
 W "<companyNameList>",!
  F I=1:1:100 W "<string xsi:nil=""true"" />",!
 W "</companyNameList>",!
 ; 
 W "<isCMBPrefix>false</isCMBPrefix>",!
 W "<listItemsCount>0</listItemsCount>",!
 ;
 W "</LoadCompanies1255>",!
 D FOOTER
 C FL
 D SEND(FL,"LoadCompanies1255")
 Q
 ;
 ;
POS ;
 N (JB,%ARG,%REM)
 S DOP=""
 D OPFL("cibnpos") ; --> O FL U FL
 D HEADER
 ;
 W "<GetPOSDetails xmlns=""www.cibusnet.co.il"">",!
 W " <restaurantID>"_$$REST_"</restaurantID>",!
 W " <posID>"_$$POSID_"</posID>",!
 W "  <posDetails>",!
  F I=1:1:7 W "<string></string>",!
 W "  </posDetails>",!
 ;
 W "<errorMessage></errorMessage>",!
 ;
 W "</GetPOSDetails>",!
 D FOOTER
 C FL
 D SEND(FL,"GetPOSDetails")
 Q
 ;
 ;
CNC(HZM,INDASR,HZMNEW) ;
 N (JB,%ARG,%REM,HZM,INDASR,HZMNEW,RES)
 S RES=-.1
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S SEC=$P($H,",",2)
 S DOP=HZM_"-"_SEC
 S A=$G(@$$^W4ORD@(HZM,"CB","ASR",INDASR))
 I A="" S RES="-1*NODATA" Q
 S ORDID=$P(A,"*",27) I 'ORDID S RES="-2*NOTORDID" Q
 S SUM=$P(A,"*",4)
 ;
 D OPFL("cibncnc") ; --> O FL U FL
 ;
 D HEADER
 ;
 W "<CancelOrder xmlns=""www.cibusnet.co.il"">",!
 W "   <restaurantID>"_$$REST_"</restaurantID>",!
 W "   <posID>"_$$POSID_"</posID>",!
 W "   <orderID>"_ORDID_"</orderID>",!
 ;;W "   <price>"_$J(SUM,2,2)_"</price>",!
 W "</CancelOrder>",!
 ;
 D FOOTER
 ;
 C FL
 ;
 D SEND(FL,"CancelOrder-"_HZM_"-"_INDASR_"-"_HZMNEW)
 Q
 ;
 ;
PAYCIB(HZM,CARD,COMP,ASRL) ;
 N NC,K,A,TAG,VL,RKV,XMLARR,CIBORD
 ;
 S NC=$O(@$$^W4ORD@(HZM,"CIBN",9999),-1)+1
 S @$$^W4ORD@(HZM,"CIBN",NC)=$H_"\"_$ZD($H,"DD.MM.YY 24:60")
 ;
 D GETRKV(TMP)
 ;
 M @$$^W4ORD@(HZM,"CIBN",NC)=XMLARR
 ;
 S RES=$G(@$$^W4ORD@(HZM,"CIBN",NC,"ADDORDERRESULT"))
 ;
 I RES=0 D
 .S CIBORD=$G(@$$^W4ORD@(HZM,"CIBN",NC,"ORDERID")) Q:'CIBORD
 .D PAY(HZM,CARD,COMP,CIBORD,ASRL)
 .D PUT^%W1PRM("ER","0*OK")
 ;
 I RES D
 .N ERMSG
 .D 
 ..I $D(@$$^W4GL("KODCIB")@(RES)) S ERMSG=^(RES) Q
 ..S ERMSG=$G(@$$^W4ORD@(HZM,"CIBN",NC,"ERRORMESSAGE"))
 ..S ERMSG=$$FUNC^%UCASE(ERMSG)
 .S RES=RES_"*!"_ERMSG
 .D PUT^%W1PRM("ER",RES)
 Q  ;
 ;
 ;
PAY(HZM,CARD,COMP,CIBORD,ASR) ;
 N (JB,%ARG,%REM,HZM,CARD,COMP,CIBORD,ASR)
 Q:'$G(ASR)
 S ITRA=$$ITRA^W4HZMST(HZM)
 S VT=7
 I $$GET^W4TMPPAY(VT,"TOPAY") S ITRA=$$GET^W4TMPPAY(VT,"TOPAY")
 S CIBCARD=CARD
 S CIBCID=COMP
 S NC=$O(@$$^W4ORD@(HZM,"CIBN",9999),-1) Q:'NC
 S HZMLK=$G(@$$^W4ORD@(HZM,"CIBN",NC,"ORDERID"))
 S (LKHN,CUSN)=$$^W4CIBLKH
 S (LKAH,LKHNH)=0
 S (HRA,LKHR)=""
 ;
 I $$TOOMUCH^W4PAYKB(ASR,HZM,ITRA) D
 .S TIPAS=ASR-ITRA
 .D PUT^W4TMPPAY(4,"TIPAS",TIPAS)
 ;
 D ^W4ASR
 K @$$^W4ORD@(HZM,"S") ; -- ???
 Q  ;
 ;
 ;
GETRKV(TMP) ;
 N (JB,TMP,XMLARR)
 F K=1:1 Q:'$D(@TMP@(K))  D
 .S A=$$SPA^%L1FRM($G(^(K)))
 .D GETRKV1(A)
 Q
 ;
 ;
CNCCIB(FUNC)
 N (JB,FUNC,RES)
 S HZMBIT=$P(FUNC,"-",2) I 'HZMBIT S RES="-3*NOORD" Q
 S IND=$P(FUNC,"-",3) I 'IND S RES="-4*NOINDASR" Q
 S HZMNEW=$P(FUNC,"-",4)
 S FUNC=$P(FUNC,"-") I FUNC="" S RES="-5*NOFUNC" Q
 ;
 S TMP=$$^W4MAIN("TMP")
 ;
 S A=$G(@$$^W4ORD@(HZMBIT,"CB","ASR",IND))
 S CIBCARD=$P(A,"*",15)
 S COMP=$P(A,"*",16)
 S ASRL=$P(A,"*",4)
 ; 
 S NC=$O(@$$^W4ORD@(HZMNEW,"CIBN",9999),-1)+1
 S @$$^W4ORD@(HZMNEW,"CIBN",NC)=$H_"\"_$ZD($H,"DD.MM.YY 24:60")
 ;
 D GETRKV(TMP)
 ;
 M @$$^W4ORD@(HZMNEW,"CIBN",NC)=XMLARR
 ;
 S RES=$G(@$$^W4ORD@(HZMNEW,"CIBN",NC,"CANCELORDERRESULT"))
 ;
 I RES,$G(HZMNEW) D
 .N ERMSG S ERMSG=$G(@$$^W4ORD@(HZMNEW,"CIBN",NC,"ERRORMESSAGE"))
 .S ERMSG=$$FUNC^%UCASE(ERMSG)
 .S RES=RES_"*"_ERMSG
 .D PUT^%W1PRM("ERMSG",";! "_RES)
 Q
 ;
 ;
GETRKV1(A) ;
 N (JB,A,XMLARR)
 S BG=0
GETRKVC S BG=$F(A,"<",BG) 
 I BG<1 Q
 I $E(A,BG)'?1A S BG=BG+1 G GETRKVC
 S TG=$P($E(A,BG,BG+255),">")
 I $E(TG,$L(TG))="/" S BG=BG+1 G GETRKVC
 I TG[" "!(TG[":") S BG=BG+1 G GETRKVC
 I TG="" G GETRKVC
 S FIN=$F(A,"</"_TG_">",BG)
 S B=$E(A,BG-1,FIN-1)
 S VL=$P(B,"<"_TG_">",2)
 S VL=$P(VL,"</"_TG_">")
 S TGH=$$FUNC^%UCASE(TG)
 I $L(TGH),FIN>0 S XMLARR(TGH)=VL
 I 'FIN S BG=BG+1 G GETRKVC
 S BG=FIN I BG>0 G GETRKVC
 Q
 ;
DIR() ;
 Q "/tmp/"
 ;
PRSLN(ST) ;
 N J,K,ST1 S K=0,J=0,ST1=""
PRSLNC ; 
 S J=J+1
 S ST1=ST1_$E(ST,J)
 I $E(ST,J)="<",$E(ST,J+1)="/" D
 .F J1=J+1:1:$L(ST) S ST1=ST1_$E(ST,J1) Q:$E(ST,J1)=">"
 .S J=J1
 .S K=K+1,@TMP@(K)=ST1,ST1=""
 I J<$L(ST) G PRSLNC
 I $L(ST1) S K=K+1,@TMP@(K)=ST1,ST1=""
 Q
 ;
 ;
READCOMP ;
 N (JB,%ARG,TMP,FLOU,RES)
 N ST S ST=""
 F  U FLOU R *A:.5 Q:$ZEOF  Q:A<0  D 
 .S ST=ST_$C(A)
 D PRSLN(ST)
 S PR=0,SH=0
 
 F K=1:1 Q:'$D(@TMP@(K))  D 
 .S A=$G(^(K))
 .I A["companyCodeList" S PR=1
 .I A["/companyCodeList" S PR=0,SH=0
 .I A["companyNameList" S PR=2
 .I A["/companyNameList" S PR=0,SH=0
 .
 .I A["LoadCompanies1255Result" D
 ..S RES=$P(A,"<LoadCompanies1255Result>",2)
 ..S RES=$P(RES,"</LoadCompanies1255Result>")
 .
 .I A["<int>",PR=1 D
 ..S VL=$P($P(A,"<int>",2),"</int>") Q:VL=0
 ..S SH=SH+1,MC(SH)=VL
 .
 .I A["<string>",PR=2 D
 ..N VL,VL1 S VL=$P($P(A,"<string>",2),"</string>"),VL1=""
 ..S VL=$$FUNC^%UCASE(VL)
 ..N J F J=1:1:$L(VL) D
 ...I $A(VL,J)=215 S VL1=VL1_$C($A(VL,J+1)-48),J=J+1 Q
 ...S VL1=VL1_$E(VL,J)
 ..S VL1=$$INVH^%L1FRM(VL1)
 ..S SH=SH+1,MCNM(SH)=VL1
 
 S SH="" F  S SH=$O(MC(SH)) Q:SH=""  I $G(MC(SH)) D
 .S @$$^WCCMP@(MC(SH))=$G(MCNM(SH))
 Q
 ;
 ; 
READPOS ;
 N (JB,%ARG,TMP,FLOU,RES)
 N ST S ST=""
 F  U FLOU R *A:.5 Q:$ZEOF  Q:A<0  D 
 .S ST=ST_$C(A)
 D PRSLN(ST)
 S PR=0,SH=0
 
 F K=1:1 Q:'$D(@TMP@(K))  D 
 .S A=$G(^(K))
 .I A["posDetails" S PR=1
 .I A["/posDetails" S PR=0,SH=0
 .
 .I A["<string>",PR=1 D
 ..N VL,VL1 S VL=$P($P(A,"<string>",2),"</string>"),VL1=""
 ..S VL=$$FUNC^%UCASE(VL)
 ..N J F J=1:1:$L(VL) D
 ...I $A(VL,J)=215 S VL1=VL1_$C($A(VL,J+1)-48),J=J+1 Q
 ...S VL1=VL1_$E(VL,J)
 ..S VL1=$$INVH^%L1FRM(VL1)
 ..S SH=SH+1,MCNM(SH)=VL1
 ;
 S @$$^WCG@("RSNAME")=$G(MCNM(1))
 S @$$^WCG@("RSADDR")=$G(MCNM(2))
 S @$$^WCG@("RSPHONE")=$G(MCNM(3))
 S @$$^WCG@("HEAD")=$G(MCNM(4))
 S @$$^WCG@("APP")=$G(MCNM(5))
 S @$$^WCG@("RCOPY")=$G(MCNM(6))
 S @$$^WCG@("RETRY")=$G(MCNM(7))
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
