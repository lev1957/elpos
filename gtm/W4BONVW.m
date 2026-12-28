W4BONVW ; [ 28.12.26 09:02 ] [ 27.12.26 09:07 ] [ 27.07.26 18:45 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(%ARG("SHOW"))=0 Q
 ;
 ;; -- SHURA RISHONA MUZEGET BE W4BONHD ( PRNLST )
 ;
 I $G(%ARG("READY")) S %ARG("NORDYIT")=0,%ARG("FIRE")=0
 ;
 S @$$^W4PRM@("BONWND")=2 ; --> ^W4BONNEW
 ;
 I $$BONNEW^W4PRM D ^W4BONNEW Q
 ;
 I $$BONWND^W4PRM=1 D ^W4BONWND Q
 ;
 D INIT
 D PUT^%W1PRM("CURPRN",CURPRN)
 W "<br>",!
 ;
 W "<table width=""100%"" style=""font-size:"_$$^W3FSZ($$FSZHD)_""" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""0"">",!
  W "<tr>"
   W "<th width=""7%"">"_$$^%W1DICT("ORDER")_"</th>"
   W "<th width=""5%"">"_$$^%W1DICT("READY")_"</th>"
   W "<th width=""15%"">"_$$^%W1DICT("PRINTTIME")_"</th>"
   W "<th width=""11%"">"_$$^%W1DICT("TABLEORCUST")_"</th>"
   W "<th width=""15%"">"_$$^%W1DICT("DESCRIPTION")_"</th>"
   W "<th width=""22%"">"_$$^%W1DICT("ADDRESS")_"</th>"
   W "<th width=""14%"">"_$$^%W1DICT("DESTINTIME")_"</th>"
   W "<th width=""10%"">"_$$^%W1DICT("TIMEAFTERRCV")_"</th>"
  W "</tr>",!
  ;
  I 'CURPRN G ET
  ;
  S SHORD=0
  N DRC S DRC=1
  ;;I $G(READY) S DRC=-1
  S PRN=CURPRN D
  .S TIME="" F  S TIME=$O(@$$^W4BON(READY)@(DT,PRN,TIME),DRC) Q:TIME=""  D
  ..S HZ="" F  S HZ=$O(@$$^W4BON(READY)@(DT,PRN,TIME,HZ),DRC) Q:HZ=""  D
  ...I $G(%ARG("ORD")),HZ'=%ARG("ORD") Q
  ...I $E($G(%ARG("ORD")))="T",$$NMB^W4HZMST(HZ)'=$E(%ARG("ORD"),2,20) Q
  ...S IND=DT_"~"_PRN_"~"_TIME_"~"_HZ
  ...I $G(%ARG("FIRE")),'$$FIRE(IND) Q
  ...I $G(%ARG("ORD"))="",+READY=0!(+READY=2) S @$$^W4MAIN("TMPBON1")@(IND)=""
  ...W "<tr id=""tr"_IND_""" ",!
  ... W "style=""" 
  ... D
  .... I $$DEL(HZ) W "background-color:black;color:red;" Q
  .... I $$FIRE(IND) W "color:red;"
  ... W "font:size:"_$$^W3FSZ($$FSZHDORD)
  ...W """>"
  ... W "<td id=""nomord"_IND_""" onClick=""OnClickOrd('"_HZ_"')"" "_$$STYLE(HZ,"C")_">"_HZ_"</td>"
  ... D TDREADY(IND)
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
 W "<tr id=""ord"_PRM_""" name=""ord"" "
  W "style=""display:"_DISP_""">"
  W "<td colspan=""8"">"
   W "<table width=""100%"" id=""tblord"_PRM_""" dir="""_$$^%W1DIR_""" cellspacing=""0"" "
    W "style=""font-size:"_$$^W3FSZ($$FSZHZ)_""" ",!
   W ">"
   ;
  S ITREADY=0
  S SHB="" F  S SHB=$O(@$$^W4BON(READY)@(DT,PRN,TIME,HZ,SHB)) Q:SHB=""  D
  .S REF=$G(^(SHB))
  .
  .I $E(REF)="!" D  Q
  ..W "<tr "
  .. D
  ... I $$DEL(HZ) W "style=""background-color:black;color:red"" " Q
  ... W "style=""background-color:white"" " Q
  ..W ">"
  .. W "<td>&nbsp;</td>"
  .. W "<td>&nbsp;</td>"
  .. W "<td colspan=""3"" style=""font-size:"_$$^W3FSZ(18)_";color:brown"">"
  ..  W "*** "_$$H2U^%L1FRM($E(REF,2,255))_" ***"
  .. W "</td>"
  .. W "<td>&nbsp;</td>"
  ..W "</tr>",!
  .
  .S ST=$G(@REF)
  .S UR=$L(REF,",")-1  
  .N IND S IND=PRM_"~"_SHB
  .S ITREADY=$$ITREADY(IND)
  .
  .I UR=1 S CD=$P(ST,"\") I $$^W4CDSRV(CD) Q
  .
  .W "<tr id=""trord"_IND_""" "
  .
  .I UR=1 D
  .. S CD=$P(ST,"\")
  .. W " style=""font-size:"_$$^W3FSZ($$FSZHZ1)
  .. W ";border-top:1px dotted grey" 
  .. I $$ISFIRE^W4FIRE(CD),$P(ST,"\",5)>0 D
  ... I 'ITREADY W ";color:red"
  .
  .I UR>1 D
  .. W " style=""font-size:"_$$^W3FSZ($$FSZHZ2)
  .
  .D
  ..I $$DEL(HZ) W ";background-color:black;color:red" Q
  ..I ITREADY W ";background-color:lightgrey;color:grey" Q
  .. W ";background-color:white" Q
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
  ..;;N CD1 S CD1=CD I $$NOHZMPAR S CD1="&nbsp;"
  ..N CD1 S CD1=""
  ..S NM=$P(ST,"\",3)
  ..S QN=$P(ST,"\",5)
  ..
  ..I $$ISFIRE^W4FIRE(CD),QN>0 D
  ...S CD1="&nbsp;",QN=""
  ...S NM="!!! ----------- "_NM_" ---------- !!!"
  ..
  ..S HRA=$P(ST,"\",8)
  ..S HRA=$$^W4CLRMVC(HRA)
  ..S HRA=$$CLRHR^W4HZTH(HRA)
  ..
  ..W "<td width=""6%"">&nbsp;</td>"
  ..D TDITREADY(IND)
  ..W "<td width=""15%"">"_$$NBSP^%L1FRM(3)_$$PCQN(IND,QN)_"</td>"
  ..W "<td width=""40%"">"_$$H2U^%L1FRM(NM)_"</td>"
  ..W "<td "_$$STLHRA(ITREADY)_" width=""29%"" >"_$$H2U^%L1FRM(HRA)_"</td>"
  ..D TDITTIMEREADY(IND)
  ..W "</tr>",!
  .
  .N COLORADD S COLORADD="green" 
  .I ITREADY S COLORADD="grey"
  .
  .I UR=2 D  ; --- ADD LEVEL 1
  ..S NMT0=""
  ..I URN=3 Q
  ..S CDT=$$^%L1IND(REF,3)
  ..N CDT1 S CDT1=CDT I $$NOHZMPAR S CDT1="&nbsp;"
  ..S NMT=$P(ST,"\",1)
  ..N NM0 S NM0=$$NM0(REF) S NM0=""
  ..S NMT=NM0_" "_$$POINTER_" <span style=""color:"_COLORADD_";font-size:"_$$^W3FSZ($$FSZPATH)_""">"_$$H2U^%L1FRM(NMT)_"</span>"
  ..D STADD(ST,IND,1)
  .
  .I UR=3 D  ; --- ADD LEVEL 2
  ..S CDT=$P(ST,"\",1)
  ..I CDT D  Q
  ...N CDT1 S CDT1=CDT I $$NOHZMPAR S CDT1="&nbsp;"
  ...S NMT=$P(ST,"\",2),NMT0=NMT
  ...N PRFX S PRFX=$$NM0(REF)
  ...S PRFX=""
  ...I +CDT'=+$$^%L1IND(REF,3) S PRFX=$$NBSP^%L1FRM(3) ; $$NM1(REF)
  ...S NMT=PRFX_" "_$$POINTER_" <span style=""color:"_COLORADD_";font-size:"_$$^W3FSZ($$FSZPATH)_""">"_$$H2U^%L1FRM(NMT)_"</span>"
  ...D STADD(ST,IND,2,0)
  ..
  ..S CDT=$P(ST,"\",4)
  ..N CDT1 S CDT1=CDT I $$NOHZMPAR S CDT1="&nbsp;"
  ..S NMT=$P(ST,"\",5)
  ..N PRFX S PRFX=$$NM0(REF)
  ..;;S PRFX=$$NM1(REF)_"=>"
  ..S PRFX=$$NBSP^%L1FRM(5)_$$POINTER
  ..S NMT=PRFX_" <span style=""color:brown;font-size:"_$$^W3FSZ($$FSZHZ3)_""">"_$$H2U^%L1FRM(NMT)_"</span>"
  ..D STADD(ST,IND,2,1)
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
PCQN(INDSH,QN)
 N ST,DTORD,PRNORD,TIMEORD,ORD,SHI
 D PARSEIND1(INDSH)
 ;
 I $$VVMSK(ORD),'$G(ITREADY) D  Q ST
 .S ST="<input type=""text"" id=""qn"_INDSH_"""  size=""5"" readonly=""readonly"" "
 .S ST=ST_" style=""font-size:"_$$^W3FSZ(16)_""" "
 .S ST=ST_" onClick=""ClickQn(this)"" "
 .S ST=ST_"value="""_$J(QN,3,3)_""" />" 
 ;
 I QN[":"!(QN["|")!(QN["+") D
 .S QN=+QN_" "_$$^W4SHOWPZ(QN,20)
 Q QN
 ;
 ;
POINTER(STAM) ;
 Q "<span style=""color:grey;font-weight:bold"">></span>"
 ;
STLCD(STAM) ;
 Q " style=""color:grey"" "
 ;
STLHRA(ITREADY) ;
 I ITREADY Q " style=""color:grey"" "
 Q " style=""color:brown"" "
 ;
STADD(ST,INDSH,PR,COLOR) ;
 N QNT,HRT
 S QNT=$P(ST,"\",3)
 S HRT=$P(ST,"\",$S($G(PR)=2:6,1:4))
 S HRT=$$CLR^W4CLRMN(HRT)
 W "<td colspan=""2"" width=""10%"">&nbsp;</td>"
 W "<td "
  I +$G(COLOR)=0,'$G(ITREADY) W " style=""color:green"" "
  I $G(COLOR)=1,'$G(ITREADY) W " style=""color:brown"" "
 W ">"_$$PCQN(INDSH,QNT)_"</td>"
 W "<td>"_NMT_"</td>"
 W "<td "_$$STLHRA(ITREADY)_">"_$$H2U^%L1FRM(HRT)_"</td>"
 W "<td colspan=""2"">&nbsp;</td>"
 Q
 ;
TDREADY(N) ;
 N DTORD,PRNORD,TIMEORD,ORD
 D PARSEIND(N)
 W "<td id=""tdrd"_N_""" "_$$STYLE1(N,"C")
  I $$BONNEW^W4PRM W "width=""15%"" "
 W ">"
 ;
 I $G(%ARG("BIG")) W "&nbsp;</td>" Q
 ;
 W "<input id=""chkready"_N_""" type=""checkbox"" "
  W " style=""display:none;"" "
  I $$READY(N) W "  checked=""checked"" "
  W "  onClick=""ClickReady('"_N_"',this)"" />"
 W "<label id =""lbready"_N_""" for=""chkready"_N_""">"
  N RZ S RZ=35 I $$1024^W4WDSCR S RZ=30
  I '$$READY(N) D
  .I $$BONNEW^W4PRM W "<img src=""w4bonrnd.png"" class=""roundsize"" />" Q
  .W "<img src=""w4chkboxn.png"" height="""_RZ_""" width="""_RZ_"px"">"
  I $$READY(N) D
  .I $$BONNEW^W4PRM W "<img src=""w4bonrndfull.png"" class=""roundsize"" />" Q
  .W "<img src=""w4chkboxc.png"" height="""_RZ_""" width="""_RZ_"px"" >"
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
TMRDY(N) ;
 N DTORD,PRNORD,TIMEORD,ORD
 D PARSEIND(N)
 I DTORD=""!(PRNORD="")!(TIMEORD="")!(ORD="") Q 0
 I $D(@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)) Q $G(^(ORD))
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
 I SHI1,$D(@$$^W4BON@(DTORD,PRNORD,TIMEORD,ORD,SHI1,"READY")) Q 1
 Q 0
 ; 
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
 I $G(DTORD)=""!($G(PRNORD)="")!($G(TIMEORD)="")!($G(ORD)="") Q
 W "<td id=""tditrd"_N_""" align=""center"" style=""width:5%"" >"
 I $D(@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD))!$$VVMSK(ORD) W "&nbsp;</td>" Q
 I $G(%ARG("BIG")) W "&nbsp;</td>" Q
 ;
 W "<input id=""chkitready"_N_""" type=""checkbox"" "
  W " style=""display:none;"" "
  I $$ITREADY(N) W "  checked=""checked"" "
  W "  onClick=""ClickItReady('"_N_"',this)"" />"
  ;
 W "<label id =""lbitready"_N_""" for=""chkitready"_N_""">"
  N RZ S RZ=35
  I $$BONWND^W4PRM S RZ=25
  I '$$ITREADY(N) W "<img src=""w4bonrnd.png"" height="""_RZ_""" width="""_RZ_"px"">"
  I $$ITREADY(N) W "<img src=""w4bonrndfull.png"" height="""_RZ_""" width="""_RZ_"px"" >"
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
 I $$BONWND^W4PRM Q "darkred"
 ;
 N HZ S HZ=$P(IND,"~",4)
 I $$DEL(HZ) Q "background-color:black;color:red"
 I $$READY(IND) Q "background-color:yellow"
 Q "background-color:lightyellow"
 ;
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
 ;
CLICKREADY(PRM) ;
 N DEV S DEV=$$^W4MYDVN
 ;;S ^AA("W4BONVW-CLICKREADY","PRM")=PRM_"^"_DEV_"^"_$G(%REM)
 ;
 N IND S IND=$P(PRM,";")
 N RD S RD=$P($P(PRM,";",2),"^")
 N CONFIRM S CONFIRM=$P(PRM,";",3)
 N MQN S MQN=$P(PRM,";",4)
 N DTORD,PRNORD,TIMEORD,ORD
 ;
 D PARSEIND(IND)
 I 'DTORD S DTORD=$$^W4DZ
 I ORD="" Q 0
 ;
 ;;I 'RD,'CONFIRM Q "CONFIRMRD"  ; --- 06.10.22
 I RD,'CONFIRM Q "CONFIRMNRD"
 ;
 I TIMEORD=""!('PRNORD),$$BONWND^W4PRM D  G CE
 .D DEVLIST(DEV)
 .N TMO 
 .I 'RD D  Q
 ..S PRNORD="" F  S PRNORD=$O(@$$^W4BON(0)@(DTORD,PRNORD)) Q:PRNORD=""  I $D(MPRN(PRNORD)) D
 ...S TMO="" F  S TMO=$O(@$$^W4BON(0)@(DTORD,PRNORD,TMO)) Q:TMO=""  D
 ....I '$D(@$$^W4BON(0)@(DTORD,PRNORD,TMO,ORD)) Q
 ....D TOREADY(DTORD,PRNORD,TMO,ORD)
 ..
 ..I $$MDBYAD^W4PRM D
 ...I $G(@$$^W4PRM@("NOMDBJ")) D MDB(JB,ORD) Q
 ...J MDB(JB,ORD) Q
 .
 .S PRNORD="" F  S PRNORD=$O(@$$^W4BON(1)@(DTORD,PRNORD)) Q:PRNORD=""  I $D(MPRN(PRNORD)) D
 ..S TMO="" F  S TMO=$O(@$$^W4BON(1)@(DTORD,PRNORD,TMO)) Q:TMO=""  D
 ...I '$D(@$$^W4BON(1)@(DTORD,PRNORD,TMO,ORD)) Q
 ...D TONREADY(DTORD,PRNORD,TMO,ORD)
 ;
 ;;I $D(@$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)),'CONFIRM Q "CONFIRMRD"  ; --- 06.10.22
 I $D(@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)),'CONFIRM Q "CONFIRMNRD"
 ;
 ;;I 'RD S ^AA("W4BONVW",ORD,"PRM")=PRM
 ;
 I 'RD,$$VVMSK(ORD) D
 .N I F I=1:1:$L(MQN,"|") D
 ..N A S A=$P(MQN,"|",I)
 ..N SH,QN S SH=$P(A,"^"),QN=$P(A,"^",2)
 ..I SH["~" S SH=$P(SH,"~",5)
 ..Q:'SH
 ..N REF S REF=$G(@$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD,SH)) Q:REF=""
 ..I $L(REF,",")=2 D  Q
 ...N MH S MH=$P($G(@REF),"\",4)
 ...S $P(@REF,"\",5)=QN
 ...S $P(@REF,"\",7)=$J(QN*MH,2,2)
 ..I $L(REF,",")>2 D  Q
 ...S $P(@REF,"\",3)=QN
 ...I $L(REF,",")>3 D  Q
 ....N REF1 S REF1=$P(REF,",",1,$L(REF,",")-1)_")"
 ....S SQN=0 
 ....N N1 S N1="" F  S N1=$O(@REF1@(N1)) Q:N1=""  I N1 D
 .....N A S A=$G(^(N1))
 .....I $P(A,"\") S SQN=SQN+$P(A,"\",3)
 ....S $P(@REF1,"\",3)=SQN
 .
 .D ^W4CALC(ORD)
 ;
 ;
 I $D(@$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)) D  G CE
 .D TOREADY(DTORD,PRNORD,TIMEORD,ORD)
 .
 .I $$MDBYAD^W4PRM D MDB(JB,ORD) ; -- WAS J -- 27.12.26
 . 
 .;;I $$PAPJ^W4PRM,$$TAKEAWAY^W4HZMST(ORD) D
 ..N PRM S PRM=$$NAME^W4HZMST(ORD)_"<>"_ORD_"<><E>&#x1F355;<E>"
 ..N HD S HD="" ;; HD="PapaJohns"
 ..J SMSTIME^W4SNDSMS(JB,ORD,PRM,HD,1,6)
 ;
 I $D(@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)) D TONREADY(DTORD,PRNORD,TIMEORD,ORD) G CE
 ;
CE Q 1
 ;
 ;
MDB(JB,ORD) ;
 I '$G(@$$^W4PRM@("NOMDBJ")) S JB=JB+($R(10)*.01)
 D ^W4MDBPC(ORD) ; -- 25/08/22
 N HZM S HZM=ORD
 I $$PAPJ^W4PRM D
 .N W4BONVW S W4BONVW=""
 .D HZMMSL^W4HZMIT
 .I $$WOLTNMB^W4HZMST(HZM)!$$WOLT^W4HZMST(HZM) D SGPSL^W4DLVORD(HZM,9998) ; -- -04/11/24
 .I $$TAKEAWAY^W4HZMST(HZM) S W4BONVW="" D SGPSL^W4DLVORD(HZM,9998) Q  ; 
 Q
 ;
 ;
TOREADY(DTORD,PRNORD,TIMEORD,ORD)
 K @$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)
 M @$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)=@$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)
 S @$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)=$H
 K @$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)
 S @$$^W4ORD@(ORD,"READY")=$H
 Q
 ;
TONREADY(DTORD,PRNORD,TIMEORD,ORD)
 K @$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)
 M @$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)=@$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)
 S @$$^W4BON(0)@(DTORD,PRNORD,TIMEORD,ORD)=""
 K @$$^W4BON(1)@(DTORD,PRNORD,TIMEORD,ORD)
 Q
 ;
CLICKITREADY(PRM) ;
 N IND S IND=$P(PRM,";")
 N RD S RD=$P(PRM,";",2)
 N MQN S MQN=$P(PRM,";",3)
 N DTORD,PRNORD,TIMEORD,ORD
 D PARSEIND1(IND)
 I DTORD=""!(PRNORD="")!(TIMEORD="")!(ORD="")!(SHI="") Q 0
 ;
 I '$D(@$$^W4BON@(DTORD,PRNORD,TIMEORD,ORD,SHI)) Q 0
 ;
 I RD="true" D
 .S @$$^W4BON@(DTORD,PRNORD,TIMEORD,ORD,SHI,"READY")=$H
 
 ;
 I RD'="true" D
 .K @$$^W4BON@(DTORD,PRNORD,TIMEORD,ORD,SHI,"READY")
 Q 1
 ;
CHECKED(PRM) ;
 I $$SHOWREADY,PRM="ready" Q 1
 I '$$SHOWREADY!$$SHOWALL,PRM="notready" Q 1
 I $$OPENALL,PRM="openall" Q 1
 I $$SHOWFIRE,PRM="fire" Q 1
 I $$SHOWNORDYIT,PRM="nordyit" Q 1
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
SHOWNORDYIT(STAM) ;
 Q $G(%ARG("NORDYIT"))
 ;
DEVLIST(MY,CURPRN) ;
 N N,A,MDP K MPRN
 S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  D
 .S A=$G(^(N))
 .S MDP=$P(A,"\",3)
 .
 .I $$SUGDEV^W4HZMPC(MDP)'=0 Q
 .I $G(CURPRN),(MDP_"-"_N)'=CURPRN Q
 .I $P(A,"\",4)["zewacn" Q
 .D  ;I $G(@$$^W4DEV@(+MDP))=$G(@$$^W4DEV@(MY)) D
 ..S MPRN(MDP_"-"_N)=$P(A,"\",4)
 Q
 ;
 ;
 ;
PRNLST(CURPRN,READY) ;
 I $$BONNEW^W4PRM Q
 ;
 N (JB,%ARG,%REM,CURPRN,READY,MPRN)
 I '$G(CURPRN) S CURPRN=$$CURPRN
 I '$D(MPRN) D DEVLIST($$^W4MYDVN)
 S READY=+$G(READY)
 Q:$$SMALLHD
 ;
 W "<table id=""tbprnlst"" border=""0"" align=""center"" width=""100%"" "
   S SZ=$$FSZPRN
   W "style=""font-size:"_$$^W3FSZ(SZ) ;;_";font-weight:bold"
   I $$CLRBONFG^W4PRM'="" W ";color:"_$$CLRBONFG^W4PRM
   W " "" "  
 W ">"  
  W "<tr "
    I $$1024^W4WDSCR W "style=""font-weight:bold"" "
  W ">"
    N WD S WD=0
    ;
    I +$$BONWND^W4PRM=0 D TDOPENALL ; ---- OLD VERSION
    ;
    S WD1=$S($$1024^W4WDSCR:"91",1:126)_"px"
    W "<td width="""_WD1_""" >"
     W $$^%W1DICT("HIDEREADYITEMS") S WD=WD+WD1
    W "</td>"
    ;
    S WD1=$S($$1024^W4WDSCR:4,1:4)_"%"
    W "<td width="""_WD1_""" align=""center"" >"
     D KINDSHOW("nordyit") 
    W "</td>"
    ;
    W "<td "_$$INV^%W1ALIGN
     S WD1=$S($$1024^W4WDSCR:4,1:4)_"%"
     W " width="""_WD1_""" style=""font-weight:bold;color:red"" " S WD=WD+WD1
    W ">"
     W $$^%W1DICT("FIRE")
    W "</td>"
    ;
    S WD1=$S($$1024^W4WDSCR:2,1:3)_"%"
    W "<td width="""_WD1_""" align=""center"">" S WD=WD+WD1
     D KINDSHOW("fire")
    W "</td>"
    ;
    S WD1=$S($$1024^W4WDSCR:1,1:2)_"%"
    W "<td WIDTH="""_WD1_""">&nbsp;</td>" S WD=WD+WD1
   ;
   
   S WD1=$S($$1024^W4WDSCR:10,1:10)_"%"
   W "<td width="""_WD1_""">"
    N SZF S SZF=$S($$1024^W4WDSCR:16,1:18)
    W "<select id=""waiter"" style=""font-size:"_$$^W3FSZ(SZF)_";font-weight:100"" onChange=""Show4Waiter()"" >",!
     W "<option>"_$$^%W1DICT("CHOICEWTR")_"</option>",!
     D
    .N N S N="" F  S N=$O(@$$^W4GL("NAME")@(N)) Q:N=""  D
    ..I $G(@$$^W4GL("FILE")@(N,"CIO"))'="I" Q
    ..I '$$GET1^W4LEVPR(N,"PAIL") Q
    ..I '$$GET1^W4LEVPR(N,"MTIP") Q
    ..W "<option value="""_N_""">"_$$H2U^%L1FRM($$SHORT^W4NAME(N))_"</option>",!
    W "</select>",!
   W "</td>",!
   ;
   S WD1=$S($$1024^W4WDSCR:2,1:2)_"%"
   W "<td width="""_WD1_""">&nbsp;</nbsp;>",!
   ;
   S WD1=$S($$1024^W4WDSCR:12,1:10)_"%"
   W "<td width="""_WD_""">"
    W "<select id=""group"" style=""font-size:"_$$^W3FSZ(SZF)_";font-weight:100"" onChange=""Show4Group()"" >",!
     W "<option>"_$$^%W1DICT("CHOICEGRIT")_"</option>",!
     D ^W4ABCKVZ    
     N TMPABC S TMPABC=$$TMPABC^W4ABCKVZ
     N N,II S N="",II=0 F  S N=$O(@TMPABC@(N)) Q:N=""  D
     .S NN=$G(^(N)) Q:NN=""
     .N SUG1 S SUG1=$G(@$$^W4GL("PARSUG")@(NN))
     .I '$$^W4VWGR(NN) Q
     .W "<option value="""_NN_""">"_$$H2U^%L1FRM(SUG1)_"</option>",!
    W "</select>",!
   W "</td>",!
   ;
   S WD1=$S($$1024^W4WDSCR:$S($D(MPRN)>9:1,1:10),1:2)_"%"
   W "<td width="""_WD1_""">&nbsp;</nbsp;>",!
   ;
   W "<td>"
    D ^W4BTN("ITCNC","ItCnc()","BLUE")
   W "</td>",!
   ;
   S WD1=$S($$1024^W4WDSCR:7,1:2)_"%"
   W "<td width="""_WD1_""">&nbsp;</nbsp;>",!
   ;
   S WD=WD+50
   ;
   S N="" F  S N=$O(MPRN(N)) Q:N=""  D
   .W "<td onClick=""ClickPrn('"_N_"')"" width=""7%"" " S WD=WD+7
   .W " style=""text-align:center;border:2px solid;"_$$RAD^W3CSM("8px")_";cursor:pointer"
   . D
   . .I $G(CURPRN),N=CURPRN W ";background-color:yellow" Q
   . .I $D(@$$^W4BON(READY)@($$^W4DZ,N)) W ";background-color:lightyellow" Q
   . .W ";background-color:lightgrey"
   . W ";color:black" 
   .W """>"
   . W $$H2U^%L1FRM(MPRN(N))
   .W "</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
INIT ;
 I $G(%REM) D PUT^%W1PRM("REM",%REM)
 ;;S ^AA("REM")=$G(%REM)
 D INIT^W4MYDVN
 S DT=$G(%ARG("DT"))
 I 'DT S DT=$$^W4DZ
 ;
 S CURPRN=$$CURPRN
 ;
 ;
 I $G(%ARG("READY"))="",$$GETP^%W1PRM("READY") D
 .S %ARG("READY")=$$GETP^%W1PRM("READY")
 ;
 S READY=+$G(%ARG("READY"))
 D PUT^%W1PRM("READY",READY)
 ;
 I $G(%ARG("ORD"))="" D
 .K @$$^W4MAIN("TMPBON1")
 ;
 I $$SHOWALL D
 .K @$$^W4BON(2)
 .M @$$^W4BON(2)@(DT)=@$$^W4BON(0)@(DT)
 .M @$$^W4BON(2)@(DT)=@$$^W4BON(1)@(DT)
 ;
 S DT="" F  S DT=$O(@$$^W4BON(2)@(DT)) Q:DT=""  D
 .S PRN="" F  S PRN=$O(@$$^W4BON(2)@(DT,PRN)) Q:PRN=""  D
 ..S TIM="" F  S TIM=$O(@$$^W4BON(2)@(DT,PRN,TIM)) Q:TIM=""  D
 ...S ORD="" F  S ORD=$O(@$$^W4BON(2)@(DT,PRN,TIM,ORD)) Q:ORD=""  D
 ....I $D(@$$^W4BON(1)@(DT,PRN,TIM,ORD)) S @$$^W4BON(2)@(DT,PRN,TIM,ORD)=1 Q
 ....S @$$^W4BON(2)@(DT,PRN,TIM,ORD)=0
 ;
 I $$BONSCR^W4PRM D
 .I $G(%ARG("BIGSHOW"))="" D
 ..I $$WNDROWS^W4PRM=2 S %ARG("BIGSHOW")=0 Q
 ..S %ARG("BIGSHOW")=1
 Q
 ;
 ;
PRNNM ;
 W "<p style=""color:brown;text-align:center;font-size:"_$$^W3FSZ($$FSZPRNNM)_";"_$$FONTFM^W3CSS_""">"
  S MDPNM=$$MDPNM(CURPRN)
  W $$^%W1DICT("PRINTER")_" : "_$$H2U^%L1FRM(MDPNM)
 W "</p>",!
 Q
 ;
KOT ;
 I $$BONNEW^W4PRM D ^W4BONHD Q
 ;
 N FSZ S FSZ=$$FSZKOT
 W "<table border=""0"" align=""center"" style=""font-size:"_$$^W3FSZ(FSZ)_";width:100%"">",!
  W "<tr "
    I $$CLRBONFG^W4PRM'="" W "style=""color:"_$$CLRBONFG^W4PRM_""" "
  W ">"  
   I $$BONWND^W4PRM D
   .W "<td>"
   .  S (HGI,WDI)=35
   .  I +$G(%ARG("BIGSHOW"))=0 D  Q
   ..  W "<img src=""w4bigscr.png"" width="""_WDI_"px"" height="""_HGI_"px"" onClick=""BigShow('1')"" />"
   .  W "<img src=""w4smlscr.png"" onClick=""BigShow('0')"" />"
   .W "</td>"
   ;
   W "<td "
    W $$INV^%W1ALIGN 
    I $$1024^W4WDSCR W "style=""font-weight:bold"" "
    I '$$1024^W4WDSCR W " width=""5%"" "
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
    N SZI S SZI=6 I $$1024^W4WDSCR S SZI=4
    W "<input id=""srcord"" type=""text"" size="""_SZI_""" "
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
   D
   .N SZ,PD S SZ=14,PD=5 I $$1024^W4WDSCR S SZ=12,PD=1
   .W "<td>"
   . D ^W4BTN("ORDER","Show('0')","GREEN","",SZ,PD)
   .W "</td>"
   .W "<td>"
   . D ^W4BTN("TABLE","Show('1')","GREEN","",SZ,PD)
   .W "</td>"
   .W "<td>"
   . W "<table width=""100%"" align=""center"" style=""background-color:black"" >",!
   .  W "<tr>" 
   .  I $G(%ARG("SHORT")) D 
   .  . W "<td>"
   .  .  W "<img src=""w4expand.png"" width=""40px"" height=""40px"" onClick=""HdShow('0')"" />"
   .  . W "</td>"
   .  I '$G(%ARG("SHORT")) D 
   .  . W "<td>"
   .  .  W "<img src=""w4collapse.png"" width=""40px"" height=""40px"" onClick=""HdShow('1')"" />"
   .  . W "</td>"
   .  W "</tr>",! 
   . W "</table>",!
   .W "</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
CRTMP2(READY,DT,PRN) ;
 S TMPBON2=$$^W4MAIN("TMPBON2")
 L +@TMPBON2:1
 K @TMPBON2
 N TIME,HZ,IND
 S TIME="" F  S TIME=$O(@$$^W4BON(READY)@(DT,PRN,TIME)) Q:TIME=""  D
 .S HZ="" F  S HZ=$O(@$$^W4BON(READY)@(DT,PRN,TIME,HZ)) Q:HZ=""  D
 ..S IND=DT_"~"_PRN_"~"_TIME_"~"_HZ
 ..S @TMPBON2@(IND)=""
 L -@TMPBON2:1
 Q
 ;
 ;
NEWORDS(CURPRN) ;
 N (JB,%ARG,%REM,CURPRN)
 ;
 D INIT
 D DEVLIST($$^W4MYDVN)
 I '$G(CURPRN),'$D(MPRN) Q ""
 ;
 S READY=$$GETP^%W1PRM("READY")
 I READY="" S READY=0
 ;
 I READY Q ""  ; -- 8.12.22
 ;
 S DT=$$^W4DZ
 ;
 S TMPBON3=$$^W4MAIN("TMPBON3")
 S TMPBON2=$$^W4MAIN("TMPBON2")
 ;
 I $G(CURPRN) D CRTMP2(READY,DT,CURPRN)
 ;
 I '$G(CURPRN) D
 .S PRN="" F  S PRN=$O(@$$^W4BON(READY)@(DT,PRN)) Q:PRN=""  I $D(MPRN(PRN)) D CRTMP2(READY,DT,PRN)
 ;
 S OK=0
 S IND="" F  S IND=$O(@TMPBON2@(IND)) Q:IND=""  I '$D(@TMPBON3@(IND)) S OK=1,MNEW(IND)=""
 ;
 I $$BONNEW^W4PRM D
 .D ORDS^W4BONNEW(DT,$G(CURPRN))
 .S LASTSCR=$$GETP^%W1PRM("STARTORD")+$$WNDCOLS^W4BONNEW
 .S K="" F  S K=$O(ORDSI(K)) Q:K=""  D
 ..I $G(ORDSI(K))'="",$D(MNEW(ORDSI(K))),K'<LASTSCR S OK=2 D PUT^%W1PRM("NEWORDBLINK",1)
 ;
 L +@TMPBON3:1
 K @TMPBON3
 M @TMPBON3=@TMPBON2
 L -@TMPBON3
 ;
 Q OK 
 ;
 ;
CURPRN(STAM) ;
 N CURPRN,FSTIND,DEV
 S DEV=$$^W4MYDVN
 S CURPRN=$G(%ARG("CURPRN"))
 I CURPRN Q CURPRN
 ; 
 S CURPRN="" D PUT^%W1PRM("CURPRN",CURPRN) Q CURPRN  ; *** 10/06/24
 ;
 S CURPRN=$$GETP^%W1PRM("CURPRN")
 I CURPRN Q CURPRN
 N PRN,NPRN
 ;
 D DEVLIST(DEV)
 ;;S FSTIND=$O(MPRN(""))
 ;;I FSTIND S CURPRN=FSTIND D PUT^%W1PRM("CURPRN",CURPRN)
 Q CURPRN
 ;
 ;
MSGORD(IND) ;
 N ST
 S ST="<span style="""_$$MSGSTYLE("RED")_""">"
 S ST=ST_$$^%W1DICT("REFRESHNEWORDERS")
 S ST=ST_"</span>"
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
 .S REF=$G(^(N)) Q:$E(REF)="!"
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
 S SZ=$G(@$$^W4PRM@("BONSCR","FSZPRN"),14)
 I $$1024^W4WDSCR S SZ=SZ-2
 Q SZ
 ;
FSZPRNNM(STAM) ;
 N FSZ S FSZ=$G(@$$^W4PRM@("BONSCR","FSZPRNNM"),18)
 Q FSZ
 ;
FSZHZNMB(STAM) ; 
 N FSZ S FSZ=$G(@$$^W4PRM@("BONSCR","FSZHZNMB"),16)
 I $$1024^W4WDSCR S FSZ=FSZ-2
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
 I $$BONNEW^W4PRM Q 1
 I $G(%ARG("SHORT"))?1N Q %ARG("SHORT")
 Q $G(@$$^W4PRM@("BONSCR","SMALLHD"))
 ; 
DEL(HZ) Q $$DEL^W4DEL(HZ) 
 ;
BKG(HZ) I $$DEL(HZ) Q "black" 
 Q "white" 
 ;
VVMSK(HZ) ; 
 I $G(HZ)<1 Q 0
 I '$$HZM^W4MSL(HZ) Q 0
 I '$$VVMSK^W4PRM Q 0 
 Q 1 
 ;
GETCDQN(PRM) ; 
 N HZ,SHI
 N DTORD,PRNORD,TIMEORD,ORD,IND
 S IND=$E(PRM,3,100)
 D PARSEIND1(IND)
 I DTORD=""!(PRNORD="")!(TIMEORD="")!(ORD="")!(SHI="") Q ";"
 N REF S REF=$G(@$$^W4GL("W4BON")@(DTORD,PRNORD,TIMEORD,ORD,SHI))
 N ST S ST=$G(@REF)
 Q $P(ST,"\")_";"_$P(ST,"\",5)
 ;
GETIND(PRM) ; 
 N DT,ORD,PRN S DT=$$^W4DZ
 S ORD=$P(PRM,";") 
 S PRN=$P(PRM,";",2) 
 Q DT_"~"_PRN_"~~"_ORD 
 ;
STATRD(STAM) ; 
 I $G(%ARG("READY"))'="" Q %ARG("READY") 
 Q +$$GETP^%W1PRM("READY") 
 ;
 ;
TDOPENALL ; 
  S WD1=$S($$1024^W4WDSCR:"6",1:8)_"%"
  W "<td width="""_WD1_""" " S WD=WD+WD1
   I '$$1024^W4WDSCR W $$INV^%W1ALIGN
  W ">"
   W $$^%W1DICT("OPENALL")
   W "</td>"
   S WD1="4%" 
   W "<td width="""_WD1_""" align=""center"" >" S WD=WD+WD1
    D KINDSHOW("openall")
   W "</td>"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 



