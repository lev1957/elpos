W4ZSTR(JB,DT,NZ)  ; [ 05.10.23 14:22 ] [ 04.10.23 10:36 ] [ 03.10.23 19:28 ] 
 ;-------------------------------------------------------
 ; PARAMETERS :
 ; ^P1PRM("ZSTR")=1
 ; ^P1PRM("ZSTR","BRANCH")=BRANCH NUMBER
 ; ^P1PRM("ZSTR","KEY")=BRANCH KEY
 ;
 ;-------------------------------------------------------
 ;
 N (JB,%ARG,%REM,DT,NZ,RES)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S RES=""
 S DT=$$^%L1DC(DT,3)
 ;
 D GETTOKEN(DT)
 ;
 I RES<0 G END
 ;
 S DT=$$^%L1DC(DT,3)
 ;
 S Z1=$$^W4GL("Z1")
 ;
 D ZTOT(DT,NZ)
 I RES<0 G END
 ;
 D PREPPAR
 D ZPAR(DT,NZ)
 ;
END Q
 ;
 ; 
FILEIN(DT,NZ,KIND) ;
 Q "/tmp/zstr"_$$BRANCH_"_"_DT_"_"_NZ_"_"_KIND_".in"
 ;
FILEOU(DT,NZ,KIND) ;
 Q "/tmp/zstr"_$$BRANCH_"_"_DT_"_"_NZ_"_"_KIND_".out"
 ; 
FLTOKEN(DT) ;
 Q "/tmp/zstr"_$$BRANCH_"_"_DT_".token"
 ; 
OPNJSN(DT,NZ,KIND) ; 
 S FILEIN=$$FILEIN(DT,NZ,KIND)
 C FILEIN:(DELETE)
 O FILEIN:(WRITE:REWIND:NEWVERSION)
 U FILEIN
 Q
 ;
 ;
ZTOT(DT,NZ) ;
 N (JB,%ARG,%REM,DT,NZ,Z1,RES,TOKEN)
 D VRM,VRM1
 ;
 S DAT=$ZD(DT,"YYMMDD")
 ;
 D OPNJSN(DT,NZ,"ztot")
 D MNY(DT,NZ)
 C FILEIN
 
 D SEND(DT,NZ,"ztot")
 Q
 ;
 ;
PREPPAR ;
 S NOCHILD=1
 D ^W4RSTGP1(DT,NZ)
 Q
 ;
 ;
ZPAR(DT,NZ) ;
 S DAT=$ZD(DT,"YYMMDD")
 ;
 D OPNJSN(DT,NZ,"zpar")
 D IT(DT,NZ)
 C FILEIN
 
 D SEND(DT,NZ,"zpar")
 Q
 ;
 ;
KEY(STAM) ;
 ;"y$10$jCYx3tTVhkCDfrCwcrrGROh4E4WaNmNV5DvSPv7NePU7o98A7UIpi$2"
 Q $G(@$$^W4PRM@("ZSTR","KEY"))
 ;
BRANCH(STAM) ;
 Q $G(@$$^W4PRM@("ZSTR","BRANCH"))
 ;
 ;
W(ST) ;
 W ST,!
 D PROT("CONT",ST)
 Q
 ;
W1(VL) ;
 W VL,!
 N SH,S1
 S S1=$$^W4MAIN("TMPS111")
 S SH=$O(@S1@(999999),-1)+1
 S @S1@(SH)=$E(VL,1,3800)
 Q
 ;
NUM(VL)
 I VL?2N.N,$E(VL)="0" Q 0
 I VL?8N.N Q 0
 I VL?."-"1N.N.".".N Q 1
 Q 0
 ;
DATZSTR(DAT) ;
 I $G(DAT)="" Q ""
 N DT S DT=$$^%L1DC(DAT,3)
 Q $ZD(DT,"YEAR-MM-DD")
 ;
TIMEZSTR(TIME) ;
 Q TIME
 ;
VRM ;
 S VRM=$$^W4MAIN("VRM")
 Q
VRM1 ;
 S VRM1=$$^W4MAIN("VRM1")
 Q
 ;
HB(TX) ;
 I '$D(TS0)!'$D(TS1) D ^%L1TS
 S TX=$$INVH^%L1FRM(TX)
 S TX=$TR(TX,"\]},","/   ")
 I TX["""" S TX=$$RPL^%L1FRM(TX,"""","\""")
 Q $TR(TX,TS0,TS1)
 ;
 ;
SEND(DT,NZ,KIND) ;
 N (JB,%ARG,%REM,DT,NZ,KIND,TOKEN,RES)
 ;
 N FILEIN S FILEIN=$$FILEIN(DT,NZ,KIND)
 C FILEIN
 S URL=""
 I KIND="zpar" S URL=$G(@$$^W4PRM@("ZSTR","URLPAR"))
 I KIND="ztot" S URL=$G(@$$^W4PRM@("ZSTR","URLTOT"))
 Q:'$L($G(URL))
 ;
 N FLOU S FLOU=$$FILEOU(DT,NZ,KIND)
 N FLIN S FLIN=FILEIN_".utf"
 ;
 ZSY "iconv -c -f cp1255 -t utf-8 "_FILEIN_" -o "_FLIN
 ;
 ZSY "rm "_FLOU
 I URL'["https:" S URL="https://"_URL
 S CMD="curl -s """_URL_""" -X POST -d@"_FLIN
 S CMD=CMD_" -w ""%{http_code}"" "
 S CMD=CMD_" -H ""Content-Type:application/json"" "
 S CMD=CMD_" -H ""authorization: Bearer "_TOKEN_""" "
 S CMD=CMD_" >> "_FLOU
 D PROT("CMD",CMD)
 ;
 S FLCMD=$P(FLIN,".")_".cmd" 
 D DoCMD(FLCMD,CMD)
 ;
 I $ZSY S RES="-_$ZSY_";ERROR "_$ZSY Q 
 I '$$EXIST^%L1ZOS(FLOU) S RES="-.4;NOANSWER" Q
 ;
 C FLOU
 O FLOU:(REWIND:READONLY)
 U FLOU  
  R OU 
 C FLOU
 D PROT("OU",OU)
 ;
 S RES=OU
 I RES=200 S RES="OK"
 Q
 ;
 ;
PROT(IND,VL)
 N H S H=+$H
 N SH S SH=$O(@$$^W4GL("W4ZSTRPR")@(H,99999),-1)+1
 ;
 I $E(IND,1,4)="CMD1" D  Q
 .S @$$^W4GL("W4ZSTRPR")@(H,SH,IND)=$E(VL,1,3800)
 .S @$$^W4GL("W4ZSTRPR")@(H,SH,"ZSY")=$ZSY
 ;
 S @$$^W4GL("W4ZSTRPR")@(H,SH,IND)=$E(VL,1,3800)
 Q
 ;
 ;
DoCMD(FLCMD,ST) ;
 O FLCMD:(NEWVERSION:REWIND) U FLCMD
  W ST
 C FLCMD
 S CMD="/bin/sh "_FLCMD
 ZSY CMD
 D PROT("CMD1",CMD)
 Q
 ;
 ;
MNY(DT,NZ) ;
 N (JB,%ARG,DT,NZ,TOKEN,RES)
 S DAT=$ZD(DT,"YYMMDD")
 S GLZ1=$$^W4GL("Z1")
 S BRANCH=$G(@$$^W4PRM@("ZSTR","BRANCH"))
 S DATE=$$DATE(DT,NZ)
 ;
 F J="F","G","V","H" D 
 .S Z(J)=$G(@GLZ1@(DAT,NZ,J,1))
 .S Z(J_"#")=$G(@GLZ1@(DAT,NZ,J_"#",1))
 .F J1="S","W","L","T" D
 ..S Z(J_J1)=$G(@GLZ1@(DAT,NZ,J_J1,1))
 ..S Z(J_J1_"#")=$G(@GLZ1@(DAT,NZ,J_J1_"#",1))
 ;
 F J="MIN","MIN2" D 
 .S Z(J)=$G(@GLZ1@(DAT,NZ,J,1))
 ;
 S TOT=$G(Z("F"))+$G(Z("G"))+$G(Z("V"))+$G(Z("H"))
 S TOTQ=$G(Z("F#"))+$G(Z("G#"))+$G(Z("V#"))+$G(Z("H#"))
 ;
 S REST=$G(Z("FS"))+$G(Z("FW"))+$G(Z("GS"))+$G(Z("GW"))+$G(Z("VS"))+$G(Z("VW"))+$G(Z("HW"))
 S RESTQ=$G(Z("FS#"))+$G(Z("FW#"))+$G(Z("GS#"))+$G(Z("GW#"))+$G(Z("VS#"))+$G(Z("VW#"))+$G(Z("HW#"))
 ;
 S DLV=$G(Z("FL"))+$G(Z("GL"))+$G(Z("VL"))+$G(Z("HL"))
 S DLVQ=$G(Z("FL#"))+$G(Z("GL#"))+$G(Z("VL#"))+$G(Z("HL#"))
 ;
 S TAW=$G(Z("FT"))+$G(Z("GT"))+$G(Z("VT"))+$G(Z("HT"))
 S TAWQ=$G(Z("FT#"))+$G(Z("GT#"))+$G(Z("VT#"))
 ;
 I '$$^W4TIPPD(DT) D
 .S TOT=TOT-$G(Z("T"))
 ;
 S TIPS=$J($G(Z("T")),2,2)
 S TOT=$J(TOT,2,2)
 S DISC=$G(Z("MIN"))+$G(Z("MIN2"))
 ;
 S ST="{" D W(ST)
 S ST="""allBranchZ"" : [" D W(ST)
 S ST="{" D W(ST)
 S ST="""branchId"" : """_BRANCH_"""," D W(ST)
 S ST="""date"": """_DATE_"""," D W(ST)
 S ST="""zNum"" :"""_NZ_"""," D W(ST)
 S ST="""zTotal"":"_$$LMAM(TOT,DT)_"," D W(ST)
 ;
 ;;W """zNumberOfOrders"":"_TOTQ_",",!
 ;;W """zPriceTables"":"_REST_",",!
 ;;W """zNumTables"":"_RESTQ_",",!
 ;;W """zPriceTakeAway"":"_TAW_",",!
 ;;W """zNumTakeAway"":"_TAWQ_",",!
 ;;W """zChequeTotal"":"_CHECKS_",",!
 ;;W """zCashTotal:"":"_CASH_",",!
 ;;W """CreditTotal"":"_CA_",",!
 ;;W """reductions"":"_DISC
 ;
 S ST="""tips"":"_TIPS D W(ST)
 S ST="}" D W(ST)
 S ST="]" D W(ST)
 S ST="}" D W(ST)
 Q
 ;
 ;
IT(DT,NZ) ;
 N (JB,%ARG,%RE,DT,NZ,VRM,TOKEN,RES)
 D ^%L1TS
 S DATE=$$DATE(DT,NZ)
 D VRM
 ;
 S ST="{" D W(ST)
 S ST="""allBranchSale"": [" D W(ST)
  ;
  S NP=0
  S PAR="" F  S PAR=$O(@VRM@("PAR",PAR)) Q:PAR=""  D
  .S NP=NP+1
  .S PAR1=$$SHEM^W4P(PAR) I PAR1="" S PAR1="NONAME"
  .S PAR1=$$RPL^%L1FRM(PAR1,"""","\""")
  .S PAR1=$$RPL^%L1FRM(PAR1,"'","\'")
  .S PAR1=$TR(PAR1,TS0,TS1)
  .S DEP=$$DEP^W4P(PAR)
  .S SUG=$$SUG^W4P(PAR)
  .S QN=$G(@VRM@("PAR",PAR,"QN"))
  .S SUM=$G(@VRM@("PAR",PAR,"SUM"))
  .S SUM=$$LMAM(SUM,DT)
  .S MH=0 I QN S MH=$J(SUM/QN,2,2)
  . 
  .S ST="{" D W(ST)
  .S ST=" ""branchId"":"""_$$BRANCH_"""," D W(ST)
  .S ST=" ""zNum"" :"""_NZ_"""," D W(ST)
  .S ST=" ""valueDate"":"""_DATE_"""," D W(ST)
  .S ST=" ""itemCode"":"""_PAR_"""," D W(ST)
  .S ST=" ""itemName"":"""_PAR1_"""," D W(ST)
  .S ST=" ""itemCount"":"_QN_"," D W(ST)
  .S ST=" ""itemTotal"":"_SUM_"," D W(ST)
  .S ST=" ""itemPrice"":"_MH D W(ST)
  .S ST="}" D W(ST)
  .I $O(@VRM@("PAR",PAR))'="" D W(",")
  .;;W " ""itemLine"":"_NP_",",!
  .;;W " ""itemKind"":"""_DEP_""",",!
  .;;W " ""itemClass"":"""_SUG_"""",!
  S ST="]" D W(ST)
 S ST="}" D W(ST)
 Q
 ;
 ;
LMAM(VL,DT) ;
 N AHMAM
 S AHMAM=$$MAMD^W4L(DT)
 S VL=VL*100/(100+AHMAM)
 Q $J(VL,2,2)
 ;
DATE(DT,NZ) ;
 N Z1,DAT S Z1=$$^W4GL("Z1")
 S DAT=$ZD(DT,"YYMMDD")
 N DAT1 S DAT1=$ZD(DT,"DD.MM.YY")
 N A S A=$G(@Z1@(DAT,NZ))
 ;;N DAT1 S DAT1=$P(A,"\")
 N TIM1 S TIM1=$P($P(A,"\",2),"^")
 N YY,MM,DD
 S DD=$P(DAT1,".",1)
 S MM=$P(DAT1,".",2)
 S YY=$P(DAT1,".",3)
 ;;Q $$DATZSTR($H)_"T"_$$T^%L1TIME($P($H,",",2))_":00.000Z"
 ;;Q "20"_YY_"-"_MM_"-"_DD_"T"_TIM1_":00.000Z"
 Q "20"_YY_"-"_MM_"-"_DD_"T00:00:00.000Z"
 ;
 ;
GETTOKEN(DT) ;
 N (JB,%ARG,DT,NZ,TOKEN,RES)
 S USER=$G(@$$^W4PRM@("ZSTR","USER"))
 S PASSWORD=$G(@$$^W4PRM@("ZSTR","PSW"))
 S URLTOKEN=$G(@$$^W4PRM@("ZSTR","URLTOKEN"))
 ;
 S FLTOKEN=$$FLTOKEN(DT)
 ZSY "rm "_FLTOKEN
 ;
 S CMD="curl -s -H ""Content-Type: application/x-www-form-urlencoded"" "  
 S CMD=CMD_" -X POST """_URLTOKEN_""" "
 S CMD=CMD_" -d ""grant_type=password&username="_USER_"&password="_PASSWORD_"""" 
 S CMD=CMD_" -o "_FLTOKEN
 ;;ZSY CMD
 ;
 D PROT("NEW",$TR($J("",30)," ","-")_" "_$ZD($H,"DD.MM.YY 24:60"))
 D PROT("CMDTKN",CMD)
 ;
 S FLCMD=FLTOKEN_".cmd"
 D DoCMD(FLCMD,CMD)
 ;
 I $ZSY S RES="-.1;TOKENERROR "_$ZSY Q 
 I '$$EXIST^%L1ZOS(FLTOKEN) S RES="-.2;TOKENNOTCREATED" Q
 ;
 C FLTOKEN
 O FLTOKEN:(REWIND:READONLY)
 U FLTOKEN  
  R TOKEN 
 C FLTOKEN
 ;
 D PROT("TOKENRSP",TOKEN)
 ;
 S TOKEN=$P(TOKEN,"access_token"":""",2)
 S TOKEN=$P(TOKEN,"""")
 I TOKEN="" S RES="-.3;TOKENISWRONG"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
