W4REPTRH ; [ 11.10.21 08:48 ] [ 09.09.21 11:39 ] [ 14.08.20 08:27 ] 
 N (JB,%ARG,%REM)
 I $G(%ARG("SHOW"))=0 Q
 I '$D(%ARG("MEDAT"))!'$D(%ARG("ADDAT")) W "A RANGE NOT DEFINED !" Q
 I $G(%ARG("REPTRH"))="" S %ARG("REPTRH")=3
 ;
 S %ARG("KNDO")="ALL"
 S %ARG("MKR")="ALL"
 S %ARG("SUGTS")="ALL"
 S %ARG("NOSENDEDORDS")=($G(%ARG("REPTRH"))'=2)
 S %ARG("SENDEDORDS")=1
 S %ARG("NOPAIDORDS")=1
 S %ARG("PAIDORDS")=1
 S %ARG("DELETEDORDS")=0
 S %ARG("FUTUREORDS")=($G(%ARG("REPTRH"))'=2)
 S %ARG("BIDS")=+$G(%ARG("HZMH"))
 S %ARG("SHOWTAW")=1
 S %ARG("TIMESORT")=2
 S %ARG("ASCENDING")=1
 I $G(%ARG("SIK"))="" S %ARG("SIK")=1
 ;
 ;;M ^AA("W4REPTRH","ARG")=%ARG
 ;
 S GLVIB=$$^W4MAIN("VIB")
 K @GLVIB
 ;
 W "<div id=""excel""></div>",!
 D ^W4DLVORD(4)
 ;
 S DT1=$$^%L1DC(%ARG("MEDAT"),3)
 S DT2=$$^%L1DC(%ARG("ADDAT"),3)
 ;
 S %ARG("RKZ")=1
 ;
 N COD S COD="DEP"_DT2
 S FLCSV=$$FLCSV^W4MAAZAN(COD)
 D EXOP^W4MAAZAN(FLCSV)
 D PUT^%W1PRM("FLCSV",FLCSV)
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
  I '$G(%ARG("ITEMS")) D
  .D DEPREP^W4MAAZAN
  I $G(%ARG("ITEMS")) D
  .D REPIT(DT1,DT2)
 W "</div>",!
 ;
 Q
 ;
INIT ;
 D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))
 Q
 ;
 ;
REPIT(DT1,DT2) ; 
 N (DT1,DT2,JB,%ARG,%REM,RKZ,DAYS,PRMONTH)
 K @$$^W4MAIN("VRM")
 ;
 S SORT=+$G(%ARG("SORT"))
 ;
 S HZ="" F  S HZ=$O(@$$^W4MAIN("VIB")@(HZ)) Q:HZ=""  D
 .S HZM=$$SPA^%L1FRM($E(HZ,10,18)) Q:'$D(@$$^W4ORD@(HZM))
 .I $$HZM^W4MSD(HZM) Q
 .I $$^W4HZMH(HZM) Q
 .I $$I^W4PIZUL(HZM) Q
 .N DAT S DAT=$$TRH^W4HZMST(HZM)
 .I DAT="" S DAT=$$DATK^W4HZMST(HZM)
 .S DT=$$^%L1DC(DAT,3)
 .I $G(DAYS),'$E(DAYS,$$^%L1DC(DT,8)) Q
 .D PRTSUMHZ(DT,HZM)
 ;
 F DT=DT1:1:DT2 D
 .S HZM="" F  S HZM=$O(@$$^W4REF@(DT,HZM)) Q:HZM=""  I $$HZM^W4MSD(HZM) D
 ..N DAT S DAT=$$TRH^W4HZMST(HZM)
 ..I DAT="" S DAT=$$DATK^W4HZMST(HZM)
 ..S DT=$$^%L1DC(DAT,3)
 ..I $G(DAYS),'$E(DAYS,$$^%L1DC(DT,8)) Q
 ..D PRTSUMHZ(DT,HZM)
 ;
 S DAF=1
 S RSIZE=33
 S (SQN,SSUM,SSUMLM)=0
 ;
 W "<select id=""sort"" onChange=""Sort()"" >",!
  W "<option value=""0"" "_$$SELSORT(0)_">"
   W $$^%W1DICT("SORTPERITEMCODE")
  W "</option>",!
  W "<option value=""1"" "_$$SELSORT(1)_">"
   W $$^%W1DICT("SORTPERQN")
  W "</option>",!
  W "<option value=""2"" "_$$SELSORT(2)_" >"
   W $$^%W1DICT("SORTPERSUM")
  W "</option>",!
 W "</select>",!
 W "<br><br>",!
 ;
 D KOT
 S VRM=$$^W4MAIN("VRM")
 ;
 I SORT D
 .S VRM1=$$^W4MAIN("VRM1") K @VRM1
 .S N="" F  S N=$O(@VRM@("PRT",N)) Q:N=""  D
 ..S A=$G(^(N))
 ..S QN=$P(A,"\"),SUM=$TR($J($P(A,"\",2),2,2),".","")
 ..S PREF=$S(SORT=1:$J(QN,10),1:$J(SUM,10))
 ..S @VRM1@("PRT",PREF_N)=$G(@VRM@("PRT",N))
 .;
 .K @VRM@("PRT")
 .M @VRM@("PRT")=@VRM1@("PRT")
 .K @VRM1@("PRT")
 ;
 S N1="",K=0 F I=1:1 S N1=$O(@VRM@("PRT",N1)) Q:N1=""  D
 .S A=$G(^(N1)),K=K+1
 .S N=N1
 .I SORT S N=$TR($E(N1,11,20)," ","")
 .I K>RSIZE D PEREH S K=0
 .S QN=$P(A,"\"),SUM=$P(A,"\",2),SUMLM=$P(A,"\",3)
 .W "<tr>"
 . W "<td>"_N_"</td>"
 . W "<td>"_$$H2U^%L1FRM($$SHEM^W4P(N))_"</td>"
 . W "<td>"_QN_"</td><td>"_$J(SUM,2,2)_"</td><td>"_SUMLM_"</td>"
 . S SQN=SQN+QN,SSUM=SSUM+SUM,SSUMLM=SSUMLM+SUMLM
 .W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-weight:bold;font-size:"_$$^W3FSZ(12)_""" >"
  W "<td >&nbsp;</td>"
  W "<td>&nbsp;</td>"
  W "<td style=""border:1px solid"">"_SQN_"</td>"
  W "<td style=""border:1px solid"">"_$J(SSUM,2,2)_"</td>"
  W "<td style=""border:1px solid"">"_$J(SSUMLM,2,2)_"</td>"
 W "</tr>"
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
PRTSUMHZ(DT,HZ) ;
 N (DT,JB,%ARG,%REM,RKZ,PRMONTH,HZ,WHAT)
 I '$G(%ARG("HZMH")),$$^W4HZMH(HZ) Q
 Q:$$I^W4PIZUL(HZ)
 ;
 I $G(%ARG("REPTRH"))<3,$$HZM^W4MSD(HZ) Q
 ;
 F I=1:1 Q:'$D(@$$^W4ORD@(HZ,I))  D
 .S ST=$G(^(I))
 .S PAR=$P(ST,"\") Q:PAR=""  Q:$E(PAR)="-"!($E(PAR)=":")
 .;;S ^AA("W4REPTRH",PAR,HZ)=""
 .S MH=$P(ST,"\",4)
 .S QN=$P(ST,"\",5)
 .S AH=0 N NXTCD S NXTCD=$G(@$$^W4ORD@(HZ,I+1))
 .I $E(NXTCD)="-",NXTCD["%" S AH=+$P(NXTCD,"-",2)
 .S SUM=(MH*QN)*(100-AH)*.01
 .S HNHP=(MH*QN)-SUM
 .
 .D SETVRM(DT,QN,(MH*QN),HNHP,HZ,PAR)
 .
 .S TSF="" F  S TSF=$O(@$$^W4ORD@(HZ,I,TSF)) Q:TSF=""  D
 ..S STT=$G(^(TSF))
 ..I $D(^(TSF))<9 D  Q
 ...S MHT=$P(STT,"\",2)
 ...S QNT=$P(STT,"\",3)
 ...S SUMT=QNT*MHT*(100-AH)*.01
 ...S HNHPT=(QNT*MHT)-SUMT
 ...D SETVRM(DT,QNT,(QNT*MHT),HNHPT,HZ,TSF) ; SUMT
 ..
 ..F II=1:1 Q:'$D(@$$^W4ORD@(HZ,I,TSF,II))  D
 ...S STT2=$G(^(II))
 ...S PAR2=$P(STT2,"\") I PAR2="" S PAR2=$P(STT2,"\",4)
 ...Q:PAR2=""
 ...S MH2=$P(STT2,"\",7)
 ...S QN2=$P(STT2,"\",3)
 ...S SUMT2=QN2*MH2*(100-AH)*.01
 ...S HNHPT2=(QN2*MH2)-SUMT2
 ...D SETVRM(DT,QN2,(QN2*MH2),HNHPT2,HZ,PAR2) ; SUMT2
 ;
 Q
 ;
 ;
SETVRM(DT,QN,SUM,HNHP,HZ,PRT) ;
 N DT1 S DT1=DT
 ;
 N A S A=$G(@$$^W4MAIN("VRM")@("DT",DT1,PRT,HZ))
 S SUMA=$P(A,"\",2)+SUM-HNHP
 ;
 N AHMAM S AHMAM=$$MAMD^W4L(DT)
 I $$NOMAM^W4P(PRT) S AHMAM=0
 ;
 S SUMLM=$J(SUMA*100/(100+AHMAM),2,2)
 ;
 N A1 S A1=$G(@$$^W4MAIN("VRM")@("DT",DT1,PRT))
 S SUMA1=$P(A1,"\",2)+SUM-HNHP
 S SUMLM1=$J(SUMA1*100/(100+AHMAM),2,2)
 ;
 N A2 S A2=$G(@$$^W4MAIN("VRM")@("PRT",PRT,DT))
 S SUMA2=$P(A2,"\",2)+SUM-HNHP
 S SUMLM2=$J(SUMA2*100/(100+AHMAM),2,2)
 ;
 N A3 S A3=$G(@$$^W4MAIN("VRM")@("PRT",PRT))
 S SUMA3=$P(A3,"\",2)+SUM-HNHP
 S SUMLM3=$J(SUMA3*100/(100+AHMAM),2,2)
 ;
 S @$$^W4MAIN("VRM")@("DT",DT1,PRT,HZ)=$P(A,"\")+QN_"\"_SUMA_"\"_SUMLM
 S @$$^W4MAIN("VRM")@("DT",DT1,PRT)=$P(A1,"\")+QN_"\"_SUMA1_"\"_SUMLM1
 ;
 S @$$^W4MAIN("VRM")@("PRT",PRT,DT)=$P(A2,"\")+QN_"\"_SUMA2_"\"_SUMLM2
 S @$$^W4MAIN("VRM")@("PRT",PRT)=$P(A3,"\")+QN_"\"_SUMA3_"\"_SUMLM3
 Q
 ;
 ;
KOT ; 
 N HD
 S HD=$ZD(DT2,"DD.MM.YY")_" - "_$ZD(DT1,"DD.MM.YY")_" dtewza mihixt z`ved g""ec"
 I DAF>1 D
 .W "<table width=""80%"" style=""layout:fixed"">",!
 . W "<tr>"
 .  W "<td width=""10%"">&nbsp;</td>"
 .  W "<td style=""font-size:"_$$^W3FSZ(16)_";text-align:center"">"
 .    W $$H2U^%L1FRM(HD)_"</span>",!
 .  W "</td>"
 .  W "<td width=""10%"">"_$$^%W1DICT("PAGE",DAF)_"</td>"
 . W "</tr>"
 .W "</table>",!
 .W "<br>",!
 ;
 ;
 W "<table width=""80%"" style=""layout:fixed"">",!
  W "<tr>"
   W "<th width=""20%"">"_$$H2U("hixt cew")_"</th>"
   W "<th width=""35%"">"_$$H2U("hixt my")_"</th>"
   W "<th width=""10%"">"_$$H2U("zenk")_"</th>"
   W "<th width=""18%"">"_$$H2U("mekq")_"</th>"
   W "<th width=""18%"">"_$$H2U("n""rn iptl")_"</th>"
  W "</tr>"
 Q
 ;
H2U(TXT) ;
 Q $$H2U^%L1FRM(TXT)
 ;
PEREH ;
 W "</table>",!
 D PGBREAK
 S DAF=DAF+1
 S RSIZE=40
 D KOT
 Q
 ;
PGBREAK ;
 W "<p style=""page-break-before:always"">",!
 Q
 ;
ALLDLVORDS(STAM) ;
 Q ($G(%ARG("REPTRH"))=1)
 ;
SELSORT(SORT) ;
 I +$G(%ARG("SORT"))=SORT Q " selected=""selected"" "
 Q ""
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
