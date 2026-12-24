W4BONVW ; [ 31.07.20 11:19 ] [ 29.07.20 16:21 ] [ 28.07.20 21:28 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 D INIT
 D PUT^%W1PRM("CURPRN",CURPRN)
 W "<br>",!
 ;
 W "<table width=""100%"" style=""font-size:"_$$^W3FSZ($$FSZHD)_""" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""0"">",!
  W "<tr>"
   W "<th width=""7%"">"_$$^%W1DICT("ORDER")_"</th>"
   W "<th width=""15%"">"_$$^%W1DICT("PRINTTIME")_"</th>"
   W "<th width=""11%"">"_$$^%W1DICT("TABLEORCUST")_"</th>"
   W "<th width=""15%"">"_$$^%W1DICT("DESCRIPTION")_"</th>"
   W "<th width=""22%"">"_$$^%W1DICT("ADDRESS")_"</th>"
   W "<th width=""14%"">"_$$^%W1DICT("DESTINTIME")_"</th>"
   W "<th width=""5%"">"_$$^%W1DICT("READY")_"</th>"
   W "<th width=""10%"">"_$$^%W1DICT("TIMEAFTERRCV")_"</th>"
  W "</tr>",!
  ;
  I 'CURPRN G ET
  ;
  S SHORD=0
  S PRN=CURPRN D
  .S TIME="" F  S TIME=$O(@$$^W4BON(READY)@(DT,PRN,TIME)) Q:TIME=""  D
  ..S HZ="" F  S HZ=$O(@$$^W4BON(READY)@(DT,PRN,TIME,HZ)) Q:HZ=""  D
  ...I $G(%ARG("ORD")),HZ'=%ARG("ORD") Q
  ...I $E($G(%ARG("ORD")))="T",$$NMB^W4HZMST(HZ)'=$E(%ARG("ORD"),2,20) Q
  ...S IND=DT_"~"_PRN_"~"_TIME_"~"_HZ
  ...I $G(%ARG("FIRE")),'$$FIRE(IND) Q
  ...I $G(%ARG("ORD"))="",+READY=0!(+READY=2) S @$$^W4MAIN("TMPBON1")@(IND)=""
  ...W "<tr id=""tr"_IND_""" ",!
  ... W "style=""" 
  ... I $$FIRE(IND) W "color:red;"
  ... W "font:size:"_$$^W3FSZ($$FSZHDORD)
  ...W """>"
  ... W "<td id=""nomord"_IND_""" onClick=""OnClickOrd('"_HZ_"')"" "_$$STYLE(HZ,"C")_">"_HZ_"</td>"
  ... W "<td "_$$ONCLICK(IND)_" "_$$STYLE1(IND,"C")_">"_$ZD($E(TIME,1,5),"DD.MM.YY")_" "_$$T^%L1TIME($E(TIME,6,10))_"</td>"
  ... W "<td "_$$ONCLICK(IND)_" "_$$STYLE1(IND,"C")_">"_$$NMB^W4HZMST(HZ)_"</td>"
  ... S NAME=$$NAME^W4HZMST(HZ)
  ... I $$HZM^W4MSD(HZ) S NAME=$$SUGL1^W4L($$NMB^W4HZMST(HZ))
  ... W "<td "_$$ONCLICK(IND)_" "_$$STYLE1(IND)_">"_$$NBSP^%L1FRM(2)_$$H2U^%L1FRM(NAME)_"</td>"
  ... S ADR="&nbsp;"
  ... I $$HZM^W4MSL(HZ) S ADR=$$H2U^%L1FRM($$KTVM^W4HZMST(HZ))
  ... W "<td "_$$ONCLICK(IND)_" "_$$STYLE1(IND)_">"_$$NBSP^%L1FRM(2)_ADR_"</td>"
  ... S TOTIME="&nbsp;"
  ... I $$HZM^W4MSL(HZ) S TOTIME=$$TRH^W4HZMST(HZ)_" "_$$SHAA^W4HZMST(HZ)
  ... W "<td "_$$STYLE1(IND,"C")_" >"_TOTIME_"</td>"
  ... D TDREADY(IND)
  ... D TDTIMEREADY(IND)
  ...W "</tr>",!
  ...S SHORD=SHORD+1
  ...D ORDSHOW(IND)
 ;
ET ;
  W "</table>",!
  F I=1:1:20 W "<br>",!
  W "</dev>",!
  Q
 ;
 ;
ORDSHOW(PRM)
 N SHB,DT,PRN,TIME,HZ,CD,QN,NM,HRA
 S DT=$P(PRM,"~")
 S PRN=$P(PRM,"~",2)
 S TIME=$P(PRM,"~",3)
 S HZ=$P(PRM,"~",4)
 ;
 N DISP S DISP="none"
 I $G(%ARG("ORD")) S DISP=""
 I $L($G(%ARG("ORD")))&'$G(%ARG("READY")) S DISP=""
 I $$OPENORD&(SHORD'>$$OPENORD)!$$OPENORDALL S DISP=""
 ;
 W "<tr id=""ord"_PRM_""" name=""ord"" style=""display:"_DISP_";background-color:white"">"
  W "<td colspan=""8"">"
   W "<table width=""100%"" dir="""_$$^%W1DIR_""" cellspacing=""0"" "
    W "style=""font-size:"_$$^W3FSZ($$FSZHZ)_""" ",!
   W ">"
   ;
  S ITREADY=0
  S SHB="" F  S SHB=$O(@$$^W4BON(READY)@(DT,PRN,TIME,HZ,SHB)) Q:SHB=""  D
  .S REF=$G(^(SHB))
  .S ST=$G(@REF)
  .S UR=$L(REF,",")-1  
  .N IND S IND=PRM_"~"_SHB
  .S ITREADY=$$ITREADY(IND)
  .W "<tr "
  .I UR=1 D
  .. S CD=$P(ST,"\")
  .. W " style=""font-size:"_$$^W3FSZ($$FSZHZ1)
  ..I $$ISFIRE^W4FIRE(CD),$P(ST,"\",5)>0 D
  ... I 'ITREADY W ";color:red"
  .
  .I UR>1 D
  .. W " style=""font-size:"_$$^W3FSZ($$FSZHZ2)
  .
  .I ITREADY W ";background-color:lightgrey;color:grey"
  .W """ >"
  .
  .S REFN=$G(@$$^W4BON(READY)@(DT,PRN,TIME,HZ,SHB+1))
  .S STN="",URN=0
  .I $E(REFN)="^",REFN["(" D
  ..S STN=$G(@REFN)
  ..S URN=$L(REFN,",")-1  
  .
  .I UR=1 D  ; -- MAIN ITEM
  ..S CD=$P(ST,"\"),NMT0=""
  ..N CD1 S CD1=CD I $$NOHZMPAR S CD1="&nbsp;"
  ..S NM=$P(ST,"\",3)
  ..S QN=$P(ST,"\",5)
  ..
  ..I $$ISFIRE^W4FIRE(CD),QN>0 D
  ...S CD1="&nbsp;",QN=""
  ...S NM="!!! ----------- "_NM_" ---------- !!!"
  ..
  ..S HRA=$P(ST,"\",8)
  ..S HRA=$$RPL^%L1FRM(HRA,"dry itl dgpd","")
  ..S HRA=$$CLRHR^W4HZTH(HRA)
  ..
  ..W "<td width=""10%"" "_$$STLCD_">"_CD1_"</td>"
  ..W "<td width=""40%"">"_$$H2U^%L1FRM(NM)_"</td>"
  ..W "<td width=""10%"">"_$$PCQN(QN)_"</td>"
  ..W "<td "_$$STLHRA(ITREADY)_" width=""25%"" >"_$$H2U^%L1FRM(HRA)_"</td>"
  ..D TDITREADY(IND)
  ..D TDITTIMEREADY(IND)
  ..W "</tr>",!
  .
  .N COLORADD S COLORADD="green" 
  .I ITREADY S COLORADD="grey"
  .I UR=2 D  ; --- ADD LEVEL 1
  ..S NMT0=""
  ..I URN=3 Q
  ..S CDT=$$^%L1IND(REF,3)
  ..N CDT1 S CDT1=CDT I $$NOHZMPAR S CDT1="&nbsp;"
  ..S NMT=$P(ST,"\",1)
  ..S NMT=$$NM0(REF)_" => <span style=""color:"_COLORADD_";font-size:"_$$^W3FSZ($$FSZPATH)_""">"_$$H2U^%L1FRM(NMT)_"</span>"
  ..D STADD(1)
  .
  .I UR=3 D  ; --- ADD LEVEL 2
  ..S CDT=$P(ST,"\",1)
  ..I CDT D  Q
  ...N CDT1 S CDT1=CDT I $$NOHZMPAR S CDT1="&nbsp;"
  ...S NMT=$P(ST,"\",2),NMT0=NMT
  ...N PRFX S PRFX=$$NM0(REF)
  ...I +CDT'=+$$^%L1IND(REF,3) S PRFX=PRFX_" => "_$$NM1(REF)
  ...S NMT=PRFX_" => <span style=""color:"_COLORADD_";font-size:"_$$^W3FSZ($$FSZPATH)_""">"_$$H2U^%L1FRM(NMT)_"</span>"
  ...D STADD(2)
  ..
  ..S CDT=$P(ST,"\",4)
  ..N CDT1 S CDT1=CDT I $$NOHZMPAR S CDT1="&nbsp;"
  ..S NMT=$P(ST,"\",5)
  ..N PRFX S PRFX=$$NM0(REF)
  ..S PRFX=PRFX_" => "_$$NM1(REF)_"=>"
  ..S NMT=PRFX_" <span style=""color:brown;font-size:"_$$^W3FSZ($$FSZHZ3)_""">"_$$H2U^%L1FRM(NMT)_"</span>"
  ..D STADD(2)
  .
  .W "</tr>",!
  W "</table></td></tr>",!
  Q
  ;
NM0(REF) ;
 N REF0,NM0
 S REF0=$$GL^%L1IND(REF,2)
 S NM0=$P($G(@REF0),"\",3)
 S NM0="<span style=""color:grey;font-weight:bold"">"_$$H2U^%L1FRM(NM0)_"</span>"
 Q NM0
 ;
NM1(REF) ;
 N REF1,NM1
 S REF1=$$GL^%L1IND(REF,3)
 S NM1=$P($G(@REF1),"\")
 S NM1="<span style=""color:grey"">"_$$H2U^%L1FRM(NM1)_"</span>"
 Q NM1
 ;
PCQN(QN)
 I QN[":"!(QN["|")!(QN["+") D
 .S QN=+QN_" "_$$^W4SHOWPZ(QN,20)
 Q QN
 ;
STLCD(STAM) ;
 Q " style=""color:grey"" "
 ;
STLHRA(ITREADY) ;
 I ITREADY Q " style=""color:grey"" "
 Q " style=""color:brown"" "
 ;
STADD(PR) ;
 S QNT=$P(ST,"\",3)
 S HRT=$P(ST,"\",$S($G(PR)=2:6,1:4))
 W "<td "_$$STLCD_">"_CDT1_"</td>"
 W "<td>"_NMT_"</td>"
 W "<td>"_$$PCQN(QNT)_"</td>"
 W "<td "_$$STLHRA(ITREADY)_">"_$$H2U^%L1FRM(HRT)_"</td>"
 W "<td colspan=""2"">&nbsp;</td>"
 Q
 ;
TDREADY(N) ;
 N DTORD,PRNORD,TIMEORD,ORD
 D PARSEIND(N)
 W "<td id=""tdrd"_N_""" "_$$STYLE1(N,"C")_">"
 W "<input id=""chkready"_N_""" type=""checkbox"" "
  W " style=""display:none;"" "
  I $$READY(N) W "  checked=""checked"" "
  W "  onClick=""ClickReady('"_N_"',this)"" />"
 W "<label id =""lbready"_N_""" for=""chkready"_N_""">"
  N RZ S RZ=35
  I '$$READY(N) W "<img src=""w4chkboxn.png"" height="""_RZ_""" width="""_RZ_"px"">"
  I $$READY(N) W "<img src=""w4chkboxc.png"" height="""_RZ_""" width="""_RZ_"px"" >"
 W "</label><br>"
 W "</td>"
 Q
 ;
TDTIMEREADY(IND) ;
 W "<td "_$$STLTIME(IND)_" >"
  W $$TIMEREADY(IND)
 W "</td>"
 Q
 ;
TDITTIMEREADY(IND) ;
 W "<td align=""center"" >"
  W $$ITTIMEREADY(IND)
 W "</td>"
 Q
 ;
ITTIMEREADY(IND)
 N TCUR,DRCV,TRCV
 N DTORD,PRNORD,TIMEORD,ORD,SHI
 D PARSEIND1(IND)
 I DTORD=""!(PRNORD="")!(TIMEORD="")!(ORD="")!(SHI="") Q "NOTIND"
 ;
 N RZN S RZN=0
 S TCUR=0
 I $G(@$$^W4BON@(DTORD,PRNORD,TIMEORD,ORD,SHI,"READY")) D
 .S TCUR=$G(^("READY"))
 ;
 I 'TCUR,$D(@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD,SHI,"READY")) D
 .S TCUR=$G(^("READY"))
 ;
 I 'TCUR,$D(@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)) D
 .S TCUR=$G(^(ORD))
 ;
 I 'TCUR S TCUR=$H
 ;
 S RZN=($P(TCUR,",")-$E(TIMEORD,1,5))*(24*3600)
 S RZN=RZN+$P(TCUR,",",2)-$E(TIMEORD,6,10)
 S RZN=$$DOP^%L1FRM(RZN\3600)_":"_$$DOP^%L1FRM((RZN#3600)\60)
 Q RZN
 ;
 ;
READY(N) ;
 N DTORD,PRNORD,TIMEORD,ORD
 D PARSEIND(N)
 I DTORD=""!(PRNORD="")!(TIMEORD="")!(ORD="") Q 0
 I $D(@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)) Q 1
 Q 0
 ;
ITREADY(N) ;
 N DTORD,PRNORD,TIMEORD,ORD,SHI
 D PARSEIND1(N)
 I DTORD=""!(PRNORD="")!(TIMEORD="")!(ORD="")!(SHI="") Q 0
 I $D(@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD,SHI)) Q 2
 I '$D(@$$^W4BON@(DTORD,PRNORD,TIMEORD,ORD,SHI)) Q 0
 N REF,UR
 S REF=$G(@$$^W4BON@(DTORD,PRNORD,TIMEORD,ORD,SHI))
 I REF="" W 0
 S UR=$L(REF,",")-1  
 N SHI1 S SHI1=SHI
 I UR>1 D
 .F  S SHI1=$O(@$$^W4BON@(DTORD,PRNORD,TIMEORD,ORD,SHI1),-1) Q:SHI1=""  D  Q:UR'>1
 ..S REF=$G(^(SHI1))
 ..S UR=$L(REF,",")-1  
 I UR=1,SHI1,$D(@$$^W4BON@(DTORD,PRNORD,TIMEORD,ORD,SHI1,"READY")) Q 1
 Q 0
 ;
TIMEREADY(IND) ;
 N TCUR,DRCV,TRCV
 S TCUR=$H
 N DTORD,PRNORD,TIMEORD,ORD
 D PARSEIND(IND)
 I DTORD=""!(PRNORD="")!(TIMEORD="")!(ORD="") Q "NOTIND"
 N RZN S RZN=0
 ;
 I $D(@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)) D  Q RZN
 .N TMRD S TMRD=$G(^(ORD))
 .S RZN=($P(TMRD,",")-$E(TIMEORD,1,5))*(24*3600)
 .S RZN=RZN+$P(TMRD,",",2)-$E(TIMEORD,6,10)
 .S RZN=$$DOP^%L1FRM(RZN\3600)_":"_$$DOP^%L1FRM((RZN#3600)\60)
 ;
 S RZN=($P(TCUR,",")-$E(TIMEORD,1,5))*(24*3600)
 S RZN=RZN+$P(TCUR,",",2)-$E(TIMEORD,6,10)
 S RZN=$$DOP^%L1FRM(RZN\3600)_":"_$$DOP^%L1FRM((RZN#3600)\60)
 Q RZN
 ;
 ;;N TIMEREADY S TIMEREADY=$G(@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD))
 ;;I TIMEREADY="" Q ""
 ;;Q $$T^%L1TIME(TIMEREADY)
 ;
 ;
TDITREADY(N) ;
 N DTORD,PRNORD,TIMEORD,ORD
 D PARSEIND(N)
 W "<td id=""tditrd"_N_""" align=""center"" width=""5%"" >"
 I $D(@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)) W "&nbsp;</td>" Q
 ;
 W "<input id=""chkitready"_N_""" type=""checkbox"" "
  W " style=""display:none;"" "
  I $$ITREADY(N) W "  checked=""checked"" "
  W "  onClick=""ClickItReady('"_N_"',this)"" />"
 W "<label id =""lbitready"_N_""" for=""chkitready"_N_""">"
  N RZ S RZ=35
  I '$$ITREADY(N) W "<img src=""w4chkboxn.png"" height="""_RZ_""" width="""_RZ_"px"">"
  I $$ITREADY(N) W "<img src=""w4chkboxc.png"" height="""_RZ_""" width="""_RZ_"px"" >"
 W "</label><br>"
 W "</td>"
 Q
 ;
 ;
PARSEIND(IND) ;
 D PRS^%L1FRM(IND,"DTORD~PRNORD~TIMEORD~ORD","~")
 Q
 ;
PARSEIND1(IND) ;
 D PRS^%L1FRM(IND,"DTORD~PRNORD~TIMEORD~ORD~SHI","~")
 Q
 ;
CENTER(STAM) ;
 Q "style=""text-align:center"" "
 ;
MDPNM(PRN) ;
 N MDPNM,OK S MDPNM="",OK=0
 N N S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  S A=$G(^(N)) D  Q:OK
 .I +$P(A,"\",3)=+PRN S MDPNM=$P(A,"\",4),OK=1
 Q MDPNM
 ;
STYLE(HZ,C) ;
 N CN S CN=""
 I $G(C)="C" S CN="text-align:center;"
 Q " style="""_CN_$$BGCORD(HZ)_";cursor:pointer"" "
 ;
BGCORD(HZ) ;
 I $$HZM^W4MSL(HZ),$$TAKEAWAY^W4HZMST(HZ) Q "background-color:orange"
 I $$HZM^W4MSL(HZ) Q "background-color:lightblue"
 I $$HZM^W4MSD(HZ) Q "background-color:lightgreen"
 Q ""
 ;
STYLE1(IND,C) ;
 N CN S CN=""
 I $G(C)="C" S CN="text-align:center;"
 Q " style="""_CN_$$BGCORD1(IND)_";cursor:pointer"" "
 ;
BGCORD1(IND) ;
 I $$READY(IND) Q "background-color:yellow"
 Q "background-color:lightyellow"
 ;
ONCLICK(IND) ;
 Q " onClick=""OnClick('"_IND_"',event)"" "
 ;
STLTIME(IND) ;
 N DTORD,PRNORD,TIMEORD,ORD,BGC,ENDTIME
 D PARSEIND(IND)
 I DTORD=""!(PRNORD="")!(TIMEORD="")!(ORD="") Q ""
 S ENDTIME=""
 I $$HZM^W4MSL(ORD) D
 .S ENDTIME=$$^%L1DC($$TRH^W4HZMST,3)_$TR($J($$SEC($$SHAA^W4HZMST(ORD)),5)," ",0)
 .S ENDTIME=$$DTIME^W4MMTIME($$PLUS^%L1TIME(ENDTIME,-10*60))
 I $$HZM^W4MSD(ORD) D
 .S ENDTIME=$$PLUS^%L1TIME(TIMEORD,30*60)
 .S ENDTIME=$$DTIME^W4MMTIME(ENDTIME)
 N TIMEREADY S TIMEREADY=$G(@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD))
 I TIMEREADY["," S TIMEREADY=$$DTIME^W4MMTIME(TIMEREADY)
 I TIMEREADY="" S TIMEREADY=$$DTIME^W4MMTIME($H)
 S BGC="background-color:"_$$BGCT^W4MMDLV(ENDTIME,TIMEREADY)
 I $P(BGC,":",2)="" S BGC=$$BGCORD1(IND)
 Q "style=""text-align:center;"_BGC_""" "
 ;
SEC(SHAA) ;
 Q SHAA*3600+($P(SHAA,":",2)*60)
 ;
CLICKREADY(PRM) ;
 N IND S IND=$P(PRM,";")
 N RD S RD=$P(PRM,";",2)
 N CONFIRM S CONFIRM=$P(PRM,";",3)
 N DTORD,PRNORD,TIMEORD,ORD
 D PARSEIND(IND)
 I DTORD=""!(PRNORD="")!(TIMEORD="")!(ORD="") Q 0
 ;
 I $D(@$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)),'CONFIRM Q "CONFIRMRD"
 I $D(@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)),'CONFIRM Q "CONFIRMNRD"
 ;
 I $D(@$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)) D  G CE
 .K @$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)
 .M @$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)=@$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)
 .S @$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)=$H
 .K @$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)
 ;
 I $D(@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)) D  G CE
 .K @$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)
 .M @$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)=@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)
 .S @$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)=""
 .K @$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)
CE Q 1
 ;
CLICKITREADY(PRM) ;
 N IND S IND=$P(PRM,";")
 N RD S RD=$P(PRM,";",2)
 N DTORD,PRNORD,TIMEORD,ORD
 D PARSEIND1(IND)
 I DTORD=""!(PRNORD="")!(TIMEORD="")!(ORD="")!(SHI="") Q 0
 I '$D(@$$^W4BON@(DTORD,PRNORD,TIMEORD,ORD,SHI)) Q 0
 I RD="true" S @$$^W4BON@(DTORD,PRNORD,TIMEORD,ORD,SHI,"READY")=$H
 I RD'="true" K @$$^W4BON@(DTORD,PRNORD,TIMEORD,ORD,SHI,"READY")
 Q 1
 ;
CHECKED(PRM) ;
 I $$SHOWREADY,PRM="ready" Q 1
 I '$$SHOWREADY!$$SHOWALL,PRM="notready" Q 1
 I $$OPENALL,PRM="openall" Q 1
 I $$SHOWFIRE,PRM="fire" Q 1
 Q 0
 ;
KINDSHOW(PRM) ;
 W "<input id=""chk"_PRM_""" type=""checkbox"" "
  W " style=""display:none;"" "
  I $$CHECKED(PRM) W "  checked=""checked"" "
  W "  onClick=""ClickKindShow(this)"" />"
 W "<label id =""lb"_PRM_""" for=""chk"_PRM_""">"
  N RZ S RZ=35
  D
  .I PRM="ready",$$SHOWREADY D  Q
  ..W "<img src=""w4chkboxc.png"" height="""_RZ_""" width="""_RZ_"px"">"
  .I PRM="notready",'$$SHOWREADY!$$SHOWALL D  Q
  ..W "<img src=""w4chkboxc.png"" height="""_RZ_""" width="""_RZ_"px"">"
  .I $$CHECKED(PRM) D  Q
  ..W "<img src=""w4chkboxc.png"" height="""_RZ_""" width="""_RZ_"px"">"
  .W "<img src=""w4chkboxn.png"" height="""_RZ_""" width="""_RZ_"px"">"
 Q
 ;
SHOWREADY(STAM) ;
 Q $G(%ARG("READY"))
 ;
SHOWALL(STAM) ;
 Q ($G(%ARG("READY"))=2)
 ;
OPENALL(STAM) ;
 Q $G(%ARG("OPENALL"))
 ;
SHOWFIRE(STAM) ;
 Q $G(%ARG("FIRE"))
 ;
DEVLIST(MY) ;
 N N,A,MDP K MPRN
 S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  D
 .S A=$G(^(N))
 .S MDP=$P(A,"\",3)
 .I $$SUGDEV^W4HZMPC(MDP)'=0 Q
 .I +MDP=+MY D
 ..S MPRN(MDP_"-"_N)=$P(A,"\",4)
 Q:$D(MPRN)
 ;
 S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  D
 .S A=$G(^(N))
 .S MDP=$P(A,"\",3)
 .I $$SUGDEV^W4HZMPC(MDP)'=0 Q
 .S MPRN(MDP_"-"_N)=$P(A,"\",4)
 Q
 ;
 ;
PRNLST(CURPRN,READY) ;
 N (JB,%ARG,%REM,CURPRN,READY,MPRN)
 I '$G(CURPRN) S CURPRN=$$CURPRN
 I '$D(MPRN) D DEVLIST($$^W4MYDVN)
 S READY=+$G(READY)
 Q:$$SMALLHD
 ;
 W "<table id=""tbprnlst"" border=""0"" align=""center"" width=""100%"" "
   S SZ=$$FSZPRN
   W "style=""font-size:"_$$^W3FSZ(SZ)_""">"
  W "<tr>"
    N WD S WD=0
     I $$1024^W4WDSCR W "<td width=""8%"" " S WD=WD+8
     I '$$1024^W4WDSCR W "<td width=""8%"" " S WD=WD+8
     I $$1024^W4WDSCR W "style=""font-weight:bold"" "
    W ">"
     W $$^%W1DICT("OPENALL")
    W "</td>"
    W "<td width=""4%"" align=""center"" >" S WD=WD+4
     D KINDSHOW("openall")
    W "</td>"
    ;
    W "<td "_$$INV^%W1ALIGN
     I $$1024^W4WDSCR W " width=""11%"" style=""font-weight:bold;color:red"" " S WD=WD+12
     I '$$1024^W4WDSCR W " width=""4%"" style=""color:red"" " S WD=WD+4
    W ">"
     W $$^%W1DICT("FIRE") I $$1024^W4WDSCR W $$NBSP^%L1FRM(3)
    W "</td>"
    W "<td width=""3%"" align=""center"">" S WD=WD+3
     D KINDSHOW("fire")
    W "</td>"
    I '$$1024^W4WDSCR W "<td WIDTH=""11%"">&nbsp;</td>" S WD=WD+11 
    I $$1024^W4WDSCR W "<td WIDTH=""4%"">&nbsp;</td>" S WD=WD+4
   ;
   S N="" F  S N=$O(MPRN(N)) Q:N=""  D
   .W "<td onClick=""ClickPrn('"_N_"')"" width=""10%"" " S WD=WD+10
   .W " style=""text-align:center;border:2px solid;"_$$RAD^W3CSM("8px")_";cursor:pointer;"
   . D
   . .I $G(CURPRN),N=CURPRN W "background-color:yellow" Q
   . .I $D(@$$^W4BON(READY)@($$^W4DZ,N)) W "background-color:lightyellow" Q
   . .W "background-color:lightgrey"
   .W """>"
   . W $$H2U^%L1FRM(MPRN(N))
   .W "</td>"
  I WD<100 D
  .W "<td width="""_(100-WD)_"%"" >&nbsp;</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
INIT ;
 D INIT^W4MYDVN
 S DT=$G(%ARG("DT"))
 I 'DT S DT=$$^W4DZ
 ;
 S CURPRN=$$CURPRN
 ;
 ;
 S READY=+$G(%ARG("READY"))
 ;
 I $G(%ARG("ORD"))="" D
 .K @$$^W4MAIN("TMPBON1")
 ;
 I $$SHOWALL D
 .K @$$^W4BON(2)
 .M @$$^W4BON(2)@(DT)=@$$^W4BON(0)@(DT)
 .M @$$^W4BON(2)@(DT)=@$$^W4BON(1)@(DT)
 Q
 ;
PRNNM ;
 W "<p style=""color:brown;text-align:center;font-size:"_$$^W3FSZ($$FSZPRNNM)_";"_$$FONTFM^W3CSS_""">"
  S MDPNM=$$MDPNM(CURPRN)
  W $$^%W1DICT("PRINTER")_" : "_$$H2U^%L1FRM(MDPNM)
 W "</p>",!
 Q
 ;
KOT ;
 N FSZ S FSZ=$$FSZKOT
 W "<table border=""0"" align=""center"" style=""font-size:"_$$^W3FSZ(FSZ)_";width:100%"">",!
  W "<tr>"
   W "<td "
    I $$1024^W4WDSCR W "style=""font-weight:bold"" "
    I '$$1024^W4WDSCR W " width=""8%"" "
   W ">"
    W $$^%W1DICT("INWAITING")
   W "</td>"
   ;
   W "<td "
    I '$$1024^W4WDSCR W " width=""4%"" align=""center"" "
   W ">"
    D KINDSHOW("notready")
   W "</td>"
   ;
   W "<td "
    I $$1024^W4WDSCR W "style=""font-weight:bold"" "
    I '$$1024^W4WDSCR W " width=""4%"" "
   W ">" 
    W $$^%W1DICT("SHOWORDERSREADY")
   W "</td>"
   W "<td "
    I '$$1024^W4WDSCR W " width=""3%"" align=""center"" "
   W ">"
    D KINDSHOW("ready")
   W "</td>"
   N SP S SP=2 I $$1024^W4WDSCR S SP=2
   W "<td width="""_SP_"%"">&nbsp;</td>"
   W "<td >"
    W "<input id=""srcord"" type=""text"" size=""8"" "
     D
     .N ORD S ORD=$G(%ARG("ORD")) I $E(ORD)="T" S ORD=$E(ORD,2,20)
     .W " value="""_$G(%ARG("ORD"))_""" "
     .W " style=""font-size:"_$$^W3FSZ($$FSZHZNMB)_""" "
    W " />"
   W "</td>"
   W "<td "_$$^%W1ALIGN_">"
    S %ARG("NODOT")=1
    D ^W4NUMKB("srcord",11)
   W "</td>"
   W "<td>"
    D ^W4BTN("ORDER","Show('0')","GREEN","",18,20)
   W "</td>"
   W "<td>"
    D ^W4BTN("TABLE","Show('1')","GREEN","",18,20)
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
NEWORDS(PRN) ;
 N (JB,%ARG,%REM,PRN)
 I '$G(PRN) S PRN=$$GETP^%W1PRM("CURPRN")
 Q:'$G(PRN) ""
 ;
 N TMPBON1 S TMPBON1=$$^W4MAIN("TMPBON1")
 N TMPBON2 S TMPBON2=$$^W4MAIN("TMPBON2")
 K @TMPBON2
 S DT=$$^W4DZ
 ;
 S TIME="" F  S TIME=$O(@$$^W4BON(0)@(DT,PRN,TIME)) Q:TIME=""  D
 .S HZ="" F  S HZ=$O(@$$^W4BON(0)@(DT,PRN,TIME,HZ)) Q:HZ=""  D
 ..S IND=DT_"~"_PRN_"~"_TIME_"~"_HZ
 ..S @TMPBON2@(IND)=""
 ;
 S MORD=""
 S IND="" F  S IND=$O(@TMPBON2@(IND)) Q:IND=""  D
 .I '$D(@TMPBON1@(IND)) S MORD=MORD_IND_"^"
 K @TMPBON2
 ;
 Q MORD
 ;
 ;
CURPRN(STAM) ;
 N CURPRN,FSTIND
 S CURPRN=$G(%ARG("CURPRN"))
 I CURPRN Q CURPRN
 S CURPRN=$$GETP^%W1PRM("CURPRN")
 I CURPRN Q CURPRN
 D DEVLIST($$^W4MYDVN)
 S FSTIND=$O(MPRN(""))
 I FSTIND S CURPRN=FSTIND
 Q CURPRN
 ;
MSGORD(IND) ;
 N ST
 S ST="<span style="""_$$MSGSTYLE("RED")_""">"
 S ST=ST_$$^%W1DICT("REFRESHNEWORDERS")
 S ST=ST_"</span>"
 Q ST 
 ;
 N DTORD,PRNORD,TIMEORD,ORD
 D PARSEIND(IND)
 S TM=$$T^%L1TIME(+$E(TIMEORD,6,10))
 S ST="<span style="""_$$MSGSTYLE("BLACK")_""">"
 S ST=ST_$$^%W1DICT("ORDWASSENDED")_"</span>"
 S ST=" <span style="""_$$MSGSTYLE("BROWN")_""">"
 S ST=ST_ORD_"</span> [ "_TM_" ]"
 S ST=ST_" - <span style="""_$$MSGSTYLE("RED")_""">"
 S ST=ST_$$^%W1DICT("REFRESHDISPLAY")_"</span> *** "
 Q ST
 ;
MSGSTYLE(COLOR) ;
 N SZ S SZ=$$FSZMSG
 Q "color:"_COLOR_";font-size:"_$$^W3FSZ(SZ)
 ;
NOHZMPAR(STAM) ;
 Q $G(@$$^W4PRM@("NOHZMPAR"))
 ;
FIRE(IND) ;
 N (JB,%ARG,%REM,IND)
 S OK=0
 D PARSEIND(IND)
 I DTORD=""!(PRNORD="")!(TIMEORD="")!(ORD="") Q 0
 I '$D(@$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)) Q 0
 ;
 N N S N="" F  S N=$O(@$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD,N)) Q:N=""  I N D
 .S REF=$G(^(N))
 .S ST=$G(@REF)
 .S UR=$L(REF,",")-1  
 .I UR=1 D
 ..S CD=$P(ST,"\")
 ..I $$ISFIRE^W4FIRE(CD) S OK=OK+$P(ST,"\",5) Q
 Q (OK>0)
 ;
 ;
FSZHD(STAM) 
 N FSZ
 S FSZ=$G(@$$^W4PRM@("BONSCR","FSZHD"),16)
 I $$1024^W4WDSCR S FSZ=FSZ-2
 Q FSZ
 ;
FSZHDORD(STAM) ; 
 N FSZ
 S FSZ=$G(@$$^W4PRM@("BONSCR","FSZHDORD"),18)
 Q FSZ
 ;
FSZKOT(STAM) ;
 N FSZ S FSZ=$G(@$$^W4PRM@("BONSCR","FSZKOT"),16)
 I $$1024^W4WDSCR S FSZ=FSZ-4
 Q FSZ
 ;
FSZHZ(STAM) ; 
 N FSZ S FSZ=$G(@$$^W4PRM@("BONSCR","FSZHZ"),16)
 Q FSZ
 ;
FSZHZ1(STAM) ; 
 N FSZ S FSZ=$G(@$$^W4PRM@("BONSCR","FSZHZ1"),18)
 Q FSZ
 ;
FSZHZ2(STAM) ; 
 N FSZ S FSZ=$G(@$$^W4PRM@("BONSCR","FSZHZ2"),16)
 Q FSZ
 ;
FSZHZ3(STAM) ; 
 N FSZ S FSZ=$G(@$$^W4PRM@("BONSCR","FSZHZ3"),14)
 Q FSZ
 ;
FSZPATH(STAM) ; 
 N FSZ S FSZ=$G(@$$^W4PRM@("BONSCR","FSZPATH"),16)
 Q FSZ
 ;
FSZPRN(STAM) ;
 N SZ
 S SZ=$G(@$$^W4PRM@("BONSCR","FSZPRN"),16)
 I $$1024^W4WDSCR S SZ=SZ-2
 Q SZ
 ;
FSZPRNNM(STAM) ;
 N FSZ S FSZ=$G(@$$^W4PRM@("BONSCR","FSZPRNNM"),18)
 Q FSZ
 ;
FSZHZNMB(STAM) ; 
 N FSZ S FSZ=$G(@$$^W4PRM@("BONSCR","FSZHZNMB"),16)
 Q FSZ
 ;
FSZMSG(STAM) ; 
 N FSZ S FSZ=$G(@$$^W4PRM@("BONSCR","FSZMSG"),16)
 Q FSZ
 ;
OPENORD(STAM) ; 
 Q $G(@$$^W4PRM@("BONSCR","OPEN"))
 ; 
OPENORDALL(STAM) ; 
 Q ($$OPENORD="ALL")!$$OPENALL
 ; 
SMALLHD(STAM) ; 
 Q $G(@$$^W4PRM@("BONSCR","SMALLHD"))
 ; 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
