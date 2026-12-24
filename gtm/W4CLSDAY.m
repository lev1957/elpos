W4CLSDAY ; [ 28.12.25 14:24 ] [ 24.12.25 18:45 ] [ 07.12.25 14:47 ] 
 N (JB,%ARG,%REM)
 D KILL^%W3DEB("W4CLSDAY")
 D PUT^%W1PRM("CLSDAY",1)
 I $G(%ARG("DLV")) D PUT^%W1PRM("CLSDLV",1)
 I '$G(JB) Q
 ;
 S DZ=$$^W4DZ
 F DT=DZ+1:1:DZ+120 D TKDAT^W4ETHB2(DT)
 ;
 D TMPS^W4MENU
 ;
 I $$PAYOPT,$G(%ARG("OPEN"))="" S %ARG("OPEN")=1
 ;
 S VP="CLSDAY"
 S GL=$$^W4ORD
 ;
 I $G(%REM) D PUT^%W1PRM("REM",%REM)
 ;
 D ^W4IN
 ;
 I $G(%ARG("WAITER")) G WAITER
 ;
 ;------------------------- WAITERS SCREEN DATA  ---------------------------
 S VRM=$$^W4MAIN("VRM")
 N J S J=0 S WAITER="" F  S WAITER=$O(@VRM@(WAITER)) Q:WAITER=""  I WAITER S J=J+1
 N WDTB S WDTB="100%"
 ;
 ;
 W "<table id=""TblOrdBd"" align=""center"" " 
  I $$PAYOPT=2 W "width=""80%"" "
  W "style=""table-layout:fixed;text-align:center"" "
  W "dir="""_$$^%W1DIR_""" border=""1"" cellpadding=""10"" cellspacing=""1"" "
 W ">",!
 W "<thead class=""hdfix"">",!
 W "<tr>" 
  D PRMHW
  F J=1:1:$L(PRMHD,";")-1 D
  .W "<th "_$$FIXSTYLE(PRMWD,J)_">"_$$^%W1DICT($P(PRMHD,";",J))_"</th>"
 W "</tr>",!
 W "</thead>",!
 ;
 S NPP=0
 D PRMHW
 ;
 S VRM=$$^W4MAIN("VRM")
 N VRM1 S VRM1=$$^W4MAIN("VRM1") K @VRM1 ; --- MIUN LEFI ITRA 
 K SSUM
 ;
 I $$PAYOPT'=2 D
 .S WAITER="" F  S WAITER=$O(@VRM@(WAITER)) Q:WAITER=""  I WAITER D
 ..N A S A=$G(^(WAITER))
 ..N ITRA S ITRA=$P(A,"\",8) I 'ITRA S ITRA="A"
 ..S @VRM1@(ITRA,WAITER)=A
 .
 .N ITRA S ITRA="" F  S ITRA=$O(@VRM1@(ITRA)) Q:ITRA=""  D
 ..S WAITER="" F  S WAITER=$O(@VRM1@(ITRA,WAITER)) Q:WAITER=""  I WAITER D
 ...S A=$G(^(WAITER))
 ...D TRWAITERS(WAITER,A)
 ; 
 I $$PAYOPT=2 D
 .S WAITER="" F  S WAITER=$O(@VRM@(WAITER)) Q:WAITER=""  I WAITER D
 ..S A=$G(^(WAITER))
 ..N BALANCE S BALANCE=$$ITRA(A) Q:'BALANCE
 ..D TRWAITERS(WAITER,A)
 .
 .W "<tr style=""background-color:yellow;font-weight:bold"">",! 
 . W "<td>&nbsp;</td><td>&nbsp;</td>"
 .
 . N I0 F I0="INDSOAD","INDITRA","INDSHUL" D
 .. X "S I=$$"_I0
 .. N SUM S SUM=$G(SSUM(I0))  
 .. I I0="INDITRA"!(I0="INDSHUL") S SUM=$J(SUM,2,2)
 .. D 
 ... I I0="INDSOAD" D  Q
 .... W "<td><span>"_$G(SSUM("INDOPSOAD"))_" </span>"
 .... W " <span style=""font-weight:normal"">[ "_SUM_" ]</span>"
 .... W "</td>"
 ...
 ... W "<td>"_SUM_"</td>"
 .W "</tr>",!
 ;
EN W "</table>",!
 W "<br>",!
 ;
 W "</div>",!
 W "<br /><br /><br />",!
 K @VRM1
END Q
 ;
 ;
RKV(FLD,REG) ;
 I $G(REG)="H",FLD'="" Q $$H2U^%L1FRM(FLD)
 I $G(REG)?1N.N Q $J(FLD,REG,REG)
 I FLD="" Q "&nbsp;"
 Q FLD
 ;
RKV1(FLD,REG) ;
 I $G(REG)="H",FLD'="" S FLD=$$H2U^%L1FRM(FLD)
 I FLD["::" S FLD=$$^%W1DICT($P(FLD,"::",2))
 I $G(REG)?1N.N S FLD=$J(FLD,REG,REG)
 I FLD="" Q "&nbsp;"
 N RKV1
 S RKV1="<span style=""font-weight:bold;text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""">"
 S RKV1=RKV1_FLD_"</span>"
 Q RKV1
 ;
RKV2(NOMFLD,REG) ;
 N FLD S FLD=$P($G(@$$^W4MAIN("VRM")@(WAITER)),"\",NOMFLD)
 I $G(REG)="H",FLD'="" S FLD=$$H2U^%L1FRM(FLD)
 I $G(REG)?1N.N S FLD=$J(FLD,REG,REG)
 I FLD="" Q "&nbsp;"
 N RKV2
 S RKV2="<span style=""font-weight:bold;text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""">"
 S RKV2=RKV2_FLD_"</span>"
 Q RKV2
 ;
SUGT(HZ) ;
 N SUGT S SUGT=""
 I $$MZM^W4HZMST(HZ) S SUGT=$$^W3SHOWTS(1) ;1
 I $$CHK^W4HZMST(HZ) S SUGT=SUGT_"<br>"_$$^W4SHOWTS(HZ,2)
 I $$CA^W4HZMST(HZ) S SUGT=SUGT_"<br>"_$$^W3SHOWTS(3)
 I $$ASR^W4HZMST(HZ) S SUGT=SUGT_"<br>"_$$^W4SHOWTS(HZ,4)
 I $$TL^W4HZMST(HZ) S SUGT=SUGT_"<br>"_$$^W3SHOWTS(5)
 I '$$SHUL^W4HZMST(HZ) D  I 'SUGT,$L(SUGT) S SUGT="<span style=""color:grey"">"_SUGT_"</span>"
 .S SUGT=$$CODTS^W4HZMST(HZ) Q:'SUGT
 .I SUGT=1 S SUGT=$$^%W1DICT("WILLPAYCASH")
 .I SUGT=2 S SUGT=$$^%W1DICT("WILLPAYCHECK")
 .I SUGT=3 S SUGT=$$^%W1DICT("WILLPAYCA")
 .I SUGT=4 S SUGT=$$^%W1DICT("WILLPAYASR")
 Q SUGT
 ;
SUM(WAITER,HZ,RKV) ;
 N ST
 S ST="S S"_RKV_"=$G(S"_RKV_")+$$"_RKV_"^W4HZMST(HZ)"
 X ST
 S ST="S S"_RKV_"(WAITER)=$G(S"_RKV_"(WAITER))+$$"_RKV_"^W4HZMST(HZ)"
 X ST
 Q
 ;
 ;
TRWAITERS(WAITER,A) ;
 I $$DLV,$L(WAITER)=5 Q
 S NPP=NPP+1
 N BALANCE S BALANCE=$$ITRA(A)
 
 I $$PAYOPT=2 D TRWAITERS2(WAITER,A) Q
 D TRWAITERS1(WAITER,A)
 Q
 ;
 ;
TRWAITERS1(WAITER,A) ;
 W "<tr "_$$^W4TOUCH_"=""ShowOrders('"_WAITER_"','"_$S(BALANCE:1,1:0)_"')"" "
  W "style=""background-color:"_$S(WAITER=$G(@$$^W4MAIN("VRM")@("CURW")):"lightyellow",BALANCE:"#eaeaea",1:"white")_";cursor:pointer;color:"_$S(BALANCE:"black",1:"grey")_""" "
 W ">"
  S J=0
  S J=J+1
   W "<td style=""background-color:#fafad2;width:"_$P(PRMWD,";",J)_";text-align:center"">"
   W NPP
  W "</td>"
 
  I $$PAYOPT'=2 S J=J+1 W "<td "_$$FIXSTYLE(PRMWD,J)_">"_WAITER_"</td>"
 
  S J=J+1 W "<td "_$$FIXSTYLE(PRMWD,J)_">"
   W "<span style=""font-size:"_$$^W3FSZ(14)_""">"_$$RKV($$NAME(WAITER),"H")_"</span>"
 W "</td>"
  ;
  N I F I=1:1:2,9,3:1:8 D
 . S J=J+1
 . W "<td "_$$FIXSTYLE(PRMWD,J)_">"
 .  W $S((I=$$INDOPORD!(I=$$INDITRA))&$P(A,"\",I):"<b>",1:"")
 .  D
 ..  I I=9 D  Q
 ...  W +$P(A,"\",9)
 ...  I $$PAYOPT,$P(A,"\",11) D
 ....  W " <span style=""color:black;font-weight:bold"">"
 ....   W " [ "_+$P(A,"\",11)_" ]"
 ....  W "</span>"
 ..
 ..  W $$RKV(+$P(A,"\",I),$S(I<3:"",1:2))
 .  W $S((I=$$INDOPORD!(I=$$INDITRA))&$P(A,"\",I):"</b>",1:"")
 . W "</td>" 
 ;
 W "</tr>",!
 Q
 ;
 ;
TRWAITERS2(WAITER,A) ; 
 W "<tr "_$$^W4TOUCH_"=""ShowOrders('"_WAITER_"','"_$S(BALANCE:1,1:0)_"')"" "
  W "style=""background-color:"_$S(WAITER=$G(@$$^W4MAIN("VRM")@("CURW")):"lightyellow",BALANCE:"#eaeaea",1:"white")_";cursor:pointer;color:"_$S(BALANCE:"black",1:"grey")_""" "
 W ">"
  S J=0
  S J=J+1
   W "<td style=""background-color:#fafad2;width:"_$P(PRMWD,";",J)_";text-align:center"">"
   W NPP
  W "</td>" S J=J+1
  W "<td "_$$FIXSTYLE(PRMWD,J)_">"
   W "<span style=""font-size:"_$$^W3FSZ(14)_""">"_$$RKV($$NAME(WAITER),"H")_"</span>"
  W "</td>"
  ;;
  N I0 F I0="INDSOAD","INDITRA","INDSHUL" D
  . X "S I=$$"_I0
  . S J=J+1
  . W "<td "_$$FIXSTYLE(PRMWD,J)_">"
  .  W $S((I=$$INDOPORD!(I=$$INDITRA))&$P(A,"\",I):"<b>",1:"")
  .  D
  ..  I I=$$INDSOAD D  Q
  ...  W "<span style=""font-weight:bold"">"_+$P(A,"\",$$INDOPSOAD)_"</span>"
  ...  I $P(A,"\",$$INDSOAD) D
  ....  W " <span style=""color:black"">"
  ....   W " [ "_+$P(A,"\",$$INDSOAD)_" ]"
  ....  W "</span>"
  ..  W $$RKV(+$P(A,"\",I),$S(I<3:"",1:2))
  .  W $S((I=$$INDOPORD!(I=$$INDITRA))&$P(A,"\",I):"</b>",1:"")
  . S SSUM(I0)=$G(SSUM(I0))+$P(A,"\",I)
  . W "</td>" 
  S SSUM("INDOPSOAD")=$G(SSUM("INDOPSOAD"))+$P(A,"\",$$INDOPSOAD)
 W "</tr>",!
 Q
 ;
 ;
WAITER ;
 S WAITER=$G(%ARG("WAITER")) Q:'WAITER
 ;
 ; ------------------------- ORDERS OF WAITER ---------------------------------
 ;
 ;;W "<div align="""_$S($$^%W1DIR="LTR":"right",1:"left")_""" onMouseDown=""parent.CloseMenu()"">"
 W "<div align=""center"" onMouseDown=""parent.CloseMenu()"">"
 W "<table id=""TblOrdWbd"" "
  W "style=""table-layout:fixed;text-align:center"" "
  W " dir="""_$$^%W1DIR_""" border=""1"" "
  W "cellpadding=""8"" cellspacing=""1"" "
 W ">",!
 W "<thead class=""hdfix"">",!
 W "<tr>"
  D STRWORD3
 W "</tr>",!
 W "</thead>",!
 ;
 S NPP=0
 D PRMHW2
 ;
 N CLOSE
 S N="" F  S N=$O(@$$^W4MAIN("VRM")@(WAITER,N)) Q:N=""  D
 .N A S A=$G(^(N))
 .D ^W4OPORD(N)
 .S CLOSE=$$^W4CLOSE(N)
 .I $$TSHL^W4HZMST(N)<.5,$$TSHL^W4HZMST(N)>-.5,'$$SHUL^W4HZMST(N),'$$SHULA^W4HZMST(N),'$$DEL^W4DEL(N) S CLOSE=-1
 .I '$$AMOR^W4PRM,CLOSE'=0,$G(%ARG("OPEN")) Q
 .I $$AMOR^W4PRM,CLOSE'=0,CLOSE'=-1,$G(%ARG("OPEN")) Q
 .
 .S NPP=NPP+1,J=0
 .
 .W "<tr style=""cursor:pointer;height:40px;"
 . W "background-color:"_$S(N=$G(@$$^W4MAIN("VRM")@("CUR")):"lightyellow",$$^W4HZMH(N):"96CE98",CLOSE>0:"white",CLOSE=-1:"lightgreen",1:"#eaeaea")
 .  W ";color:"_$S('$$ORDITRA(A):"grey",1:"black")_""" "
 . W ">",! 
 . S J=J+1 D
 .. W "<td style=""background-color:#fafad2;width:"_$P(PRMWD,";",1)_";text-align:center"">"
 ..  W $$RKV1(NPP)
 .. W "</td>",!
 .
 .S J=J+1 D
 ..W "<td "_$$FIXSTYLE(PRMWD,J)_" "_$$SHOWORD(N)_">"
 .. W $$RKV1(N) ; -- HAZMANA
 ..
 .. I $$HZM^W4MSL(N) D
 ... D BRSPAN
 ...  W $$H2U^%L1FRM($$KTVM^W4HZMST(N))
 ... W "</span>",!
 ... W "<span style=""color:red;font-size:"_$$^W3FSZ(8)_""">"
 ...  W $$SHAA^W4HZMST(N)
 ... W "</span>",!
 ..W "</td>",!
 .
 .N I S J=J+1,I=1
 .W "<td "_$$FIXSTYLE(PRMWD,J)_" "_$$SHOWORD(N)_">" ; -- SHULHAN OR LAKUAH NMB
 . N LK,LK1 S LK=$$ORDLKTB(A),LK1=""
 . W $$RKV1(LK)
 . I $$^W4MSL(LK) D
 . . D BRSPAN W $$H2U^%L1FRM($$NAME^W4HZMST(N))
 . . W "</span>",!
 .W "</td>"
 .
 .S J=J+1
 .W "<td "_$$FIXSTYLE(PRMWD,J)_" "_$$SHOWORD(N)_">" ; -- SOADIM
 . N SOAD S SOAD=$$ORDSOAD(A)
 . I $$HZM^W4MSL(N),'$$MSLSD^W4PRM S SOAD=$S($$SDMSL^W4PRM:1,1:0)
 . W $$RKV1(SOAD)
 .W "</td>"
 .
 .F I=2:1:4 D
 ..S J=J+1
 ..W "<td "_$$FIXSTYLE(PRMWD,J)_" "_$$SHOWORD(N)_">"
 .. W $$RKV1($P(A,"\",I),$S(I=1:"",1:2))
 ..W "</td>"
 .
 .S J=J+1 D
 ..W "<td id=""paid"_N_""" "_$$FIXSTYLE(PRMWD,J)_" align=""center"" >"
 ..D
 ... N SUGT S SUGT=$P(A,"\",10)
 ...
 ... I $L(WAITER)<5,SUGT<2,'$$^W4HZMH(N),'$$DELORD^W4DLVORD(N),'$$^W4CLOSE(N),$$ITRA^W4HZMST(N),WAITER'=9999 D  Q
 .... I $$DT(N)>$$^W4DZ Q
 .... W "<input id=""paycash"_N_""" type=""button"" value="""_$$^%W1DICT("PAYCASH")_""" "
 .... W " style=""font-size:"_$$^W3FSZ(16)_""" "
 .... W " "_$$^W4TOUCH_"=""PayCash('"_N_"')"" />"
 ...
 ... W $$RKV1(SUGT)
 ..W "</td>" ; -- SUG TASHLUM
 .
 .S J=J+1 D
 ..W "<td "_$$FIXSTYLE(PRMWD,J)_" "_$$SHOWORD(N)_">"
 .. W $$RKV1($$ORDITRA(A),2)
 ..W "</td>"
 .
 .I $$PAYOPT=1 D
 ..W "<td "_$$FIXSTYLE(PRMWD,J)_" "_$$SHOWORD(N)_">"
 .. W $$RKV1($$AHTIP(N))
 ..W "</td>"
 .
 .D
 ..I CLOSE=-1 D  Q
 ...S J=J+1
 ...W "<td "_$$FIXSTYLE(PRMWD,J)_" "_$$SHOWORD(N)_">&nbsp;</td>",!
 ..
 ..N BTNVL S BTNVL=$S(CLOSE:$$^%W1DICT("PAYMENTDETAILS"),1:$$^%W1DICT("PAY"))
 ..S J=J+1 D
 ...W "<td "_$$FIXSTYLE(PRMWD,J)_" align=""center"" >"
 ... D 
 ... .I $$^W4HZMH(N) Q
 ... .W " <input type=""button"" style=""width:100%;height:40px"
 ... .W ";font-size:"_$$^W3FSZ($S(CLOSE=0:14,1:12))_""" "
 ... .W " value="""_BTNVL_""" "
 ... .W " onClick=""ShowPayments('"_N_"')""/>"
 ...W "</td>",!
 .W "</tr>",!
 ;
 I N="" S N="END"
 ;
 S @TMPS@(1,"LAST")=N
 ;
 W "</table>",!
 W "<br>",!
 ;
 I 'NPP,$G(%ARG("OPEN")) D
 .W "<script>",!
 .W " MsgI('NOTOPENORDERS')",!
 .W "</script>",!
 ;
 W "</div>",!
 W "<br /><br /><br />",!
 Q
 ;
 ;
SETCUR(ORD) ;
 Q:$D(@$$^W4MAIN("VRM"))<10
 S @$$^W4MAIN("VRM")@("CUR")=ORD
 Q
 ;
SETCURW(WAITER) ;
 Q:$D(@$$^W4MAIN("VRM"))<10
 S @$$^W4MAIN("VRM")@("CURW")=WAITER
 Q
 ;
 ;
BRSPAN W "<br><span style=""font-size:"_$$^W3FSZ(8)_";color:darkblue"">"
 Q
 ;
 ;
KB ;
 D ^W4IN
 D CRVRM(P1DZ)
 I $G(%ARG("WAITER")) G KBW
 ;
 ;-------------------------------- WAITERS HEADER SCREEN ---------------------
 D KILL^%W1PRM("NMB")
 D KILL^%W1PRM("HZM")
 ;
 I $$GET^%W1PRM("DLVCSR")?1N D
 .D KILL^%W1PRM("DLVCSR0")
 .D PUT^%W1PRM("DLVCSR0",$$GET^%W1PRM("DLVCSR"))
 .D KILL^%W1PRM("DLVCSR")
 ;
 W "<div align=""center"">",! ; -- TOP
  D STRHD1 
  I '$$PAYOPT D STRHD2
 W "</div>",!
 ;
 I '$$PAYOPT D XYZ
 ;
 Q
 ;
 ;
KBW ; --------------- ORDERS OF WAITER HEADER -----------------
 S WAITER=$G(%ARG("WAITER")) Q:'WAITER
 ;
 W "<div align=""center"" onMouseDown=""parent.CloseMenu()"" >",!
  D STRWORD1; -- header & buttons
  I '$$PAYOPT D STRWORD2; --- statistika
  ;;D STRWORD3 ;--- <th>
 W "</div>",!
 Q
 ;
 ;
SHOWORD(HZ) ;
 N VIEW S VIEW=0
 I $$PAYOPT S VIEW=1 
 Q " "_$$^W4TOUCH_"=""ShowOrd('"_HZ_"','"_VIEW_"')"""
 ;
 ;
CRVRM(DT) ;
 N CUR,CURW,I
 S CUR=$$TOT("CUR")
 S CURW=$$TOT("CURW")
 ;
 K SORDERS,SOPORD
 F I="TSHL","SHUL","SHULA","MZM","ITRA","SOAD","TIP","DMSH" N @("S"_I)
 ;
 N N S N="" F  S N=$O(@$$^W4GL("P1H")@(DT,N)) Q:N=""  D MVDT(DT,N)
 ;
 I $$Z24^W4PRM,$G(P1DZ),DT=P1DZ D
 .K @$$^W4MAIN("VRMNP")
 .N DTL S DTL=$O(@$$^W4GL("P1H")@(DT),-1)
 .I DTL D
 ..N N S N="" F  S N=$O(@$$^W4GL("P1H")@(DTL,N)) Q:N=""  D
 ...I $G(^(N))'[",Z" D ^W4MVDTL(P1DZ,DTL,N)
 ;
 K @$$^W4MAIN("VRM")
 N N S N="" F  S N=$O(@$$^W4GL("P1H")@(DT,N)) Q:N=""  D
 .S P1HHZ=$G(^(N))
 .
 .I $$PAYOPT,$$^W4HZMH(N) Q 
 .
 .I '$$Z24^W4PRM,$$SIGNZ^W4SUM(DT,N),DT=$$^W4DZ D  Q
 ..K @$$^W4MAIN("VRM")
 ..K SORDERS,SOPORD
 ..N I F I="TSHL","SHUL","SHULA","MZM","ITRA","SOAD","TIP","DMSH","OPSOAD" K @("S"_I)
 .
 .I $$Z24^W4PRM,P1HHZ[",Z" Q
 .
 .;;I $$PAYOPT=2,P1HHZ[",Y",DT=$$^W4DZ Q
 .I P1HHZ[",Y",DT=$$^W4DZ Q
 .
 .S NMB=$$NMB^W4HZMST(N)
 .S SUGT=$$SUGT(N)
 .S WAITER=$S('$$^W4MSL(NMB):$$MKBL^W4HZMST(N),'$$PSL^W4HZMST(N):9999,1:$$PSL^W4HZMST(N))
 .;
 .Q:'WAITER
 .
 .S SORDERS=$G(SORDERS)+1
 .S @$$^W4MAIN("VRM")@("SORDERS")=$G(@$$^W4MAIN("VRM")@("SORDERS"))+1
 .S SORDERS(WAITER)=$G(SORDERS(WAITER))+1
 .I $$HZM^W4MSD(N) S SORDERS(WAITER,"SOAD")=$G(SORDERS(WAITER,"SOAD"))+$$SOAD^W4HZMST(N)
 .I $$ITRA^W4HZMST(N),'$$^W4CLOSE(N) D
 ..S SOPORD=$G(SOPORD)+1
 ..S @$$^W4MAIN("VRM")@("SOPORD")=$G(@$$^W4MAIN("VRM")@("SOPORD"))+1
 ..S SOPORD(WAITER)=$G(SOPORD(WAITER))+1
 ..I $$HZM^W4MSD(N) S SOPORD(WAITER,"SOAD")=$G(SOPORD(WAITER,"SOAD"))+$$SOAD^W4HZMST(N)
 .
 .;--------------- RAMA MELZARIM - HAZMANOT -----------------
 .S @$$^W4MAIN("VRM")@(WAITER,N)=NMB
 .N I F I="TSHL","SHUL","SHULA","MZM","ITRA","SOAD","TIP","DMSH" D
 ..D SUM(WAITER,N,I) ; ------> @I@(WAITER), "S"_RKV
 ..N RKV X "S RKV=$$"_I_"^W4HZMST(N)"
 ..S @$$^W4MAIN("VRM")@("S"_I)=$G(@$$^W4MAIN("VRM")@("S"_I))+RKV
 ..S @$$^W4MAIN("VRM")@(WAITER,N)=$G(@$$^W4MAIN("VRM")@(WAITER,N))_"\"_RKV
 .
 .S @$$^W4MAIN("VRM")@(WAITER,N)=$G(@$$^W4MAIN("VRM")@(WAITER,N))_"\"_$$SUGT(N)
 .S @$$^W4MAIN("VRM")@(WAITER,N)=$G(@$$^W4MAIN("VRM")@(WAITER,N))_"\"_$$AHTIP(N)
 ;
 ;--------------- RAMA MELZARIM ---------------
 S WAITER="" F  S WAITER=$O(STSHL(WAITER)) Q:WAITER=""  D
 .N I F I="SORDERS","SOPORD","STSHL","SSHUL","SSHULA","SMZM","STIP","SITRA","SSOAD","SDMSH" D
 ..I $$PAYOPT,'$G(SITRA) Q
 ..S @$$^W4MAIN("VRM")@(WAITER)=$G(@$$^W4MAIN("VRM")@(WAITER))_$G(@I@(WAITER))_"\"
 .
 .S @$$^W4MAIN("VRM")@(WAITER)=$G(@$$^W4MAIN("VRM")@(WAITER))_$G(SOPORD(WAITER,"SOAD"))
 ;
 I CUR D SETCUR(CUR)
 I CURW D SETCURW(CURW)
 Q
 ;
TOT(RKV) ;
 Q:$G(RKV) ""
 Q:$G(RKV)="" ""
 Q $G(@$$^W4MAIN("VRM")@(RKV))
 ;
FIXSTYLE(PRMWD,J) ;
 N WD S WD=$P(PRMWD,";",J)
 S WD=$$SPA^%L1FRM(WD)
 I $$^W4TABLET=1 S WD=WD*$S($G(%ARG("WAITER")):1.33,1:1.35)
 Q " style=""width:"_WD_"px"""
 ;
 ;
P10 ;
 ;NPP ;WAITERNUMBER;WAITERNAME;ALLORDERS;OPENORDERS;GUESTS;TOPAY;PAID;CREDIT;CASH;TIP;BALANCE;
 ; 40 ;    90    ;   300    ;  105 ;   105     ;   100  ; 105 ; 105; 105  ;105 ;105;  105  ;
 ; 30 ;    55    ;   190    ;  55  ;    55     ;    60  ;  55 ;  55;  55  ; 55 ; 55;   55  ;
P12 ;
 ;NPP;WAITERNAME;GUESTS;BALANCE;PAID;
 ; 50 ;   470   ;  120 ;  150  ; 145 ;
 ; 35 ;   280   ;  90  ;  80   ;  80 ;
P20 ;
 ;NPP;ORDER;TABLENUMBER;GUESTS;TOPAY;PAID;CREDIT;KINDOFPAYMENT;BALANCE;PAY;
 ; 40 ; 145 ;    155    ;  70 ; 165 ; 165;  165 ;     165     ;  165  ;165;
 ; 30 ; 95  ;    95     ;  50 ;  95 ;  95;  95  ;     95      ;  95   ; 95;
P21 ;
 ;NPP;ORDER;TABLENUMBER;GUESTS;TOPAY;PAID;CREDIT;KINDOFPAYMENT;BALANCE;AHTIP;PAY;
 ; 40 ; 145 ;    155    ;  70 ; 165 ; 165;  165 ;     165     ;  165  ; 165 ;165;
 ; 30 ; 95  ;    95     ;  50 ;  95 ;  95;  95  ;     95      ;  95   ;  95 ; 95;
P22 ;
 ;NPP;ORDER;TABLENUMBER;GUESTS;TOPAY;PAID;CREDIT;KINDOFPAYMENT;BALANCE;AHTIP;PAY;
 ; 40 ; 145 ;    155    ;  70 ; 165 ; 165;  165 ;     165     ;  165  ; 165 ;165;
 ; 30 ;  95 ;     95    ;  50 ;  95 ;  95;   95 ;      95     ;   95  ;  95 ; 95;
 Q  ;
 ;
RESTDLV ;
 I $$GET^%W1PRM("DLVCSR0")?1N D
 .D PUT^%W1PRM("DLVCSR",$$GET^%W1PRM("DLVCSR0"))
 .D KILL^%W1PRM("DLVCSR0")
 Q
 ;
NAME(WAITER) ;
  I WAITER=-1 Q $$^%W1DICT("CUSTOMERSTAKEAWAY")
  I WAITER=9999 Q $$^%W1DICT("INWAITING")
  I $L(WAITER)<5 Q $G(@$$^W4GL("P1SL")@(WAITER))
  Q $$^W4NAME(WAITER)
  ;
MVDT(DT,N) ;
 N DTH S DTH=$$^%L1DC($$TRH^W4HZMST(N),3)
 I $$^W4SHAAZ,$$SHAA^W4HZMST(N)<$$SHAAZ^W4PRM S DTH=DTH-1
 Q:DTH'>DT
 ;
 I $$MSL^W4MSL(N),DTH>$$^W4DZ,'$$^W4CLOSE(N),$$ITRA^W4HZMST(N)>.4!($$ITRA^W4HZMST(N)<-.4) D
 .D PUT^W4HZMST(N,"DATK",$ZD(DTH,"DD.MM.YY"))
 .D ^W4MVP1H(DT,DTH,N)
 Q
 ;
 ;
DLV(STAM) ;
 Q $$GETP^%W1PRM("CLSDLV")
 ;
DT(HZM) ; 
 Q $$DT^W4PAYFN(HZM)
 ;
CLOSECASH(STAM) ;
 N (JB,%ARG,%REM)
 S DZ=$$^W4DZ
 S N="" F  S N=$O(@$$^W4REF@(DZ,N)) Q:N=""  D
 .I $$^W4CLOSE(N) Q
 .I $$^W4HZMH(N) Q
 .N DT S DT=$$^%L1DC($$TRH^W4HZMST(N),3)
 .N SHAA S SHAA=$$SHAA^W4HZMST(N)
 .I DT>(DZ+1) Q
 .I DT=(DZ+1),SHAA>$$SHAAZ^W4PRM Q
 .I $$DEL^W4DEL(N) Q
 .S CODTS=$$CODTS^W4HZMST(N) Q:CODTS>1
 .D SGMZAUTO^W4TSAUTO(N)
 Q 1
 ;
 ; 
XYZ ;
 N TOP S TOP=720
 W "<div id=""XYZ"" align=""center"" style=""position:absolute;top:"_$$^W4KF(TOP)_";left:10%;width:80%"">",!
  W "<table align=""center"" width=""80%"" dir="""_$$^%W1DIR_""" cellpadding=""6px"" border=""0"">",!
   W "<tr>",!
    W "<td align=""center"">",!
     W "<input type=""button"" class=""btn"" style=""width:120px"" value="""_$$^%W1DICT("REPORTX")_""" "_$$^W4TOUCH_"=""ReportX()"" >"
    W "</td>",!
    I '$G(@$$^W4PRM@("NODOCHY")) D
    .W "<td align=""center"">",!
    . W "<input type=""button"" class=""btn"" style=""width:120px"" value="""_$$^%W1DICT("REPORTY")_""" "_$$^W4TOUCH_"=""ReportY()"" >"
    .W "</td>",!
    D
    .I $$SF^W4PRM,$H'>$$^W4DZ D  Q 
    ..W "<td align=""center"" >",!
    .. W "<input type=""button"" class=""btn"" value="""_$$^%W1DICT("WORKERSCLOSING")_""" "_$$^W4TOUCH_"=""SgOvd()"" >"
    ..W "</td>",!
    .
    .W "<td align=""center"" >",!
    . W "<input type=""button"" class=""btn"" style=""width:120px"" value="""_$$^%W1DICT("REPORTZ")_""" "_$$^W4TOUCH_"=""ReportZ()"" >"
    .W "</td>",!
   W "</tr>",!
  W "</table>",!
 W "</div>",!
 Q
 ;
STRHD1 ;
 W "<table style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_";text-align:center;width:"_(98+$$1024^W4WDSCR)_"%"" dir="""_$$^%W1DIR_""" >"
  W "<tr>"
    W "<td>&nbsp;</td>"
    W "<td style=""font-size:"_$$^W3FSZ(20)_";color:"_$$BGCOLOR^W4CSS_""">"
    ;
    I '$$PAYOPT D
    . W $$^%W1DICT("DAYCLOSING",$ZD(P1DZ,"DD.MM.YY"))
    I $$PAYOPT D
    . W $$^%W1DICT("CLOSINGORDERS")
    W "</td>"
    ;
    I '$$PAYOPT D
    .W "<td>&nbsp;</td>"
    .W "<td><input type=""button"" class=""btn"" style=""width:100%;color:red"" value="""_$$^%W1DICT("EXIT")_""" "_$$^W4TOUCH_"=""Back()""></td>"
    ;
    I $$PAYOPT W "<td>&nbsp</td>"
     ;
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
STRHD2 ;
 W "<table dir="""_$$^%W1DIR_""" width=""97%"" style=""font-size:"_$$^W3FSZ(12)_""" >",!
  W "<tr>",!
   W "<td>"_$$^%W1DICT("TOPAY")_"&nbsp;&nbsp;"_$$RKV1($$TOT("STSHL"),2)_"</td>"
   W "<td>"_$$^%W1DICT("PAID")_"&nbsp;&nbsp;"_$$RKV1($$TOT("SSHUL"),2)_"</td>"
   W "<td>"_$$^%W1DICT("CREDIT")_"&nbsp;&nbsp;"_$$RKV1($$TOT("SSHULA"),2)_"</td>"
   I '$$SUPER^W3PRM,'$$NOTIPALL^W4PRM W "<td>"_$$^%W1DICT("TIPS")_"&nbsp;&nbsp;"_$$RKV1($$TOT("STIP"),2)_"</td>"
   W "<td>"_$$^%W1DICT("BALANCE")_"&nbsp;&nbsp;"_$$RKV1($$TOT("SITRA"),2)_"</td>"
   W "<td>"_$$^%W1DICT("ALLORDERS")_"&nbsp;&nbsp;"_$$RKV1($$TOT("SORDERS"))_"</td>"
   W "<td>"_$$^%W1DICT("OPENORDERS")_"&nbsp;&nbsp;<span style=""color:red"">"_$$RKV1($$TOT("SOPORD"))_"</span></td>"
   W "<td>"_$$^%W1DICT("SOADIM")_"&nbsp;&nbsp;"_$$RKV1($$TOT("OPSOAD"))_"</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
STRWORD1 ;
 W "<table style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_";text-align:center;width:98%"" dir="""_$$^%W1DIR_""" >"
  W "<tr>"
    W "<td width=""20%""><input type=""button"" class=""btn"" style=""width:100%"" value="""_$$^%W1DICT($S($G(%ARG("OPEN")):"SHOWALLORDERS",1:"SHOWOPENORDERSONLY"))_""" "_$$^W4TOUCH_"=""ShowPage('"_'$G(%ARG("OPEN"))_"')""></td>"
    W "<td style=""font-size:"_$$^W3FSZ(20)_";color:"_$$BGCOLOR^W4CSS_";width:50%"">"
     W $$H2U^%L1FRM($$NAME(WAITER))
     I '$$PAYOPT W " : "_$$^%W1DICT("DAYCLOSING",$ZD(P1DZ,"DD.MM.YY"))
    W "</td>"
    W "<td><input type=""button"" class=""btn"" style=""width:100%;color:brown"" value="""_$$^%W1DICT("MISC")_""" "_$$^W4TOUCH_"=""Misc()"" ></td>"
    W "<td><input type=""button"" class=""btn"" style=""width:100%;color:red"" value="""_$$^%W1DICT("EXIT")_""" "_$$^W4TOUCH_"=""BackW()""></td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
STRWORD2 ;
 W "<table dir="""_$$^%W1DIR_""" width=""100%"" >",!
  W "<tr>",!
   W "<td>"_$$^%W1DICT("ALLORDERS")_"&nbsp;&nbsp;"_$$RKV2(1)_"</td>"
   W "<td>"_$$^%W1DICT("OPENORDERS")_"&nbsp;&nbsp;<span style=""color:red"">"_$$RKV2(2)_"</span></td>"
   W "<td>"_$$^%W1DICT("TOPAY")_"&nbsp;&nbsp;"_$$RKV2(3,2)_"</td>"
   W "<td>"_$$^%W1DICT("PAID")_"&nbsp;&nbsp;"_$$RKV2(4,2)_"</td>"
   W "<td>"_$$^%W1DICT("CREDIT")_"&nbsp;&nbsp;"_$$RKV2(5,2)_"</td>"
   W "<td>"_$$^%W1DICT("TIPS")_"&nbsp;&nbsp;"_$$RKV2(7,2)_"</td>"
   W "<td>"_$$^%W1DICT("BALANCE")_"&nbsp;&nbsp;"_$$RKV2(8,2)_"</td>"
   W "<td>"_$$^%W1DICT("SOADIM")_"&nbsp;&nbsp;"_$$RKV2(9)_"</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
STRWORD3 ; --- TH OF ORDERS
 N J S J=0
 N N S N="" F  S N=$O(@$$^W4MAIN("VRM")@(WAITER,N)) Q:N=""  D
 .N A S A=$G(^(N))
 .S CLOSE=$$^W4CLOSE(N)
 .I $$TSHL^W4HZMST(N)<.5,$$TSHL^W4HZMST(N)>-.5,'$$SHUL^W4HZMST(N),'$$SHULA^W4HZMST(N) S CLOSE=-1
 .I '$$AMOR^W4PRM,CLOSE'=0,$G(%ARG("OPEN")) Q
 .I $$AMOR^W4PRM,CLOSE'=0,CLOSE'=-1,$G(%ARG("OPEN")) Q
 .S J=J+1
 N WDTB S WDTB="96%" I J>6 S WDTB="98%" ; 93
 N LFTB S LFTB=27
 I $$1024^W4WDSCR S LFTB=20
 ;
 D PRMHW2
 F J=1:1:$L(PRMHD,";")-1 D
 .W "<th "_$$FIXSTYLE(PRMWD,J)_">"_$$^%W1DICT($P(PRMHD,";",J))_"</th>"
 ;;W "</tr>",!
 ;;W "</table></div>",!
 Q
 ;
 ;
PAYOPT(STAM) 
 N PAYOPT S PAYOPT=$G(%ARG("PAYOPT")) 
 I PAYOPT&($G(@$$^W4PRM@("PAYOPT"))=2) S PAYOPT=2
 Q PAYOPT
 ;
INIT ; 
 D TMPS^W4MENU K @TMPS
 S @TMPS@(1,"RSIZE")=7
 D INITUR^W4MENU(1)
 D KILL^%W1PRM("REPORT"),KILL^W4TMPANS("")
 I $G(%ARG("OPEN"))="",$$NEWPAYOPT S %ARG("OPEN")=1 
 Q 
 ;
NEWPAYOPT() ; 
 I $G(%ARG("PAYOPT"))=2 Q 1
 I $G(@$$^W4PRM@("PAYOPT"))=2 Q 1
 Q 0 
 ;
PRMHW ; 
 S PRMHD=$P($T(P10+1),";",2,50)
 S PRMWD=$P($T(P10+2+$$1024^W4WDSCR),";",2,50)
 ;
 I $$PAYOPT=2 D
 .S PRMHD=$P($T(P12+1),";",2,50)
 .S PRMWD=$P($T(P12+2+$$1024^W4WDSCR),";",2,50)
 Q
 ;
 ;
PRMHW2 ; 
 S PRMHD=$P($T(P20+1),";",2,50)
 S PRMWD=$P($T(P20+2+$$1024^W4WDSCR),";",2,50)
 ;
 I $$PAYOPT=1 D
 .S PRMHD=$P($T(P21+1),";",2,50)
 .S PRMWD=$P($T(P21+2+$$1024^W4WDSCR),";",2,50)
 ;
 I $$PAYOPT=2 D
 .S PRMHD=$P($T(P22+1),";",2,50)
 .S PRMWD=$P($T(P22+2+$$1024^W4WDSCR),";",2,50)
 Q
 ;
AHTIP(HZ) ;
 N TIP,AHTIP S TIP=$$TIP^W4HZMST(HZ)
 N TSHL S TSHL=$$TSHL^W4HZMST(HZ)
 I 'TSHL Q ""
 S AHTIP=$J(TIP/TSHL*100,2,2)
 I AHTIP Q AHTIP_"%"
 Q ""
 ;
INDORD() Q 1 
INDOPORD() Q 2  
INDTSHL() Q 3 
INDSHUL() Q 4 
INDSHULA() Q 5  
INDMZM() Q 6 
INDTIP() Q 7  
INDITRA() Q 8
INDSOAD() Q 9
INDDMSH() Q 10 
INDOPSOAD() Q 11
 ; 
SORD(A) Q $P(A,"\",$$INDORD) 
OPORD(A) Q $P(A,"\",$$INDOPORD)  
TSHL(A) Q $P(A,"\",$$INDTSHL)  
SHUL(A) Q $P(A,"\",$$INDSHUL)  
SHULA(A) Q $P(A,"\",$$INDSHULA)  
MZM(A) Q $P(A,"\",$$INDMZM)  
TIP(A) Q $P(A,"\",$$INDTIP)  
ITRA(A) Q $P(A,"\",$$INDITRA)  
SOAD(A) Q $P(A,"\",$$INDSOAD)  
DMSH(A) Q $P(A,"\",$$INDDMSH)  
OPSOAD(A) Q $P(A,"\",$$INDOPSOAD)  
 ; 
INDOLKTB() Q 1 
INDOTSHL() Q 2 
INDOSHUL() Q 3 
INDOSHULA() Q 4 
INDOMZM() Q 5 
INDOITRA() Q 6 
INDOSOAD() Q 7 
INDOTIP() Q 8
INDODMSH() Q 9 
 ; 
ORDLKTB(A) Q $P(A,"\",$$INDOLKTB) 
ORDTSHL(A) Q P(A,"\",$$INDOTSHL)
ORDSHUL(A) Q $P(A,"\",$$INDOSHUL)
ORDSHULA(A) Q $P(A,"\",$$INDOSHULA)
ORDMZM(A) Q $P(A,"\",$$INDOMZM)
ORDITRA(A) Q $P(A,"\",$$INDOITRA)
ORDSOAD(A) Q $P(A,"\",$$INDOSOAD)
ORDTIP(A) Q $P(A,"\",$$INDOTIP)
ORDDMSH(A) Q $P(A,"\",$$INDODMSH)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
