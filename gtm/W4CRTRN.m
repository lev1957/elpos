W4CRTRN ; [ 06.08.25 07:42 ] [ 11.06.25 01:05 ] [ 10.06.25 08:28 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 F I=1:1:5 H 1 ; ***
 ;
 D TRANW
 ;
 S TRRES=$$SHVTRN ; ------------ !!!
 ;
 I TRRES D  ;,$$^W4SNDEMV D  ;-- ERROR
 .W "<div align=""center""><br /><br /><br />",!
 .W "<div dir="""_$$^%W1DIR_""" style=""top:"_$$^W4KF(200)_"px;width:"_$$^W4KF(400)_"px;border:2px solid black;background-color:yellow;color:black;font-weight:bold;font-size:"_$$^W3FSZ(14)_";"_$$FONTFM^W3CSS_""">",!
 .N ERRCD S ERRCD=+TRRES
 .W "<br /><br />"_$$^%W1DICT("ERROR")_" "_ERRCD_"<br /><br />",!
 .W $$H2U^%L1FRM($G(^[$$^W3MAIN]W4SHVER($$COUNTRY^W3PRM,ERRCD))),!
 .W "<br /><br />",!
 .W "</div>",!
 .W "<br /><br >",!
 .D ^W4BTN("BACK","AskCopy()","RED")
 .W "</div>",!
 ;
 I TRRES J:$$EMV^W4PRM=3 INITJ^W4POSEMV(JB) Q
 ;
 I $$^W4SNDEMV D REP(TRRES)
 ;
 U 0
 ;
 W "<div align=""center"">",!
 W "<br /><br />",!
 W "<span style=""font-size:"_$$^W3FSZ(18)_";color:green;"_$$FONTFM^W3CSS_""">"
 D
 .W $$^%W1DICT("SENDINGSUCCESSFULL"),!
 W "</span>",!
 W "<br /><br />",!
 ;
 ;;I $$NOSND^W4SNDEMV D  Q; -- 06/08/25
 I $$EMV4^W4SNDEMV,'$$OLDSND4^W4SNDEMV D  Q
 .W "<br /><br >",!
 .D ^W4BTN("BACK","AskCopy()","RED")
 .I $G(@$$^W4PRM@("MDP2SHV")) J ^W4PRNSHV(JB,$H) 
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""5"" >",!
 W "<tr style=""background-color:"_$$BGCOLOR^W4CSS_";color:white;font-size:"_$$^W3FSZ(12)_""">",!
 W " <th>"_$$^%W1DICT("DATE")_"</th>",!
 W " <th>"_$$^%W1DICT("TIME")_"</th>",!
 W " <th>"_$$^%W1DICT("AUTHNO")_"</th>",!
 W " <th>"_$$^%W1DICT("HOVA")_"</th>",!
 W " <th>"_$$^%W1DICT("ZHUT")_"</th>",!
 W " <th>"_$$^%W1DICT("NETO")_"</th>",!
 W "</tr>",!
 ;
 W "<tr style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"">",!
 W " <td align=""center"">"_DAT_"</td>",!
 W " <td align=""center"">"_TIME_"</td>",!
 W " <td>"_ASM_"</td>",!
 W " <td>"_$J(HOV,2,2)_"</td>",!
 W " <td>"_$J(ZHT,2,2)_"</td>",!
 W " <td>"_$J(HOV-ZHT,2,2)_"</td>",!
 W "</tr>",!
 W "</table>",!
 W "<br /><br >",!
 ;
 D DIVBUT
 ;
 W "</div>",!
 W "</div>",!
 ;
 I $$EMV^W4PRM=3 J INITJ^W4POSEMV(JB) ; ----- UPDATE EMV TERMINALS --------
 ;
 N DTPREV,P1DZ S P1DZ=$$^W4DZ
 S DTPREV=$O(@$$^W4REF@(P1DZ),-1) I DTPREV D
 .I '$D(@$$^W4GL("W4MNYFL")@(DTPREV)) D MNYSN(DTPREV) Q
 Q
 ;
 ;
MNYSN(DT) ;
 L +@$$^W4GL("W4MNYFL")@(DT):1
 J ^W4MNYSN(JB,DT,DT)
 S @$$^W4GL("W4MNYFL")@(DT)=$H
 L -@$$^W4GL("W4MNYFL")@(DT)
 Q
 ;
 ;
TRANL ;
 N A,N
 S TRANL=$$^W4GL("TRANL")
 ;
 S LI=$ZP(@TRANL@(999999)) Q:'LI  S:$G(^TRANL)<LI ^TRANL=LI
 ;
 S (HOV,HOVK,ZIK,ZIKK,HOVI,ZIKI)=0
 D
 .S N="" F  S N=$O(@TRANL@(LI,901,N)) Q:N=""  D
 ..S A=$G(^(N)) Q:$L(A)>200   I $E(A,7,8)<50 D
 ...S HOV=HOV+($TR($E(A,12,19)," ","")*.01)
 ...S HOVK=HOVK+($TR($E(A,20,27)," ","")*.01),HOVI=HOVI+1
 ..I $E(A,7,8)>50 D
 ...S ZIK=ZIK+($TR($E(A,12,19)," ","")*.01)
 ...S ZIKK=ZIKK+($TR($E(A,20,27)," ","")*.01),ZIKI=ZIKI+1
 ;
 I $$EMV^W4PRM D  I ('HOV&'ZIK)!('ASM) Q
 .S A=$G(@$$^W4GL("DUMP")@(IND))
 .S HOV=$P(A,"|",3)
 .S ZIK=$P(A,"|",2)
 .S ASM=$P(A,"|",5)
 ;
 S @TRANL@(LI)=$H_"^"_$G(HOV)_"^"_$G(HOVI)_"^"_$G(ZIK)_"^"_$G(ZIKI)
 S @TRANL@(LI)=@TRANL@(LI)_"^"_HOVK_"^"_ZIKK_"^"
 S $P(@TRANL@(LI),"^",10)=ASM
 S $P(@TRANL@(LI),"^",11)=DAT_" "_TIME
 S $P(@TRANL@(LI),"^",12)=$G(@$$^W4PRM@("ASH","MASOF"))
 S $P(@TRANL@(LI),"^",15)=IND
 Q:ASM=""
 S @TRANL@("ASM",ASM)=IND_"^"_LI
 Q
 ;
 ;
DIVBUT ;
 W " <div id=""divbut"" align=""center"">",!
 W "<table dir="""_$$^%W1DIR_""" >"
 W " <tr height=""40px"" >",!
 ;
 I $G(@$$^W4PRM@("SHVACSRP")) D  G DIVBUTBACK
 .S A=$$^W4DUMP(ASM_";"_DAT)
 ;
 W "  <td>"
 D ROUNDBUT^%W1JS("Print",$$^%W1DICT("BIGPRINT"),"Print()","color:green",",,,180")
 W "  </td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>"
 D ROUNDBUT^%W1JS("Print",$$^%W1DICT("CSRPRINT"),"CSRPrint('"_ASM_"','"_DAT_"')","color:darkgreen",",,,180")
 W "  </td>",!
 W "  <td>&nbsp;</td>",!
 ;
DIVBUTBACK ;
 W "  <td>"
 D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"AskCopy()","color:red",",,,60")
 W "  </td>",!
 W " </tr>",!
 W "</table>",!
 W " </div>",!
 Q
 ;
 ;
SHVTRN(STAM) ; 
 N (JB,%ARG,%REM)
 ;
 D ^W4CRKOD ; -- 06/02/19 ; -- > ERROR CODES UPDATE
 ;
 S OU="<PUSTO>"
 ;
 I $$EMV^W4PRM D  Q OU  ; ----------------- EMV !!! ------------------------
 .N RES,RESINIT,REFNUM,CREDIT,DEBET,TOTNUM,TOTHV,TOTZC
 .S (RES,REFNUM,CREDIT,DEBET,TOTNUM,TOTHV,TOTZC)=0
 .
 .;;I $$NOSND^W4SNDEMV D  Q  ; -- 6/08/25
 .I $$EMV4^W4SNDEMV,'$$OLDSND4^W4SNDEMV D  Q
 ..D ^W4EMVREP("Broadcast")
 ..S OU=+$$GETP^%W1PRM("EMVREPER")
 .
 .I $$OLDSND4^W4SNDEMV D  Q
 ..D ^W4EMVN("SEND")
 ..N RS S RS=$$GET^W4EMV4("result_code")
 ..S DEBET=$$GET("total_debit_amount")
 ..S DEBET=DEBET*.01
 ..S CREDIT=$$GET("total_credit_amount")
 ..S CREDIT=CREDIT*.01
 ..S REFNUM=$$GET("session_num")
 ..S TOTNUM=DEBET-CREDIT
 ..N RS S RS=0 I 'DEBET&'CREDIT S RS=257
 ..S OU=RS_"~"_REFNUM_"~"_$J(CREDIT,2,2)_"~"_$J(DEBET,2,2)_"~"_$J(TOTNUM,2,2)
 .
 .N A,I,FLRES
 .S FLRES=$$DIROU^W4EMVCON_"report_out"_+$H_"_"_$P($H,",",2)_"_"_$$^W4MYDVN
 .C FLRES:(DELETE)
 .ZSY "rm "_FLRES
 .S I=0
 .
 .N MASTER S MASTER=""
 .I $$EMV^W4PRM=3 S MASTER="--master-mode"
 .N ST S ST=$$DIR_"SPIShell endofday "_MASTER
 .I $$CATEST^W4PRM,$$EMVADR^W4PRM S ST=ST_" --proc-ip "_$$EMVADR^W4PRM
 .S ST=ST_" --report-format=medium --report-file="_FLRES_" 2>/dev/null"
 .N INDLV S INDLV=$TR($H,",","")
 .D DB("W4CRTRN-EMV","ST",ST)
 .;
 .ZSY ST
 .
 .D DB("W4CRTRN-EMV","ZSY",$ZSY)
 .D DB("W4CRTRN-EMV","FLRES",FLRES)
 .
 .N TMP S TMP=$$^W4MAIN("TMP") K @TMP
 .
 .D BDKERR(0)
 .
 .I $$^%L1ZOS(10,FLRES)>-1 D
 ..O FLRES:(REWIND:READONLY)
 ..S II=0
 ..F  U FLRES R A Q:$ZEOF  D
 ...S II=II+1 
 ...S @TMP@(II)=A
 ..C FLRES
 .
 .D TMP1(TMP)
 .K @TMP
 .D GLTMP1
 .N RS S RS=$S($G(@TMP1@(2))="תואקסע תומייק אל":257,1:"0")
 .S OU=RS_"~"_REFNUM_"~"_$J(CREDIT,2,2)_"~"_$J(DEBET,2,2)_"~"_TOTNUM
 .
 .;;I +REFNUM=0 D BDKERR(1) ; -- 14/11/22
 .
 .S RESINIT=$$INIT^W4POSEMV
 .N TRCNMB S TRCNMB=$$^W4TRCNMB(JB)
 .S @$$^W4GL("W4TRCNMB")=TRCNMB
 .D DB("W4CRTRN-EMV","RESINIT",RESINIT)
 ;
 ;------------------------------ NOT EMV ------------------------------
 ;
 N FL,PATHTRAN
 S PATHTRAN=$G(@$$^W4PRM@("ASH","PATHTRAN"))
 I PATHTRAN'="",$E(PATHTRAN,$L(PATHTRAN))'="/" S PATHTRAN=PATHTRAN_"/"
 S FL=PATHTRAN_"tran"_$$^W4MYDVN ; - JB
 C FL:DELETE
 O FL:(WRITE:NEWVERSION:REWIND)
 U FL
 ;
 W "<?xml version=""1.0"" encoding=""utf-8""?>",!
 ;
 W "<soap:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"""
 W " xmlns:xsd=""http://www.w3.org/2001/XMLSchema"""
 W " xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"">",!
 ;
 W " <soap:Body>",!
 W "   <DepositTransactionsEx xmlns=""http://shva.co.il/xmlwebservices/"">",!
 W "       <MerchantNumber>"_$G(@$$^W4PRM@("ASH","MASOF"))_"</MerchantNumber>",!
 W "         <UserName>"_$G(@$$^W4PRM@("ASH","USERNAME"))_"</UserName>",!
 W "         <Password>"_$G(@$$^W4PRM@("ASH","PASSWORD"))_"</Password>",!
 ;
 N I,TRANW
 D TRANW
 ;
 W "<TransArr>",!
 S I="" F  S I=$O(@TRANW@(901,I)) Q:I=""  I I D
 .N A S A=$G(^(I))
 .W "<string>"_A_"</string>",!
 W "</TransArr>",!
 ;
 W "   </DepositTransactionsEx>",!
 W "  </soap:Body>",!
 W "</soap:Envelope>",!
 ;
 C FL
 ;
 Q $$^W4SHVTRN
 ;
 ;
TRANW ;
 S TRANW=$$^W4GL("W4TRAN")
 Q
 ;
 ;
REP(TRRES) ; --------- >> ^DUMP, ^DUMP1
 D GLTMP1
 D TRANW
 K @TRANW
 D ^%S3GLSV(TRANW,$$^W4FGIB,"K")
 K @$$^W4GL("TRAN")
 D ^%S3GLSV($$^W4GL("TRAN"),$$^W4FGIB,"K")
 ;
 L +@$$^W4GL("DUMP"):2
 S IND=$O(@$$^W4GL("DUMP")@(999999),-1)+1
 S DAT=$ZD($H,"DD/MM/YEAR")
 S TIME=$ZD($H,"24:60")
 S HOV=$P(TRRES,"~",4)
 S ZHT=$P(TRRES,"~",3)
 S ASM=$P(TRRES,"~",2)
 S TN=$P(TRRES,"~",5)
 ;
 S @$$^W4GL("DUMP")@(IND)=(HOV-ZHT)_"|"_ZHT_"|"_HOV_"|"_TN_"|"_ASM_"|"_TIME_"|"_DAT
 ;;W "^DUMP("_IND_")="_@$$^W4GL("DUMP")@(IND),! ;
 ;
 I $$EMV^W4PRM D
 .I $D(@TMP1) M @$$^W4GL("DUMP")@(IND,"PC")=@TMP1
 .K @TMP1
 ;
 D ^%S3GLSV($$^W4GL("DUMP")_"("""_IND_""")",$$^W4FGIB)
 ;
 S DT=$$^%L1DC(DAT,3)
 S IND1=DT_$TR($J(TIME*3600+($P(TIME,":",2)*60),5)," ",0)_1
 S @$$^W4GL("DUMP1")@(IND1)=IND
 D ^%S3GLSV($$^W4GL("DUMP1")_"("""_IND1_""")",$$^W4FGIB)
 L -@$$^W4GL("DUMP")
 ;
 D TRANL
 ;
 S @$$^W4GL("TRANL")=$O(@$$^W4GL("TRANL")@(9999999999),-1)+1
 S @$$^W4GL("W4TRANL")=$O(@$$^W4GL("W4TRANL")@(9999999999),-1)+1
 Q
 ;
 ;
DIR(STAM) ;
 Q $$EMVDIR^W4PRM
 ;
TMP1(GL) ;
 N N1,A1,TX,VL,HD,TMP1
 D GLTMP1 K @TMP1
 S N1="" F  S N1=$O(@GL@(N1)) Q:N1=""  D
 .S A1=$G(^(N1))
 .S A1=$$CLRQ^W3SORD(A1)
 .D TMP11(A1,N1)
 Q
 ;
GLTMP1 ;
 S TMP1=$$^W4MAIN("TMP1")
 Q
 ;
TMP11(A1,N1)
 N A,A2
 S A2=$$SP1^%L1FRM(A1)
 S (TOTHV,TOTZC)=0
 I A2[":dzknq`" S REFNUM=$TR($P(A2,":")," ","")
 I A2="daeg lwy k""dq" D
 .S A=$G(@GL@(N1+1))
 .S A=$$SP1^%L1FRM(A)
 .S TOTHV=$P(A," ")
 .S DEBET=$P(A," ",2)
 I A2="zekf lwy k""dq" D
 .S A=$G(@GL@(N1+1))
 .S A=$$SP1^%L1FRM(A)
 .S TOTZC=$P(A," ")
 .S CREDIT=$P(A," ",2)
 S TOTNUM=TOTHV+TOTZC
 S @TMP1@(N1)=A1
 Q
 ;
 ;
 ; 
SVTRAN ; 
 N TRAN S TRAN=$$^W4GL("W4TRAN")
 N TRANL S TRANL=$$^W4GL("W4TRANL")
 N IND S IND=$O(@TRANL@(999999),-1)+1
 M @TRANL@(IND)=@TRAN
 K @TRAN 
 Q
 ;
BDKERR(ER) ; 
 N LASTDZ S LASTDZ=$O(@$$^W4GL("Z")@(99999),-1)
 I LASTDZ D
 .K @$$^W4GL("W4ERRTRN")@(LASTDZ)
 .;
 .I $$^%L1ZOS(10,FLRES)<0!($$SIZE^%L1ZOS(FLRES)<20)!$G(ER) D
 ..S @$$^W4GL("W4ERRTRN")@(LASTDZ)=1
 Q
 ;
DB(IND,RKV,VL)
 N H,H2 S H=+$H,H2=$P($H,",",2) 
 S ^LV(H,H2,IND,RKV)=VL 
 Q 
 ;
GET(NM) ;
 Q $$GET^W4EMV4(NM)
 ;
CRREP4(DT1,DT2)
 D ^W4EMVREP("Broadcast")
 N DAT1,DAT2,REFNUM,CREDIT,DEBET,TOTNUM
 S DAT1=$ZD(DT1,"DD.MM.YY")
 S DAT2=$S($G(DT2):$ZD(DT2,"DD.MM.YY"),1:DAT1)
 
 D ^W4REPEMV(DAT1,DAT2)
 S RS=+$$GETP^%W1PRM("EMVREPER")
 S REFNUM=$O(MBC(99999999),-1)
 S (CREDIT,DEBET,TOTNUM)=0
 I REFNUM D
 .S CREDIT=$G(MBC(REFNUM,"SUMZ"))
 .S DEBET=$G(MBC(REFNUM,"SUMH"))
 .S TOTNUM=DEBET-CREDIT
 S OU=RS_"~"_REFNUM_"~"_$J(CREDIT,2,2)_"~"_$J(DEBET,2,2)_"~"_$J(TOTNUM,2,2)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
