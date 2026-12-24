W4DMN ; DOCH DMEY MISHL NOSAFIM [ 02.11.26 12:47 ] [ 27.08.26 11:03 ] [ 26.08.26 17:13 ] 
 N (JB,%ARG,%REM)
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$G(JB)
 D ^%W1ARG
 S SIT="zayl"
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
  W "<table class=""hdvw"" "
   W "style=""font-size:"_$$^W3FSZ(16)_";width:100%"" border=""1"">",!
   W "<tr>"
    W "<td>"
      W $$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))_" : "
      I '$$DPS W $$^%W1DICT("DMNREPORT")
      I $$DPS W $$^%W1DICT("DPSREPORT")
    W "</td>",!
  W "</tr>",!
  W "</table>",!
  ;
  S COLSPAN=7
  I $$DPS S COLSPAN=6 
  ;
  I $$PAPJ^W4PRM,$$MZSM^W4PRM,$$DPS,$G(MEDAT),MEDAT=ADDAT D KIOSK(MEDAT)
  ;
  I '$G(MEDAT),'$G(ADDAT) D  Q
    .N DTZ S DTZ=$$^W4DZ
    .W "<table width=""70%"" style=""font-size:"_$$^W3FSZ(12)_""">",!
    . W "<tr>"
    .  W "<td dir=""LTR"">"
    .     D ^%W1DAT("MEDAT",DTZ,$$^%W1DICT("FROMDATE"))
    .  W "</td>",! 
    .  W "<td>&nbsp;</td> ",!
    .  W "<td dir=""LTR"">"
    .    D ^%W1DAT("ADDAT",DTZ,$$^%W1DICT("UNTILDATE"))
    .  W "</td>",!
    .  W "<td>&nbsp;</td> ",!
    .  W "<td>"
    .    D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")
    .  W "</td>",!
    .  W "<td>"
    .    D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
    .  W "</td>",!
    . W "</tr> ",!
    .W "</table>",!
 ;
 ;
 S MEDT=$$^%L1DC($G(MEDAT),3)
 S ADDT=$$^%L1DC($G(ADDAT),3)
 ;
 D DIVBUT
 W "<br>" 
 ;
 D KOT ;
 W "<br>",!
 ;
 W "<table id=""TblDmn"" border=""1"" width="""_$S($$1024^W4WDSCR:100,1:90)_"%"" cellspacing=""0"" cellpadding=""3"">"
 W "<tr>"
  W "<th>"_$$^%W1DICT("COURIER")_"</th>"
  W "<th>"_$$^%W1DICT("DATE")_"</th>"
  W "<th>"_$$^%W1DICT("CITY")_"</th>"
  W "<th>"_$$^%W1DICT("CUSTOMNUMBER")_"</th>"
  W "<th>"_$$^%W1DICT("CUSTOMNAME")_"</th>"
  I '$$DPS W "<th>"_$$^%W1DICT("ADDRESS")_"</th>"
  W "<th>"_$$^%W1DICT("TIME")_"</th>"
  W "<th>"_$$^%W1DICT("ORDER")_"</th>"
  W "<th>"_$$^%W1DICT("TOPAY")_"</th>"
  ;
  I '$$DPS D
  .W "<th>"_$$^%W1DICT("DLVPAY")_"</th>"
  .I $$EDIT W "<th>"_$$^%W1DICT("PREVPAY")_"</th>"
  .W "<th>"_$$^%W1DICT("ADDDLVPAY")_"</th>"
  ; 
  I $$DPS D
  .W "<th>"_$$^%W1DICT("PAIDCASH")_"</th>"
  .W "<th>"_$$^%W1DICT("DPSPAY")_"</th>"
  .W "<th>"_$$^%W1DICT("DIF")_"</th>"
  ; 
  I $$EDIT D
  .W "<th>"_$$^%W1DICT("CHANGED")_"</th>" 
 W "</tr>",!
 ;
 S VRM=$$^W4MAIN("VRM")
 K @VRM
 ;
 F DT=MEDT:1:ADDT D
 .S HZM="" F  S HZM=$O(@$$GLOB@(DT,HZM)) Q:HZM=""  D HZM
 ;
 ;
 K STOPAY,SDMSH,SDMN,SHZ
 S (STOPAY,SDMSH,SDMN,SHZ)=0
 K @$$^W4MAIN("TMPHFK0")
 ;
 S PSL="" F  S PSL=$O(@VRM@(PSL)) Q:PSL=""  D
 .I $G(%ARG("PSL")),PSL'=%ARG("PSL") Q
 .S DT="" F  S DT=$O(@VRM@(PSL,DT)) Q:DT=""  D
 ..S HOUR="" F  S HOUR=$O(@VRM@(PSL,DT,HOUR)) Q:HOUR=""  D
 ...I HOUR="" S HOUR=" "
 ...S HZM="" F  S HZM=$O(@VRM@(PSL,DT,HOUR,HZM)) Q:HZM=""  D
 ....S ST=$G(^(HZM))
 ....D TRHZ(PSL,DT,HZM,ST)
 .
 .I $$EDIT S @$$^W4MAIN("TMPHFK0")=$G(@$$^W4MAIN("TMPHFK0"))+SDMN(PSL)
 .
 .I '$$EDIT D
 ..W "<tr style=""background-color:lightyellow;font-weight:bold"" >"
 ..W "<td colspan="""_COLSPAN_""">"_$$PSL1(PSL)_"</td>",!
 ..W "<td>"_$G(SHZ(PSL))_"</td>",!
 ..W "<td>"_$J($G(STOPAY(PSL)),2,2)_"</td>",!
 ..W "<td>"_$J($G(SDMSH(PSL)),2,2)_"</td>",!
 ..W "<td align=""center"">"_$J($G(SDMN(PSL)),2,2)_"</td>",!
 ..I $$DPS D
 ...W "<td align=""center"" dir=""LTR"" align=""right"" >"
 ... W $J($G(SDMN(PSL))-$G(SDMSH(PSL)),2,2)
 ...W "</td>",!
 ..W "</tr>",!
 .
 I '$$DELIS^W4PRM!$$DPS D TOT
 ;
 W "</div>",!
 ;;K @VRM; ***
 K @$$^W4MAIN("VRMPSL")
 Q
 ;
 ;
HZM ;
 I $$^W4PIZUL(HZM) Q
 I $$DEL^W4DEL(HZM) Q
 ;
 S %SCRN="P1HZ"
 D GA^W4SCREF(%SCRN,$$^W4ORD_"(HZM)")
 I 'MZM,$$DPS Q
 ;
 S BAIT=$$BAIT^W4HZMST(HZM),DIRA=$E($$DIRA^W4HZMST(HZM),1,7)
 I BAIT,DIRA S BAIT=BAIT_"/"_DIRA
 S ADR=BAIT_" "_$$KTV^W4HZMST(HZM)
 ;
 S IR=$$IR^W4HZMST(HZM)
 N DTH S DTH=$$^%L1DC(TRH,3)
 ;
 I $$^W4ISCDLK(LKHN) S NMB=LKHN
 N NMB1 S NMB1=$TR(NMB,"-","")
 I $G(MEPSL),PSL<MEPSL!(PSL>$G(ADPSL)) S OK=0 Q
 ;
 S IR=$$SPA^%L1FRM($G(IR))
 I $$^W4MSL(NMB),IR="" S IR="TAKEAWAY"
 ;;I $$TAKEAWAY(IR) Q
 I IR="eti aia` lz" S IR="aia` lz"
 S PSL=$$PSL^W4HZMST(HZM) I '$$DMNALL Q:'PSL
 S PSL=+PSL
 ;
 I $$DMNALL,$$^W4MSD(NMB) D
 .S IR="",ADR=""
 .N DATCB S DATCB=$$DATCB^W4HZMST(HZM)
 .S TRH=$P(DATCB,"  ")
 .S SHAA=$P(DATCB,"  ",2)
 ; 
 S ST=HZM_"\"_TRH_"\"_IR_"\"_NMB_"\"_ADR_"\"_SHAA_"\"_TSHL_"\"_$S($$DPS:MZM,1:DMSH)
 S:SHAA="" SHAA="00:00"
 I $$DMNALL,$$^W4MSD(NMB) S @$$GL@(HZM)=MZM
 S @VRM@(PSL,DT,SHAA,HZM)=ST
 Q
 ;
 ;
TRHZ(PSL,DT,HZM,ST) ;
 D PRS^%L1FRM(ST,"HZM\TRH\IR\NMB\ADR\SHAA\TSHL\DMSH","\")
 W "<tr id=""tr"_HZM_""" >"
  N PSL1 S PSL1=$$PSL1(PSL)
  I $$DMNALL,'PSL,$$HZM^W4MSL(HZM) S PSL1=$$^%W1DICT("NOCOURIER")
  W "<td>"_PSL1_"</td>",!
  W "<td id=""trh"_HZM_""">"_TRH_"</td>",!
  W "<td>"_$$H2U^%L1FRM(IR)_"</td>",!
  W "<td>"_NMB_"</td>",!
  W "<td>"_$$H2U^%L1FRM($$NAME^W4HZMST(HZM))_"</td>",!
  I '$$DPS W "<td>"_$$H2U^%L1FRM(ADR)_"</td>",!
  W "<td>"_SHAA_"</td>",!
  W "<td onClick=""ShowOrder('"_HZM_"',this)"" style=""cursor:pointer"" >"_HZM_"</td>",!
  W "<td>"_$J(TSHL,2,2)_"</td>",!
  W "<td id=""dmsh"_HZM_""" "
   I $$DPS W "style=""cursor:pointer"" onClick=""FillCash('"_HZM_"')"" "
  W ">"_$J(DMSH,2,2)_"</td>",!
  ;
  S SHZ=SHZ+1
  S SHZ(PSL)=$G(SHZ(PSL))+1
  S STOPAY=STOPAY+TSHL
  S STOPAY(PSL)=$G(STOPAY(PSL))+TSHL
  ;
  S SDMSH=SDMSH+DMSH
  S SDMSH(PSL)=$G(SDMSH(PSL))+DMSH
  ;
  N VL S VL=$$VL(HZM)
  S SDMN=SDMN+VL
  S SDMN(PSL)=$G(SDMN(PSL))+VL
  ;
  I '$$EDIT!$$HZM^W4MSD(HZM)!$$NOPSL(HZM) D
  .W "<td id=""tddmn"_HZM_""" align=""center"" >"
  . W $J(VL,2,2)
  .W "</td>",!
  .
  .I $$DPS D
  ..W "<td id=""tddif"_HZM_""" align=""center"" dir=""LTR"" >"
  .. W $J(VL-DMSH,2,2)
  ..W "</td>",!
  .
  .I $$EDIT W "<td align=""center"">&nbsp;</td>",!
  ;
  I $$EDIT,$$HZM^W4MSL(HZM),'$$NOPSL(HZM) D
  . S:$G(IR)="" IR=" "
  .
  .I '$$DPS D
  .. W "<td id=""prv"_HZM_""" style=""cursor:pointer"" onClick=""PrevPay('"_HZM_"')"" >"
  ..  W $G(@$$^W4GL("W4DMNPRV")@(PSL,IR))
  .. W "</td>",!
  . 
  .W "<td id=""tddmn"_HZM_""" align=""center"" >"
  . W "<button onClick=""FillCash('"_HZM_"')"">=</button>&nbsp;"
  . W "<input id=""dmn"_HZM_""" type=""text"" value="""_VL_""" "
  .  W "size=""7"" onChange=""ChangeDmn('"_HZM_"')"" onClick=""this.select()"" "
  .  ;;I $$VL(HZM) W "readonly=""readonly"" "; -- 02.11.26 --> comment
  . W "/>"
  .W "</td>",!
  .
  .I $$DPS D
  ..W "<td id=""tdfid"_HZM_""" align=""center"" >"
  .. W "<input id=""dif"_HZM_""" type=""text"" dir=""LTR"" align=""right"" "
  ..  W " value="""_$J(VL-DMSH,2,2)_""" size=""7"" readonly=""readonly"" "
  .. W "/>"
  ..W "</td>",!
  .;;S ^AA("W4DMN",HZM,"VL")=VL
  .;;S ^AA("W4DMN",HZM,"DMSH")=DMSH
  .W "<td align=""center""><input type=""checkbox"" id=""chn"_HZM_""" /></td>",!
  ; 
 W "</tr>",!
 Q
 ;
 ;
MVT ;
 S MVT(1)="onefn"
 S MVT(2)="wiy"
 S MVT(3)="`-k"
 S MVT(4)="dtwd"
 S MVT(5)="yelz"
 Q
 ;
 ;
PRM ;
 Q
 ;
TAKEAWAY(IR) ;
 I $TR(IR," .","")'="TAKEAWAY",$TR(IR," .","")'="TAW" Q 0
 Q 1
 ;
D(NOM) ; 
 ;;S ^D(HZM)=NOM 
 Q 
 ;
VL(HZM) ; 
 Q $G(@$$GL@(HZM)) 
 ;
EDIT(STAM) ; 
 Q $G(%ARG("EDIT")) 
 ;
DIVBUT ; 
 N VIS S VIS="hidden"
 I $$EDIT S VIS="visible"
 W "<table id=""tbhd"" width=""90%"" >",!
  W "<tr>"
   W "<td style=""width:40%"">&nbsp;</td>"
   W "<td>"
    W $$^%W1DICT("EDIT")_"&nbsp;"
    W "<input id=""edit"" type=""checkbox"" "
    I $$EDIT W " checked=""checked"" "
    W " onClick=""ShowPsw()"" >",!
   W "</td>"
   ;
   W "<td>"
    S VRM0=$$^W4MAIN("VRM0") K @VRM0
    F DT=MEDT:1:ADDT D
    .S HZ="" F  S HZ=$O(@$$GLOB@(DT,HZ)) Q:HZ=""  D
    ..I $D(@$$^W4ORD@(HZ,"TM")) S A=$G(^("TM")) D
    ...S PSL=$P(A,"\") I $$DMNALL S PSL=+PSL
    ...I PSL!$$DMNALL D
    ....S @VRM0@(PSL)=""
    ;
    S VRMPSL=$$^W4MAIN("VRMPSL") K @VRMPSL
    S PSL="" F J=1:1 S PSL=$O(@VRM0@(PSL)) Q:PSL=""  D
    .N A S A=$G(@$$^W4GL("P1SL"))
    .S IND=$E($$INV^%L1FRM(A),1,10)
    .S IND=IND_J
    .S @VRMPSL@(IND)=PSL
    ;
    W "<select id=""psl"" onChange=""ChangePsl()"" "
    W ">",!
     W "<option value=""0"">"_$$^%W1DICT("CHOICECOURIER")_"</option>",!
     S IND="" F  S IND=$O(@VRMPSL@(IND)) Q:IND=""  D
     .S PSL=$G(^(IND)) Q:PSL=""
     .W "<option value="""_PSL_""" "
     .I $G(%ARG("PSL")),PSL=%ARG("PSL") W " selected=""selected"" "
     .W ">"_$$PSL1(PSL)_"</option>",!
    W "</select>"
   W "</td>" 
   ;
   W "<td style=""width:30%"">&nbsp;</td>"
   
   I '$$MZSM^W4PRM,$$EDIT D
   .W "<td>"
   .W "<img src=""w3save.jpg"" id=""saveid"" alt=""Save"" onClick=""Save()"" "
   . W "style=""cursor:pointer;visibility:"_VIS_""" ",!
   .W " />"
   .W "</td>"
 ;
   I '$$EDIT D
   .W "<td>"
   . W "<img src=""w3print.jpg"" id=""printid"" alt=""Print"" onClick=""Print()"" "
   . W " />"
   .W "</td>"
   W "<td>"
    W "<img src=""w3close.jpg"" id=""backid"" alt=""Back"" onClick=""Cnc()"" "
    W " />"
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q 
 ;
KOT ; 
 W "<span style=""font-size:"_$$^W3FSZ(14)_""">" 
  D 
  .I MEDAT=ADDAT W $$^%W1DICT("TODATE",MEDAT) Q
  .W $$^%W1DICT("FROMDATETODATE",MEDAT_"<>"_ADDAT) Q
 W "</span>",!
 W "<br>",!
 Q 
 ;
 ;
SAVE(PRM) ; 
 N HZM,VL,PSL,IR,DPS,TRH
 ;;S ^AA("W4DMN-SAVE","PRM")=PRM
 S HZM=$P(PRM,";") 
 S VL=$P(PRM,";",2) 
 S DPS=$P(PRM,";",3) 
 S TRH=$P(PRM,";",4) 
 I 'HZM Q "NOORDER" 
 I 'TRH Q "NODATE" 
 ;
 I DPS S @$$^W4GL("W4DPS")@(HZM)=VL 
 I 'DPS S @$$^W4GL("W4DMN")@(HZM)=VL 
 S IR=$$IR^W4HZMST(HZM)
 S PSL=+$$PSL^W4HZMST(HZM)
 I $L(IR),$L(PSL),'DPS S @$$^W4GL("W4DMNPRV")@(PSL,IR)=VL
 ;
 I DPS,PSL D  ;;,'$$MZSM^W4PRM D  ; -- 18.12.24
 .N DT S DT=$$^%L1DC(TRH,3) 
 .N SHAA S SHAA=$$SHAA^W4HZMST(HZM) I SHAA?1N.E,SHAA<$$SHAAZ^W4PRM S DT=DT-1
 .S $P(@$$^W4GL("W4SLHFK")@(DT,PSL),"\")=$P($G(@$$^W4GL("W4SLHFK")@(DT,PSL)),"\")+VL
 .S $P(@$$^W4GL("W4SLHFK")@(DT,PSL),"\",3)=$ZD($H,"24:60")
 Q 1
 ;
DPS(STAM) ; 
 Q $G(%ARG("DPS")) 
 ; 
GL(STAM) ; 
 I $$DPS Q $$^W4GL("W4DPS") 
 Q $$^W4GL("W4DMN") 
 ;
PSL1(PSL)
 N PSL1 S PSL1=""
 ;;I PSL<0 S PSL1="TAKE AWAY"  Q PSL1
 I PSL<0 S PSL1=$$^%W1DICT("CUSTOMERSTAKEAWAY") Q PSL1
 S PSL1=$$H2U^%L1FRM($G(@$$^W4GL("P1SL")@(PSL)))
 Q PSL1
 ;
TOT ; 
 W "<tr id=""trtot"" style=""background-color:yellow;font-weight:bold"" >",!
  W "<td colspan="""_COLSPAN_""">"_$$^%W1DICT("TOTAL")_"</td>",!
  W "<td>"_$G(SHZ)_"</td>",!
  W "<td>"_$J(STOPAY,2,2)_"</td>",!
  W "<td>"_$J(SDMSH,2,2)_"</td>",!
  ;
  I '$$EDIT D
  .W "<td align=""center"">"_$J(SDMN,2,2)_"</td>",!
  .I $$DPS W "<td align=""center"" dir=""LTR"" >"_$J(SDMN-SDMSH,2,2)_"</td>",!
  ; 
  I $$EDIT D
  .I '$$DPS W "<td>&nbsp;</td>",!
  .W "<td align=""center"">" 
  .W " <input type=""text"" size=""8"" id=""totdmn"" readonly=""readonly"" value="""_$J(SDMN,2,2)_""" />"
  .W "</td>",!
  .
  .I $$DPS D
  ..W "<td align=""center"">" 
  ..W " <input type=""text"" size=""8"" id=""totdif"" readonly=""readonly"" "
  ..  W " dir=""LTR"" align=""right"" value="""_$J(SDMN-SDMSH,2,2)_""" "
  ..W " />"
  ..W "</td>",!
  .
  .N PSL S PSL=$G(%ARG("PSL")) 
  .;
  .I '$$MZSM^W4PRM!'$$EDIT!'PSL!($G(%ARG("MEDAT"))'=$G(%ARG("ADDAT"))) D  Q
  ..W "<td>&nbsp</td>",!
  .
  .W "<td align=""center"" dir="""_$$^%W1DIR_""">"
  .N DT S DT=$$^%L1DC($G(%ARG("ADDAT")),3)
  .D
  ..W $$^%W1DICT("HFKMZSM")_" "
  ..W "<span id=""itrahfk""></span>"
  ..W "<br>",!
  ..W "<button id=""btnhfk"" "_$$^W4TOUCH_"=""ClickMzSm('"_DT_"','"_PSL_"')"" >"
  .. W "<b>"_$$^%W1DICT("HFKPSLMZSM")_"</b>"
  ..W "</button>",!
 .W "</td>",!
 W "</tr>",!
 Q
 ;
 ;
CLRDT(PRM) ; 
 N MEDAT,ADDAT,MEDT,ADDT,DT,PSL
 S MEDAT=$P(PRM,";"),MEDT=$$^%L1DC(MEDAT,3)
 S ADDAT=$P(PRM,";",2),ADDT=$$^%L1DC(ADDAT,3) 
 S PSL=$P(PRM,";",3)
 F DT=MEDT:1:ADDT D
 .I '$G(PSL) K @$$^W4GL("W4SLHFK")@(DT)
 .I $G(PSL) K @$$^W4GL("W4SLHFK")@(DT,PSL)
 Q 1 
 ;
DMNALL() 
 Q $G(@$$^W4PRM@("DMNALL")) 
 ;
NOPSL(HZM) ; 
 I $$HZM^W4MSD(HZM) Q 1
 N PSL S PSL=$$PSL^W4HZMST(HZM) I 'PSL Q 1
 Q 0 
 ;
DIFMZSM(PRM) ; 
 N (JB,%ARG,PRM)
 S DT=$P(PRM,";") I 'DT Q 0 
 S PSL=$P(PRM,";",2) I 'PSL Q 0 
 S SUM=$P(PRM,";",3)
 N RZ S RZ=SUM-$G(@$$^W4MAIN("TMPHFK0")) ;;$$MZSMHF(DT,PSL)
 S RZ=$J(RZ,1,1)
 Q RZ
 ;
ITRAHFK(PRM) ; 
 N VL,DAT,PSL,DT
 S VL=$P(PRM,";")
 S PSL=$P(PRM,";",2) I 'PSL Q 0
 S DAT=$P(PRM,";",3) I 'DAT Q 0
 S DT=$$^%L1DC(DAT,3) I 'DT Q 0
 Q $$MZSMHF(DT,PSL)
 ;
MZSMHF(DT,PSL) ;
 Q $G(@$$^W4GL("W4MZSMHF")@(DT,PSL))
 ;
PTMG ; 
 I $$MZSM^W4PRM Q 
 I '$$PAPJ^W4PRM Q
 D ^W4MDPPC 
 I $G(PRINT)<3 Q
 D ^W4SETPC(PRINT,$G(%MDP("P"))) D ^W4PTHDLY
 Q 
 ;
GLOB() 
 I $$DPS Q $$^W4REF ; -- 02.02.26
 I $$DMNALL Q $$^W4REF 
 Q $$^W4GL("W4LINKD") 
 ;
KIOSK(DAT) ; 
 N (JB,%ARG,DAT)
 S DT=$$^%L1DC(DAT,3) 
 S N="" F  S N=$O(@$$^W4REF@(DT,N)) Q:N=""  I $$^W4KIOSKO(N) D 
 .S @$$GL@(N)=$$MZM^W4HZMST(N)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

