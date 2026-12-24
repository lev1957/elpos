W4DHNH(DOCH) ; DOCH BITULIM & HANAHOT   [ 28.06.26 14:10 ] [ 27.06.26 05:45 ] [ 05.05.25 19:32 ] 
 ;        METRH,ADTRH
 ;        MLZRP
 ;        MIUN
 ;        CODP
 ;        VHNHP  0 - KULAM, 1 - LELO HNH KV, 2 - RAK KV , 3 - 100%
 ;---------------------------------------------------------------------------
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S %CLI=$C(27,91,55,109)
 S %LIGHT1=$C(27)_"[1m"
 S CLS=$C(27,91,48,109)
 ;
 S DOCH=$G(DOCH)
 S SIK=$G(%ARG("SIK"))
 I SIK="" S SIK=1
 S AFTP=$G(%ARG("AFTP"))
 I AFTP="",$$PAPJ^W4PRM S AFTP=1
 ;
 ;;ZWR %ARG
 S MESHAA=$G(%ARG("MESHAA"))
 S ADSHAA=$G(%ARG("ADSHAA"))
 S MESEC=MESHAA*3600+($P(MESHAA,":",2)*60)
 S ADSEC=ADSHAA*3600+($P(ADSHAA,":",2)*60)
 I MESEC!(ADSEC<(3600*$$SHAAZ^W4PRM)&ADSEC),MESEC<(3600*$$SHAAZ^W4PRM) S MESEC=MESEC+(24*3600)
 I ADSEC<MESEC S ADSEC=ADSEC+(24*3600)
 ;;W "MESEC0="_MESEC_"  ADSEC0="_ADSEC,!
 ;
 S SORT=+$G(%ARG("SORT"))&(DOCH="H")
 ;
 W "<div id=""divbut"">",!
 W "  <table dir="""_$$^%W1DIR_""" >",!
 W "   <tr>",!
 ;
 D
 .W "     <td>"
 .         W $$^%W1DICT("ALLBITS")
 .         W "<input type=""radio"" name=""aftp"" "
 .  I 'AFTP W "        checked=""checked"" "
 .  I AFTP W "onClick='ShowBits(0)'"
 .W "         >"
 .W "     </td>"
 .W "      <td>"_$$^%W1DICT("AFTPBITS")
 .W "      <input type=""radio"" name=""aftp"" "
 .I AFTP W "        checked=""checked"" "
 .I 'AFTP W " onClick='ShowBits(1)' "
 .W "      >"
 .W "     </td>"
 .
 .W "     <td width=""10%"">&nbsp;</td>" 
 .
 .W "     <td>"
 .         W $$^%W1DICT("DETAILED")
 .         W "<input type=""radio"" name=""sik"" "
 .  I 'SIK W "        checked=""checked"" "
 .  I SIK W "onClick='ShowDet()'"
 .W "         >"
 .W "     </td>"
 .W "      <td>"_$$^%W1DICT("CONCENTRATED")
 .W "      <input type=""radio"" name=""sik"" "
 .I SIK W "        checked=""checked"" "
 .I 'SIK W " onClick='ShowConc()' "
 .W "      >"
 .W "     </td>"
 ;
 W "     <td>&nbsp;</td> "
 W "     <td>"
   D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"Print()","color:green","wh,22")
 W "     </td>"
 W "     <td width=""3%"" >&nbsp;</td>"
 ;
 D  ;I 'SIK D
 .W "     <td>"
 .  D ROUNDBUT^%W1JS("printCSR",$$^%W1DICT("PRINTCSR"),"PrintCSR()","color:green","wh,22")
 .W "     </td>"
 ;
 W "     <td width=""3%"" >&nbsp;</td>"
 ;
 W "     <td>"
   D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
 W "      </td>",!
 W "   </tr>",!
 W "  </table>",!
 W "</div>",!
 W "<br>"
 ;
 S METRH=$G(%ARG("MEDAT"))
 S ADTRH=$G(%ARG("ADDAT"))
 S MLZRP=$$DOP^W4NAME($G(%ARG("MLZR")))
 S MIUN=$G(%ARG("MIUN"))
 S CODP=$G(%ARG("CODP"))
 ;
 S VHNHP=$G(%ARG("VHNHP"))
 ;
 S D1=$$^%L1DC(METRH,3)
 S D2=$$^%L1DC(ADTRH,3)
 ;
 S MLZRP=$G(MLZRP)
 I $G(CODP)="" S CODP=0
 ;
ZD ;
 ;
ZM ;
 K @$$^W4MAIN("TMPS111")
 S SH=0,MNLP="",MNL0="",HZM=""
 S (SSUMBIT,SSUMBITDM,SKAMBIT,SSUMHNH,SSUMHNHP,SKAMHNH,SKAMHNHP,SKAM0,SSUM0,SKAMRND,SHNHRND)=0
 S (SUMBIT,SUMBITDM,KAMBIT,SUMHNH,SUMHNHP,KAMHNH,KAMHNHP,KAM0,SUM0)=0
 ;
 W "<div align=""center"">",!
 W "<br>",!
 W " <table width=""80%"" dir="""_$$^%W1DIR_""" >",!
 ;
 I '$$NOCSR S ST="" D S1
 I '$$NOCSR S ST=ADTRH_" jix`z cr  "_METRH_" jix`zn " D S1
 S STW=$$H2U(" jix`zn ")_$$BOLD_METRH_$$EBOLD_$$H2U(" jix`z cr  ")_$$BOLD_ADTRH_$$EBOLD D S1W
 ;
 S NMIUN=$S(MIUN=1:"zepnfd",MIUN=2:"micaer",1:"")
 I '$$NOCSR S ST=NMIUN_" itl oein" D S1
 S STW=$$BOLD_$$H2U^%L1FRM(ST)_$$EBOLD D S1W
 ;
 I DOCH="H" D
 .I '$$NOCSR S ST=$$VHNHPNM(VHNHP) D S1
 .S STW=$$BOLD_$$H2U^%L1FRM($$VHNHPNM(VHNHP))_$$EBOLD D S1W
 ;
 I '$$NOCSR S ST="" D S1
 S STW="" D S1W
 ;
 K @$$^W4MAIN("VRM") N HZM1 S HZM1=""
 ;--------------------- VIBORKA --------------------------------
 N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
 S D=D1-1 F  S D=$O(@$$^W4REF@(D)) Q:D=""  Q:D>D2  D
 .I REPDAYS,'$E(REPDAYS,$$^%L1DC(D,8)) Q
 .S HZM="" F  S HZM1=HZM,HZM=$O(@$$^W4REF@(D,HZM)) Q:HZM=""  D
 ..Q:$$^W4HZMH(HZM)
 ..Q:$$I^W4PIZUL(HZM)
 ..N NMB S NMB=$$NMB^W4HZMST(HZM) 
 ..I $$PAPJ^W4PRM,NMB=$$MPLK^W4MPCHZ!(NMB=$$COUPLK^W4MPCHZ) Q
 ..I DOCH="H",$D(@$$^W4ORD@(HZM,"HNHP"))<10 D
 ...D ^W4HZHNHP(HZM)
 ..I DOCH="H" D
 ...N HNH2 S HNH2=$$HNH2^W4HZMST(HZM) Q:'HNH2
 ...S SHNHRND=SHNHRND+HNH2
 ...S SKAMRND=SKAMRND+1
 ...D SUMHN(HNH2)
 ..;
 ..N HNH,HNHP,BIT,PRHNH
 ..D GETBITHN(HZM)
 ..I DOCH="B",'BIT Q
 ..I DOCH="B",$G(%ARG("ADSUM"))?."-"1N.E,$$TSHL^W4HZMST(HZM)>%ARG("ADSUM") Q
 ..I DOCH="B",$G(%ARG("MESUM"))?."-"1N.E,$$TSHL^W4HZMST(HZM)<%ARG("MESUM") Q
 ..I DOCH="H",'PRHNH,'HNHP Q
 ..
 ..I MIUN=1 D  ; -- HAZMANOT
 ...I '$G(SORT) D
 ....S @$$^W4MAIN("VRM")@(HZM)=""
 ...I $G(SORT) D
 ....S HR=$$HRHN(HZM) S:HR="" HR=" "
 ....S @$$^W4MAIN("VRM")@(HR,HZM)=""
 ..
 ..
 ..I MIUN=2 D  ; -- MELZARIM
 ...S MZ=$$^W4MLZR(HZM)
 ...S MKBL=MZ
 ...
 ...I BIT&(DOCH="B") D
 ....N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"BIT",N)) Q:N=""  D
 .....I $G(@$$^W4ORD@(HZM,"MVTO",N)) Q
 .....S @$$^W4MAIN("VRM")@(MZ,HZM)=""
 ...
 ...I DOCH="H" D
 ....I MZ,MLZRP=""!(MLZRP=MZ) D
 .....I 'SORT S @$$^W4MAIN("VRM")@(MZ,HZM)=""
 .....I SORT D
 ......S HR=$$HRHN(HZM) S:HR="" HR=" "
 ......S @$$^W4MAIN("VRM")@(MZ,HR,HZM)=""
 ...
 ...I DOCH="0",MZ,MLZRP=""!(MLZRP=MZ) S @$$^W4MAIN("VRM")@(MZ,HZM)=""
 ;
 ;----------------------- HAZAGA ------------------------------
 ;
 I MIUN=1 D  ;----------- HAZMANOT ----------------
 .S (SUMBIT,SUMBITDM,KAMBIT,SUMHNH,SUMHNHP,KAMHNH,KAMHNHP,KAM0,SUM0,QNHN,SUMHN,QNHNP,SUMHNP)=0 K NOPC S:SIK NOPC=1
 .;
 .I SIK W "<tr><td><table>",!
 .
 .I '$G(SORT) D
 ..N HZM S HZM="" F  S HZM=$O(@$$^W4MAIN("VRM")@(HZM)) Q:HZM=""  D PCBHZ(HZM)
 .
 .I $G(SORT) D
 ..N HR,HZ
 ..S HR="" F  S HR=$O(@$$^W4MAIN("VRM")@(HR)) Q:HR=""  D  D SUM
 ...S QNHN=0,SUMHN=0
 ...S QNHNP=0,SUMHNP=0
 ...S HZ="" F  S HZ=$O(@$$^W4MAIN("VRM")@(HR,HZ)) Q:HZ=""  D PCBHZ(HZ)
 .
 .I SIK W "</table></td></tr>",!
 .;
 .I '$$NOCSR S ST=" "_$TR($J("",37)," ","-") D S1
 .S STW="<hr>" D S1W
 .
 .K NOPC D PCSUM
 ;
 ;
 I MIUN=2 S MLZ="" D  ;-------------- MELZARIM
 .F  S MLZ=$O(@$$^W4MAIN("VRM")@(MLZ)) Q:MLZ=""  D
 ..K NOPC
 ..I '$$NOCSR S ST="" D S1 S ST=%CLI_$$NAME(MLZ)_CLS_" : caer" D S1
 ..S STW="" D S1W
 ..S STW=$$H2U(" : caer")_" <span style=""font-size:18pt;font-weight:bold"">"_$$H2U($$NAME(MLZ))_$$EBOLD D S1W S STW="&nbsp;" D S1W
 ..I SIK S NOPC=1 W "<tr><td><table>",!
 ..S (SUMBIT,SUMBITDM,KAMBIT,SUMHNH,SUMHNHP,KAMHNH,KAMHNHP,KAM0,SUM0,QNHN,SUMHN,QNHNP,SUMHNP)=0
 ..I '$G(SORT) S HZM="" F  S HZM=$O(@$$^W4MAIN("VRM")@(MLZ,HZM)) Q:HZM=""  D PCBHZ(HZM)
 ..I $G(SORT) D
 ...N HR S HR="" F  S HR=$O(@$$^W4MAIN("VRM")@(MLZ,HR)) Q:HR=""  D  D SUM
 ....S QNHN=0,SUMHN=0
 ....S QNHNP=0,SUMHNP=0
 ....S HZM="" F  S HZM=$O(@$$^W4MAIN("VRM")@(MLZ,HR,HZM)) Q:HZM=""  D PCBHZ(HZM)
 ..I SIK W "</table></td></tr>",!
 ..I '$$NOCSR S ST=" "_$TR($J("",37)," ","=") D S1
 ..S STW="<hr>" D S1W
 ..K NOPC I SIK S STW="" D S1W
 ..I '$$NOCSR S ST=$J("",14)_%CLI_$J($$NAME(MLZ),12)_CLS_" caerl k""dq" D S1
 ..S STW=$$H2U(" caerl k""dq")_" "_$$BOLD_$$H2U($$NAME(MLZ))_$$EBOLD D S1W
 ..D PCSUM
 ..I '$$NOCSR S ST="" D S1
 ..S STW="&nbsp;" D S1W S STW="<hr>" D S1W
 ;
 D SHOW
 ;
 W "</table>",!
 W "</div>",!
 ;
 K @$$^W4MAIN("VRM")
 Q
 ;
 ;
HDORD ;
 S HDORD=$$H2U(" : dpnfd")_" "_$$BOLD("green")_HZM_$$EBOLD
 Q
 ;
USL(HZM,MLZRP,N)
 N MZ
 S MZ=$$WHODEL^W4HZMST(HZM,N)
 I MZ,MLZRP=""!(MLZRP=MZ) Q 1
 Q 0
 ;
 ;
SUMST(ST) ;
 Q $P(ST,"\",7)
 ;
HR(ST) ;
 Q $P(ST,"\",8)
 ;
 ;
PCBHZ(HZM) ;
 N $ZT S $ZT="ZG "_$ZL_":SVER^%L1X"
 N (JB,%ARG,%REM,DOCH,HZM,SH,CLS,MIUN,SIK,MLZ,SUMHNH,SUMHNHP,SSUMHNHP,SKAMHNHP,KAMHNH,KAMHNHP,SKAM0,SSUM0,SUMBIT,SUMBITDM,KAMBIT,KAM0,SUM0,NOPC,MNLP,MLZRP,OK,PRNT,%MDP,PRINT,P1B,CODP,VHNHP,QNHN,SUMHN,QNHNP,SUMHNP,MESEC,ADSEC,SHNHRND,SKAMRND,MAIL,AFTP)
 S OK=0,FIRSTLINE=1
 S %CLI=$C(27,91,55,109)
 S %LIGHT1=$C(27)_"[1m"
 ;
 N HZMDEL S HZMDEL=$$^W4DEL(HZM)
 I DOCH="B",$$SHIHZUR(HZM)!(HZMDEL'=HZM&HZMDEL) Q
 I DOCH="B",$$^W4HZMH(HZM) Q
 I DOCH="B",$$I^W4PIZUL(HZM) Q
 ;
 D GETBITHN(HZM)
 ;
 ; ---- VYBORKA ( VHNHP=1 - LELO HNH KV, 2 - RAK KV , 3 - 100% )
 S OK=0 I DOCH="H",VHNHP D  Q:'OK
 .S HNHP1=0,HNHP2=0,HNH=$$HNH^W4HZMST(HZM)
 .
 .N I F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 ..S ST=$G(^(I)) Q:ST=""
 ..S HR=$$HR(ST)
 ..Q:$P(ST,"\")'["%"  Q:$E(ST)'="-"
 ..I VHNHP=3,$P(ST,"\")'="-100%" Q
 ..I $$HNHSHAA(ST) S HNHP2=HNHP2+$$SUMST(ST)
 ..S HNHP1=HNHP1+$$SUMST(ST) ; -- LO KAVUA
 .
 .I VHNHP=1!(VHNHP=3),HNHP1!(HNH'<1) S OK=1 Q
 .I VHNHP=2,HNHP2 S OK=1 Q
 ;
 I DOCH="0" D  Q:'OK
 .S OK=0 F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  I $P($G(^(I)),"\")=CODP S OK=1 Q
 ;
 ; ---------------------- KOTERET ----------------------------
 ;;D KOTHZ(HZM)
 ;
 ;----------- HAZAGAT BITULIM --------------
 ;
 S BITHZ=0
 I DOCH="B",$D(@$$^W4ORD@(HZM,"BIT")) D PCBIT(HZM)
 ;
 ;----------- HAZAGAT HANAHOT -------------------
 ;
 I DOCH="H" D PCHNH(HZM)
 ;
 I DOCH="0"  D
 .N J S J=0,KAMHZ0=0,SUMHZ0=0
 .F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  I $P($G(^(I)),"\")=CODP D
 ..S J=J+1 D PCBHZ1(HZM,J=1,I,"")
 .S STW=STW_$$EMPTYTBLINE
 .S STW=STW_"<tr>"_$$TDLINE_$$H2U(" : dpnfda ""0"" hixt zexikn")_" "_$$BOLDRED_$J(SUMHZ0,7,2)_$$EBOLD_"</td></tr>"
 .S STW=STW_"</table>" D S1W
 ;
 ;
 I SIK D  ; --------------------------- DOH MERUKAZ
 .N NOPC
 .N SUMHZ S SUMHZ=""
 .
 .D HDORD
 .
 .I DOCH="H" D  Q
 ..I '$$NOCSR S ST=$J(HNH,6,2)_":zeillk zegpd "_$J(HNHP,6,2)_":hixtl zegpd" D S1
 ..S STW="<tr onClick=""ShowOrd('"_HZM_"')"" style=""cursor:pointer"">"
 ..S STW=STW_"<td>"_HDORD_"</td>"
 ..S STW=STW_"<td>&nbsp;&nbsp;"_$$H2U(" : mihixtl zegpd")_"</td>"
 ..S STW=STW_"<td>&nbsp;"_$$BOLDRED_$J(HNHP,2,2)_$$EBOLD_"</td>"
 ..S STW=STW_"<td>&nbsp;&nbsp;"_$$H2U(" : zeillk zegpd")_"</td>"
 ..S STW=STW_"<td>&nbsp;"_$$BOLDRED_$J(HNH,2,2)_$$EBOLD_"</td>"
 ..S HRHN=$$HRHN(HZM)
 ..I HRHN="" S HRHN="&nbsp;"
 ..S STW=STW_"<td>&nbsp;&nbsp;"_$$H2U(" : zexrd")_"</td>"
 ..S STW=STW_"<td>&nbsp;"_$$BOLDRED_HRHN_$$EBOLD_"</td>"
 ..S STW=STW_"</tr>" W STW,!
 .
 .I DOCH="B" S SUMHZ=HDORD_$$SPACE_$$BOLDRED_$J(-BITHZ,2,2)_$$EBOLD D
 ..I '$$NOCSR S ST=%CLI_$J(-BITHZ,7,2)_CLS_" : "_HZM_" : dpnfd" D S1
 .
 .I DOCH="0" D
 ..N DOP S DOP=" dir=""LTR"" " I SUMHZ0<0 S DOP=DOP_"color=""red"" "
 ..S SUMHZ=HDORD_$$SPACE_$$BOLD_$J(SUMHZ0,2,2)_$$EBOLD
 ..I '$$NOCSR S ST=%CLI_$J(SUMHZ0,7,2)_CLS_" : "_HZM_" : dpnfd" D S1
 .
 .S STW="<tr onClick=""ShowOrd('"_HZM_"')"" style=""cursor:pointer"">"
 .S STW=STW_"<td>"_SUMHZ_"<td></tr>"
 .W STW,!
 Q
 ;
 ;
S1 Q:$D(NOPC)
 S SH=SH+1
 S @$$^W4MAIN("TMPS111")@(SH)=ST
 Q
 ;
S1W ;
 Q:$D(NOPC)
 W "<tr>"
  W "<td "
   I $G(COLSPAN) W " colspan="""_COLSPAN_""""
  W ">"
 W STW_"</td>"
 W "</tr>",!
 Q
 ;
SHIHZUR(HZM) ;
 N B S B=$P($G(@$$^W4ORD@(HZM,"HR2")),"\\",2)
 S B=$$U2H^%L1FRM(B)
 I $E(B,$L(B))=">" Q 1
 Q 0
 ;
 ;
PCSUM ;--- SAH HANAHOT BE AZMANA
 W "<br>",!
 I DOCH="B" D
 .I '$$NOCSR S ST=" "_%LIGHT1_$J(-SUMBIT,7,2)_" : mekq  "_$J(KAMBIT,3)_" : milehia zenk"_CLS D S1
 .S STW=$$H2U(" : milehia zenk")_" "_$$BOLDRED_KAMBIT_$$EBOLD_$$SPACE_$$H2U(" : mekq  ")_" "_$$BOLDRED_$J(-SUMBIT,7,2)_$$EBOLD
 .S STW=STW_$$NBSP^%L1FRM(5)_$$H2U("gelyn inc ilehia")_" "_$$BOLDRED_$J(-SUMBITDM,2,2)_$$EBOLD
 .S STW=STW_$$NBSP^%L1FRM(5)_$$H2U("llek milehia")_" "_$$BOLDRED_$J(-SUMBIT-SUMBITDM,2,2)_$$EBOLD
 .D S1W 
 ;
 I DOCH="H" D
 .I '$$NOCSR S ST=" "_%LIGHT1_$J(SUMHNHP,7,2)_" mekqa "_KAMHNHP_" : mihixtl zegpd "_CLS D S1
 .S STW=$$BOLD_"&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"_$$H2U(" : mihixtl zegpd")_$$EBOLD
 .S STW=STW_" "_$$BOLDRED_KAMHNHP_$$EBOLD_" "_$$SPACE_$$H2U(" : mekqa ")_" "_$$BOLDRED
 .S STW=STW_$J(SUMHNHP,7,2)_$$EBOLD D S1W
 .
 .I $G(VHNHP)'=3 D
 ..I '$$NOCSR S ST=" "_%LIGHT1_$J(SUMHNH,7,2)_" : mekqa  "_$J(KAMHNH,3)_" : zeillk zegpd zenk"_CLS D S1
 ..S STW=$$BOLD_$$H2U(" : zeillk zegpd zenk")_$$EBOLD_" "_$$BOLDRED_KAMHNH_$$EBOLD_$$SPACE_$$BOLD_$$H2U(" : mekqa ")_$$EBOLD_$$BOLDRED_$J(SUMHNH,7,2)_$$EBOLD D S1W
 ;
 I DOCH="0" D
 .I '$$NOCSR S ST=" "_%LIGHT1_$J(SUM0,7,2)_" : mekq  "_$J(KAM0,3)_" : zexikn zenk"_CLS D S1
 .S STW=$$H2U(" : zexikn zenk")_" "_$$BOLDRED_KAM0_$$EBOLD_$$SPACE_$$H2U(" : mekqa  ")_" "_$$BOLDRED_$J(SUM0,7,2)_$$EBOLD D S1W
 ;
 S SSUMBIT=SSUMBIT+SUMBIT,SKAMBIT=SKAMBIT+KAMBIT
 S SSUMBITDM=SSUMBITDM+SUMBITDM
 S SSUM0=SSUM0+SUM0,SKAM0=SKAM0+KAM0
 S SSUMHNH=SSUMHNH+SUMHNH,SKAMHNH=SKAMHNH+KAMHNH
 S SSUMHNHP=SSUMHNHP+SUMHNHP,SKAMHNHP=SKAMHNHP+KAMHNHP
 Q
 ;
 ;
KOTHZ(HZM) ;
 D ^W4HZGT(HZM)
 S MKBL=$$^W4MLZR(HZM)
 S MLZR1="" I MKBL S MLZR1=$$NAME(MKBL)
 ;
 I '$$NOCSR S ST=$TR($J("",37)," ","-") D S1
 S STW="<hr>" D S1W
 ;
 I '$$NOCSR S ST=$S('$G(@$$^W4PRM@("MLZ")):$$HBR^%L1FRM(MLZR1,10)_" :caer  ",1:$J("",20))_%CLI_$J(HZM,5)_CLS_" :dpnfd" D S1
 S STW=$$H2U("  : caer")_" "_$$BOLD_$$H2U(MLZR1)_$$EBOLD D S1W
 ;
 S STW="<tr onClick=""ShowOrd('"_HZM_"')"" style=""cursor:pointer"">"
 D HDORD
 ;
 I 'SIK D
 .S STW=STW_"<td>"_HDORD_"<td></tr>"
 .W STW,!
 ;
 I $$^W4MSD(NMB) D
 .I '$$NOCSR S ST=$J(NMB,3)_" : ogley" D S1
 .S STW=$$H2U(" : ogley")_" "_$$BOLD_$J(NMB,3)_$$EBOLD D S1W
 .I '$$NOCSR S ST=$J("",20)_$J(TSHL,7,2)_":oeayg k''dq" D S1
 .S STW=$$H2U(":oeayg k''dq")_" "_$$BOLD_$J(TSHL,7,2)_$$EBOLD D S1W
 ;
 I $$^W4MSL(NMB) D
 .I '$$NOCSR S ST=$J("",32)_"gelyn" D S1
 .S STW=$$BOLD_$$H2U("gelyn")_$$EBOLD D S1W
 .I '$$NOCSR S ST=$J("",2)_$J(TSHL,7,2)_":oeayg k''dq " D S1
 .S STW=$$H2U(":oeayg k''dq")_" "_$$BOLD_$J(TSHL,7,2)_$$EBOLD D S1W
 .
 .I '$$NOCSR S ST=$$HBR^%L1FRM($$LKH^W4L(NMB),21)_" "_%CLI_$J(NMB,7)_CLS D S1
 .S STW=$$H2U(" : gewl")_" "_$$BOLD_NMB_" "_$$H2U($$LKH^W4L(NMB)) D S1W
 ;
 I '$$NOCSR S ST=$J("",5)_$J(ZMANK,15)_" : dpnfd zlaw onf" D S1
 S STW=$$H2U(" : dpnfd zlaw onf")_" "_$J(ZMANK,15) D S1W
 ;
 I $$^W4MSL($G(LKHN)),$$^W4MSD(NMB) D
 .I '$$NOCSR S ST=$$HBR^%L1FRM($$LKH^W4L(LKHN),21)_" "_%CLI_LKHN_CLS_" : gewl" D S1
 .S STW=$$H2U(" : gewl")_" "_$$BOLD_LKHN_" "_$$H2U($$LKH^W4L(LKHN))_$$EBOLD D S1W
 ;
 S HRA2=$P($G(@$$^W4ORD@(HZM,"HR2")),"\\")
 S HRA2=$$U2H^%L1FRM(HRA2)
 I HRA2'="" D
 .I '$$NOCSR S ST=%CLI_HRA2_CLS D S1
 Q
 ;
 ;
PCBIT(HZM) ;
 I $G(AFTP),$D(@$$^W4ORD@(HZM,"CB"))<10 Q
 N N,I,PRHD S N="",STW="",PRHD=1,BITHZ=0
 ;
 I $$^W4HZMH(HZM) Q
 I $$I^W4PIZUL(HZM) Q
 ;
 F I=1:1 S N=$O(@$$^W4ORD@(HZM,"BIT",N)) Q:N=""  D
 .I N["-" Q
 .N OKV S OKV=1
 .I MESEC!ADSEC D
 ..I MESEC=0,ADSEC=(24*3600) Q
 ..S SEC=$P($P($G(^(N)),"*",5),",",2)
 ..S:SEC<(3600*$$SHAAZ^W4PRM) SEC=SEC+(24*3600)
 ..I SEC<MESEC!(SEC>ADSEC) S OKV=0
 .Q:'OKV
 .I $$AVAR(HZM,+N) Q
 .S WHODEL=$$WHODEL^W4HZMST(HZM,N)
 .I WHODEL="" S WHODEL=MKBL
 .I MIUN=2 D PCBHZ1(HZM,PRHD,N,WHODEL) S PRHD=0 Q
 .;;W "MESEC="_MESEC_"  ADSEC="_ADSEC,!
 .D PCBHZ1(HZM,PRHD,N,WHODEL) S PRHD=0 Q
 ; 
 I '$$NOCSR,BITHZ!($$DMSH^W4HZMST(HZM)<0) D
 .S ST=" "_%CLI_$J(-BITHZ,7,2)_CLS_" : dpnfda milehia" D S1
 I 'PRHD,$L(STW) S STW=STW_"</table>" D S1W ;;S STW="&nbsp;" D S1W
 ;
 I BITHZ!($$DMSH^W4HZMST(HZM)<0) D
 .S STW=$$H2U(" : dpnfda mihixt ilehia")_" "_$$BOLDRED_$J(-BITHZ,7,2)_$$EBOLD
 .N TS S TS=$$TSHL^W4HZMST(HZM)
 .I TS<0 D
 ..N DM S DM=$$DMSH^W4HZMST(HZM) Q:DM'<0
 ..S STW=STW_$$NBSP^%L1FRM(5)_$$H2U("gelyn inc ilehia")_" "_$$BOLDRED_$J(-DM,2,2)_$$EBOLD
 ..S STW=STW_$$NBSP^%L1FRM(5)_$$H2U("llek milehia")_" "_$$BOLDRED_$J(-BITHZ-DM,2,2)_$$EBOLD
 ..S SUMBITDM=SUMBITDM+DM
 .D S1W
 Q
 ;
 ;
PCHNH(HZM) ;
 I FIRSTLINE D KOTHZ(HZM) S FIRSTLINE=0
 I '$$NOCSR S ST="" D S1
 S STW="" D S1W
 S HNHHZ=0
 N MLZL S MLZL=$$^W4MLZR(HZM)
 I '$$NOCSR S ST="" D S1
 S STW="" D S1W
 I MLZL D
 .I '$$NOCSR S ST=%CLI_$J($$^W4NAME(MLZL),8)_" "_MLZL_CLS_" : caer" D S1
 .S STW=$$H2U(" : caer")_" "_$$BOLD_MLZL_" "_$$H2U($$^W4NAME(MLZL))_$$EBOLD D S1W
 ;
 ;;I HNHP D PCHNHP(HZM) ;------------------- HANAHOT PRITIM
 I $D(@$$^W4ORD@(HZM,"HNHP"))>9 D PCHNHP(HZM)
 ;
 I '$$NOCSR D
 .S ST="" D S1
 .S ST=%LIGHT1_$J("",10)_$J(HNHP,6,2)_" : dpnfda mihixtl zegpd "_CLS D S1
 .S ST="" D S1
 ;
 S STW="<table width=""80%"">"
 S STW=STW_"<tr><td>"_$$BOLD_$$H2U(" : dpnfda mihixtl zegpd")_$$EBOLD_"</td>"
 S STW=STW_"<td>"_$$BOLDRED_$J(HNHP,6,2)_$$EBOLD_"</td></tr>"
 ;
 I VHNHP'=3,$$HNHA^W4HZMST(HZM) D
 .N GLH,ISHER S GLH=$$^W4ORD_"(HZM,""HNH"")"
 .N SIBA1 S SIBA1=$P($G(@GLH),"*",4)
 .S ISHER=""
 .
 .N WHO S WHO=$P($G(@GLH),"*",2)
 .I WHO D
 ..S ISHER=$J($$^W4NAME(WHO)_" : xyi`",38)
 .
 .N HNHA S HNHA=$$HNHA^W4HZMST(HZM)
 .I HNHA D PCHNHA(HZM)
 ;
 D PCHNHASR(HZM)
 ;
 D PCHNH1(HZM)
 ;
 S HNHHZ=HNHP+HNH
 S STW=STW_"</table>" D S1W
 Q
 ;
 ;
PCHNHP(HZM) ;
 N N,I,ST,ST0,ST00,ST1,ST2,J,JJ,PRHD
 N GL S GL=$$^W4ORD_"(HZM,""HNHP"")"
 ;
 S HNHP=0
 S N="",PRHD=1
 ;
 D M2
 ;
 F I=1:1 S N=$O(@GL@(N)) Q:N=""  I N D
 .S ST00=$G(^(N))
 .S ST0=$G(@$$^W4ORD@(HZM,N))
 .S ST1=$G(@$$^W4ORD@(HZM,N+1))
 .I VHNHP=1,$$HNHSHAA(ST0) Q
 .I VHNHP=2,'$$HNHSHAA(ST0) Q
 .I VHNHP=3,+$$SPA^%L1FRM($P(ST0,"\",6))'=100 Q
 .
 .I PRHD D  S PRHD=0
 ..I '$$NOCSR S ST="" D S1 S ST=$P($T(M2),";",2) D S1
 ..S STW="" D S1W
 ..S STW="<table width=""100%"" ><tr>"
 ..S JJ="" F  S JJ=$O(M21(JJ),-1) Q:JJ=""  D
 ...S STW=STW_"<th>"_$$H2U(M21(JJ))_"</th>"
 ..S STW=STW_"</tr>"
 .
 .S J=0,ST="",STW=STW_"<tr>",A=""
 .S ST2=N_"\"_$P(ST0,"\",3)_"\"_$P(ST1,"\",5)_"\"_$P(ST0,"\",7)_"\"_-$P(ST1,"\")_"\"_-$P(ST1,"\",7)
 .F I1=1:1:6 D
 ..S RKV=$$CNWEB^%L1FRM($P(ST2,"\",I1))
 ..S J=J+1 S ST=ST_$J(RKV,M2(J))_" "
 ..D STYLE(RKV,M2T(J))
 ..S A=A_"<td "_STYLE_">"_$$H2U(RKV)_"</td>"
 .S STW=STW_A
 .
 .S HNHP=HNHP+$$SUMST(ST0)
 .I '$$NOCSR S ST=$E(ST,1,$L(ST)-1) D S1
 .S STW=STW_"</tr>"
 .S KAMHNHP=KAMHNHP+1
 .S QNHNP=$G(QNHNP)+1
 .S SUMHNHP=SUMHNHP+$$SUMST(ST0)
 .S SUMHNP=$G(SUMHNP)+$$SUMST(ST0)
 .
 .;;DHRP
 .
 .N GLH S GLH=$$^W4ORD_"(HZM,""HNH"")"
 .N WHO S WHO=$P($G(@GLH@(N)),"*",2)
 .N SIBA1 S SIBA1=$P($G(@GLH@(N)),"*",4)
 .
 .I WHO D
 ..N ISHER S ISHER=$$^W4NAME(WHO)_" : xyi`"
 ..I '$$NOCSR S ST=$J(ISHER,38) D S1 ; -- HEARA
 ..I '$$NOCSR S ST=$J(SIBA1_" : daiq",38) D S1 ; -- HEARA
 ..
 ..S STW=STW_"<tr><td>&nbsp;</td>"
 ..S STW=STW_"<td>"
 ..S STW=STW_$$BOLD("green")_$$H2U(SIBA1)_$$EBOLD_"</td>"
 ..S STW=STW_"<td>"_$$BOLD_$$H2U(ISHER)_$$EBOLD_"</td></tr>"
 .
 I 'PRHD S STW=STW_$$EMPTYTBLINE_"</table>" D S1W
 Q
 ;
 ;
PCHNHA(HZM) ;
 N ST
 I '$$NOCSR D
 .S ST=$J("",$S(HNHAH:6,1:15))_%LIGHT1_$J(HNHA,7,2)_$S(HNHAH:" = "_$J(HNHAH,5,2)_"%",1:"")_" :   %-a dgpd "_CLS D S1
 .S ST="" D S1
 .I ISHER'="" S ST=ISHER D S1
 .I SIBA1'="" S ST=SIBA1 D S1
 ;
 S STW=STW_"<tr><td>"_$$BOLD_$$H2U("   dgpd")_$$EBOLD
 S STW=STW_" = % "_$J(HNHAH,5,2)_$$EBOLD_"</td>"
 S STW=STW_"<td>"_$$BOLDRED_$J(HNHA,7,2)_$$EBOLD_"</td>"
 ;
 N GLH S GLH=$$^W4ORD_"(HZM,""HNH"")"
 ;
 I ISHER'=""!(SIBA1'="") D
 .S STW=STW_"<td>"_$$BOLD("green")_$$H2U(SIBA1)_$$EBOLD_"</td>"
 .S STW=STW_$$TDLINE_$$BOLD_$$H2U(ISHER)_$$EBOLD_"</td>"
 ;
 I ISHER="",SIBA1="" D
 .S STW=STW_"<td>&nbsp;</td><td>&nbsp;</td>"
 ;
 S STW=STW_"</tr>"
 ;
 D SUMHN(HNHA)
 Q
 ;
 ;
PCHNHASR(HZM) ;
 N LK,LK1
 N J,HN,HR F J=1:1 Q:'$D(@$$^W4ORD@(HZM,"CB","ASR",J))  D
 .N A S A=$G(^(J))
 .S HN=$J($P(A,"*",3),2,2) Q:'HN
 .D SUMHN(HN)
 .
 .S LK=$$H2U($P(A,"*",12))_" "_$P(A,"*")
 .S LK1=$P(A,"*",12)_" "_$P(A,"*")
 .
 .S STW=STW_"<tr><td>"_$$BOLD_$$H2U(" : "_LK_" gewll dgpd")_$$EBOLD_"&nbsp;"
 .S STW=STW_"</td><td>"_$$BOLDRED_HN_$$EBOLD_"</td><td>&nbsp;</td></tr>"
 .
 .I '$$NOCSR S ST=": "_LK1_" gewll dgpd" D S1
 .S ST=$J(HN,7,2) D S1
 Q
 ;
 ;
PCHNH1(HZM) ;
 N J,HN,HR,HR1
 F J="" F  S J=$O(@$$^W4ORD@(HZM,"CB","HNH1",J)) Q:J=""  I J D
 .N A S A=$G(^(J))
 .S HN=$J($P(A,"*"),2,2)
 .D SUMHN(HN)
 .Q:HN<.5&(HN>-.5)
 .S HR=$$H2U($P(A,"*",5))
 .S HR1=$P(A,"*",5)
 .
 .S STW=STW_"<tr><td>"_$$BOLD_$$H2U(" : g""ya dgpd")_$$EBOLD_"</td>"
 .S STW=STW_"<td>"_$$BOLDRED_HN_$$EBOLD_"</td>"
 .S STW=STW_"<td>"_$$BOLD("green")_HR_$$EBOLD_"</td>"
 .
 .S ISHER=""
 .N WHO S WHO=$P(A,"*",3)
 .I WHO D
 ..S ISHER=$J($$^W4NAME(WHO)_" : xyi`",38)
 .I ISHER'="" D
 ..S STW=STW_$$TDLINE_$$BOLD_$$H2U(ISHER)_$$EBOLD_"</td>"
 .I ISHER="" D
 ..S STW=STW_"<td>&nbsp;</td>"
 .S STW=STW_"</tr>"
 .I '$$NOCSR D
 ..S ST=$J(HR1,22)_$J(HN,7,2)_" g""ya dgpd" D S1
 ..I ISHER'="" S ST=ISHER D S1
 Q
 ;
 ;
SHOW ;
 I DOCH="B",+SSUMBIT'=SUMBIT D
 .I '$$NOCSR S ST=%CLI_$J(-SSUMBIT,7,2)_CLS_" mekqa milehia "_%CLI_SKAMBIT_CLS_" k""dq" D S1
 .S STW=$$BOLD_$$H2U(" k""dq")_$$EBOLD_" "_$$BOLDRED_SKAMBIT_$$EBOLD_" "_$$BOLD_$$H2U(" mekqa mihixt ilehia ")_$$EBOLD_$$BOLDRED_$J(-SSUMBIT,7,2)_$$EBOLD
 .I $G(SSUMBITDM) S STW=STW_$$NBSP^%L1FRM(5)_$$BOLD_$$H2U(" gelyn inc ilehia k""dq ")_$$EBOLD_$$BOLDRED_$J(-SSUMBITDM,2,2)_$$EBOLD_$$NBSP^%L1FRM(5)_$$BOLD_$$H2U(" llek milehia ")_$$EBOLD_" "_$$BOLDRED_$J(-SSUMBIT-SSUMBITDM,7,2)_$$EBOLD
 .D S1W
 ;
 I DOCH="H",+SSUMHNH'=+SUMHNH,VHNHP'=3 D
 .I '$$NOCSR S ST=%CLI_$J(SSUMHNH,7,2)_CLS_" : mekqa zeillk zegpd "_%CLI_SKAMHNH_CLS_" k""dq" D S1
 .S STW=$$BOLD_$$H2U(" k""dq")_$$EBOLD_" "_$$BOLDRED_SKAMHNH_$$EBOLD_" "_$$BOLD_$$H2U(" mekqa zeillk zegpd ")_$$EBOLD_" "_$$BOLDRED_$J(SSUMHNH,7,2)_$$EBOLD D S1W
 ;
 I DOCH="H" D
 .I '$$NOCSR S ST=%CLI_$J(SHNHRND,7,2)_CLS_" mekqa milebir zegpd "_%CLI_SKAMRND_CLS_" k""dq" D S1
 .S STW=$$BOLD_$$H2U(" k""dq")_$$EBOLD_" "_$$BOLDRED_SKAMRND_$$EBOLD_" "_$$BOLD_$$NBSP^%L1FRM(4)_$$H2U(" mekqa milebir zegpd ")_$$EBOLD_" "_$$BOLDRED_$J(SHNHRND,7,2)_$$EBOLD D S1W
 .I '$$NOCSR S ST=%CLI_$J(SSUMHNH+SHNHRND,7,2)_CLS_" mekqa milebir llek zegpd "_CLS_" k""dq" D S1
 .S STW=$$BOLD_$$H2U(" : mekqa milebir llek zeillk zegpd ")_$$EBOLD_" "_$$BOLDRED_$J(SSUMHNH+SHNHRND,7,2)_$$EBOLD D S1W
 ;
 I DOCH="H",+SSUMHNHP'=+SUMHNHP D
 .I '$$NOCSR S ST=%CLI_$J(SSUMHNHP,7,2)_CLS_" mekqa mihixtl zegpd "_%CLI_SKAMHNHP_CLS_" k""dq" D S1
 .S STW=$$BOLD_$$H2U(" k""dq")_$$EBOLD_" "_$$BOLDRED_SKAMHNHP_$$EBOLD_" "_$$BOLD_$$H2U(" mekqa mihixtl zegpd ")_$$EBOLD_" "_$$BOLDRED_$J(SSUMHNHP,7,2)_$$EBOLD D S1W
 ;
 I DOCH="0",SSUM0'=SUM0 D
 .I '$$NOCSR S ST=%CLI_$J(SSUM0,7,2)_CLS_" mekqa mihixt "_%CLI_SKAM0_CLS_" xknp k""dq" D S1
 .S STW=$$BOLD_$$H2U(" xknp k""dq")_$$EBOLD_" "_$$BOLDRED_SKAM0_$$EBOLD_" "_$$BOLD_$$H2U(" mekqa mihixt ")_$$EBOLD_" "_$$BOLDRED_$J(SSUM0,7,2)_$$EBOLD D S1W
 ;
ES ;;K @$$^W4MAIN("TMPS111")
 Q
 ;
 ;
PC S TXT=$$CLST^%L1FRM(TXT,%MDP("B"),%MDP("N"))
 S:$D(TXT("R")) TXT=%MDP("R")_TXT_%MDP("RL")
 N PCN S PCN=$ZP(@$$^W4PC@(PRINT,999999))+1
 I '$D(TS0)!'$D(TSS) D ^%L1TS
 S @$$^W4PC@(PRINT,PCN)=$TR(TXT,TS0,TSS)
 K TXT Q
 ;
M1 ; dry : mekq :zenk:   hixt xe`z   : cew ;
   ;  E  :  N   :  N :      H        :  E  ;
   S T=$P($T(M1),";",2)
   S T1=$P($T(M1+1),";",2)
   K M N J F J=1:1:$L(T,":") S M(J)=$L($P(T,":",J))
   K M1 F J=1:1:$L(T,":") S M1(J)=$P(T,":",J)
   K M1T F J=1:1:$L(T1,":") S M1T(J)=$TR($P(T1,":",J)," ","")
   Q
 ;
M2 ; dgpd : %: mekq :zenk:  hixt xe`z  :'ey;
   ;  N   : N:  N   : N  :     H       : E ;
   S T=$P($T(M2),";",2)
   S T1=$P($T(M2+1),";",2)
   K M2 N J F J=1:1:$L(T,":") S M2(J)=$L($P(T,":",J))
   F J=1:1:$L(T,":") S M21(J)=$P(T,":",J)
   K M2T F J=1:1:$L(T1,":") S M2T(J)=$TR($P(T1,":",J)," ","")
   Q
 ;
NAME(CODOV) ;
 S NAME=$$^W4NAME(CODOV)
 Q NAME
 ;
 ;
PCBHZ1(HZM,FIRST,N,WHODEL) ;
 ;---------------------------
 ; dpnfda milehia zexey zbvd
 ;---------------------------
 Q:DOCH'="B"&(DOCH'="0")
 I $G(HZM)<1 Q
 N ST,ST0,J,I1,M S ST0=""
 I $G(FIRSTLINE) D KOTHZ(HZM) S FIRSTLINE=0
 D M1 S ST=""
 ;
 I FIRST D
 .I '$$NOCSR D S1 S ST=$P($T(M1),";",2) D S1
 .S STW="<table width=""100%"" dir="""_$$^%W1DIR_""">"
 .S STW=STW_"<tr>" D
 ..N JJ S JJ="" F  S JJ=$O(M1(JJ),-1) Q:JJ=""  D
 ...S STW=STW_"<th>"_$$H2U(M1(JJ))_"</th>"
 .S STW=STW_"</tr>" ;
 ;
 I N'["-" D
 .S ST0=$G(@$$^W4ORD@(HZM,N))
 .N TSF S TSF=$P(ST0,"\",6)
 .N SUM S SUM=$P(ST0,"\",7)
 .;;S $P(ST0,"\",6)=""
 .;;S $P(ST0,"\",7)=$P(ST0,"\",7)-TSF ; --> COMMENT 04/05/21 
 ;
 I N["-" D
 .N A
 .I $L(N,"-")=2 D  Q
 ..S A=$G(@$$^W4ORD@(HZM,+$P(N,"-"),+$P(N,"-",2))) Q
 ..S ST0=+$P(N,"-",2)_"\\"_$P(A,"\")_"\"_$P(A,"\",2)_"\"_$P(A,"\",3)_"\\"_($P(A,"\",2)*$P(A,"\",3))_"\"_$P(A,"\",4) Q
 .
 .S A=$G(@$$^W4ORD@(HZM,+$P(N,"-"),+$P(N,"-",2),+$P(N,"-",3)))
 .I $P(A,"\") D  Q
 ..S ST0=$P(A,"\")_"\\"_$P(A,"\",2)_"\"_$P(A,"\",7)_"\"_$P(A,"\",3)_"\\"_($P(A,"\",7)*$P(A,"\",3))_"\"_$P(A,"\",6)
 .
 .S ST0=$P(A,"\",4)_"\\"_$P(A,"\",5)_"\"_$P(A,"\",7)_"\"_$P(A,"\",3)_"\\"_($P(A,"\",7)*$P(A,"\",3))_"\"_$P(A,"\",6)
 ;
 S J=0,ST="",A=""
 F I1=7,5,3,1 D  ; --- SHURAT HAZMANA
 .S J=J+1
 .N RKV S RKV=$$CNWEB^%L1FRM($P(ST0,"\",I1))
 .S ST=ST_$S(I1=7:$J(RKV,M(J),2),1:$J(RKV,M(J)))_" "
 .D STYLE(RKV,M1T(J))
 .S A="<td "_STYLE_">"_$S(I1=7:$J(RKV,2,2),1:$$H2U(RKV))_"</td>"_A
 ;
 N TIM S TIM="&nbsp;"
 I N'["-" D
 .N BIT S BIT=$G(@$$^W4ORD@(HZM,"BIT",N))
 .S TIM=$$T^%L1TIME($P($P(BIT,"*",5),",",2))
 S A=A_"<td>"_TIM_"</td>"
 S ST=TIM_" "_ST
 I '$$NOCSR S ST=%LIGHT1_$E(ST,1,$L(ST)-1)_CLS D S1
 S STW=STW_"<tr>"_A_"</tr>"
 ;
 N STBIT S STBIT=$G(@$$^W4ORD@(HZM,"BIT",N))
 ;
 N HRP S HRP=$P(STBIT,"*",4)
 ;
 I $L(HRP) D
 .I '$$NOCSR S ST=$J(HRP,20) D S1
 .;;S STW=STW_"<tr>"_$$TDLINE_$$BOLD_$$H2U(HRP)_$$EBOLD_"</td></tr>"
 ;
 I $$EX2KITCH^W4HZMST(HZM,N) D
 .I '$$NOCSR S ST=%CLI_"gahndn `vi hixt"_CLS D S1
 .;;S STW=STW_"<tr>"_$$TDLINE_$$BOLDRED_$$H2U("gahndn `vi hixt")_$$EBOLD_"</td></tr>"
 .;;S STW=STW_"<tr>"_$$EMPTYTBLINE_"</tr>"
 .I '$$NOCSR S ST="" D S1
 ;
 S SUMBIT=SUMBIT+$P(ST0,"\",7),KAMBIT=KAMBIT+1
 ;
 I DOCH="B" S BITHZ=BITHZ+$P(ST0,"\",7)
 ;
 I DOCH="0" D
 .N QN,SUM S QN=$P(ST0,"\",5),SUM=$P(ST0,"\",7)
 .S KAM0=KAM0+QN
 .S KAMHZ0=KAMHZ0+QN
 .S SKAM0=SKAM0+QN
 .S SUM0=SUM0+SUM
 .S SUMHZ0=SUMHZ0+SUM
 ;
 I DOCH'="B",$E($G(@$$^W4ORD@(HZM,N+1)))="-" D  ; --- HANAHA LE PARIT
 .N ST,ST0,I,J
 .S ST0=^(N+1)
 .S J=0,ST="",A="" S STW=STW_"<tr>"
 .F I1=7,5,3,1 D
 ..S J=J+1
 ..N RKV S RKV=$$CNWEB^%L1FRM($P(ST0,"\",I1))
 ..I I1=7 S RKV=$J(RKV,2,2)
 ..S ST=ST_$J(RKV,M(J))_" "
 ..D STYLE(RKV,M1T(J))
 ..S A="<td "_STYLE_">"_$$H2U(RKV)_"</td>"_A
 .I '$$NOCSR S ST=$E(ST,1,$L(ST)-1) D S1
 .S STW=STW_A_"</tr>"
 .
 .S HRP=$P(ST0,"\",8)
 .I $L(HRP) D
 ..I '$$NOCSR S ST=$J(HRP,30) D S1
 ..S STW=STW_"<tr>"_$$TDLINE_$$BOLD_$$H2U(HRP)_$$EBOLD_"</td></tr>"
 ..I '$$NOCSR S ST="" D S1
 .
 .N SUM S SUM=$P(ST0,"\",7)
 .
 .I DOCH="B" D
 ..S BITHZ=BITHZ+SUM
 ..S SUMBIT=SUMBIT+SUM
 .
 .I DOCH="0" D
 ..S SUM0=SUM0+SUM
 ..S SUMHZ0=SUMHZ0+SUM
 ;
 I WHODEL D
 .I '$$NOCSR S ST=$J("",15)_$$HBR^%L1FRM($$NAME(WHODEL),15)_" : lhia in" D S1
 .S STW=STW_"<tr><td>"_$$H2UG(" : lhia in")_" "_$$BOLD_$$H2U($$NAME(WHODEL))_$$EBOLD_"</td>"
 .S STW=STW_"<td>"_$$H2UG(" : lehia zaiq")_" "_$$BOLD_$$H2U($$SIBA1^W4HZMST(HZM,N))_$$EBOLD_"</td>"
 .N EX S EX=$$EX2KITCH^W4HZMST(HZM,N)
 .S STW=STW_"<td>"_$$H2UG(" : gahnn `vi m`d")_" "_$$BOLD_$$H2U($S(EX:"ok",1:"`l"))_$$EBOLD_"</td>"
 .S STW=STW_"</tr>"
 .S STW=STW_$$EMPTYTBLINE
 .I '$$NOCSR S ST="" D S1
 ;
 Q
 ;
 ;
HNHSHAA(ST) ;
 I $P(ST,"\",8)["ry itl" Q 1
 I $P(ST,"\")["-",$P(ST,"\")["%",$P(ST,"\",8)["*<" Q 1
 I $P(ST,"\")["-",$P(ST,"\")["%",$P(ST,"\",5)<0 Q 1
 Q 0
 ;
GETBITHN(HZM) ;
 S HNH=$$HNH^W4HZMST(HZM)
 S HNHP=$S($D(@$$^W4ORD@(HZM,"HNHP"))<10:0,1:1)
 S PRHNH=$S(HNH>.9!(HNH<-.9):1,1:0)
 S BIT=$$BIT(HZM)
 I $G(VHNHP)=3 D
 .N I,OK S OK=0
 .F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  I $$SPA^%L1FRM($P(^(I),"\"))="-100%" S OK=1 Q
 .I 'OK S PRHNH=0,HNHP=0
 Q
 ;
BOLD(COLOR) ;
 N SPN
 S SPN="<span style=""font-weight:bold"
 I $G(COLOR)'="" S SPN=SPN_";color:"_COLOR
 S SPN=SPN_""" "_$G(DOP)_" >"
 Q SPN
 ;
BOLDRED(STAM) ;
 Q "<span style=""text-align:right;font-weight:bold;color:red"" dir=""LTR"">"
EBOLD(STAM) ;
 Q "</span>"
 ;
H2U(RKV) ;
 Q $$H2U^%L1FRM(RKV)
 ;
H2UG(RKV) ;
 Q "<span style=""color:grey"">"_$$H2U^%L1FRM(RKV)_"</span>"
 ;
TDLINE(STAM) ;
 Q "<td colspan=""4"">"
 ;
EMPTYLINE(STAM) ;
 Q "<tr><td>&nbsp;</td></tr>"
 ;
EMPTYTBLINE(STAM) ;
 Q "<tr><td colspan=""4"">&nbsp;</td></tr>"
 ;
STYLE(RKV,TYPE) ;
 S STYLE=" style=""text-align:right;"
 ;;I TYPE="N",RKV<0 S STYLE=STYLE_"color:red"
 S STYLE=STYLE_""""
 I TYPE="N" S STYLE=STYLE_"  dir=""LTR"" "
 Q
 ;
SPACE(STAM) ;
 Q "&nbsp;&nbsp;&nbsp;"
 ;
REPNAME(REP) ;
 I REP="B" Q "DELETINGREPORT"
 I REP="H" Q "DISCOUNTSHOW"
 I REP="0" Q "ITEM0REPORT"
 Q ""
 ;
INIT ;
 D:$G(MSD) PUT^%W1PRM("MSD",MSD)
 D ^W3CSS,^W4CSS
 D PUT^%W1PRM("REPNAME",$$REPNAME($G(%ARG("REP"))))
 Q
 ;
VHNHPNM(VHNHP) ;
 I VHNHP=0 Q "mihixtl zegpd lk bivdl"
 I VHNHP=1 Q "zereaw zegpd `ll mihixtl zegpd bivdl"
 I VHNHP=2 Q "mihixtl zeraw zegpd wx bivdl"
 I VHNHP=3 Q "( O.T.H. ) 100% mihixt zegpd wx bivdl"
 Q ""
 ;
AVAR(HZM,N) ;
 Q $$AVAR^W4HZMST(HZM,N)
 ;
HRHN(HZM) ;
 N HRHN
 S HRHN=""
 N J S J="" F  S J=$O(@$$^W4ORD@(HZM,"CB","HNH1",J))  Q:J=""  I J D
 .N A S A=$P($G(^(J)),"*",5) Q:A=""
 .S HRHN=HRHN_$$H2U(A)_";"
 S HRHN=$E(HRHN,1,$L(HRHN)-1)
 Q HRHN
 ;
SUMHN(HN) ;
 S SUMHNH=SUMHNH+HN
 S SUMHN=$G(SUMHN)+HN
 I HN'<.5 D
 .S QNHN=$G(QNHN)+1
 .S KAMHNH=KAMHNH+1
 Q
 ;
SUM ;
 N NOPC,COLSPAN
 I '$$NOCSR S ST=%CLI_$J(SUMHN,7,2)_CLS_" mekqa zeillk zegpd "_%CLI_QNHN_CLS_" k""dq" D S1
 ;
 S STW="<hr>"_$$BOLD_$$H2U(" k""dq")_$$EBOLD_" "_$$BOLDRED_QNHN_$$EBOLD
 S STW=STW_" "_$$BOLD_$$H2U(" mekqa zeillk zegpd ")_$$EBOLD
 S STW=STW_" "_$$BOLDRED_$J(SUMHN,7,2)_$$EBOLD
 ;
 S COLSPAN=7
 D S1W
 ;
 I $G(QNHNP) D
 .I '$$NOCSR S ST=" "_%LIGHT1_$J(SUMHNP,7,2)_" mekqa "_QNHNP_" : mihixtl zegpd "_CLS D S1
 .;
 .S STW=$$BOLD_$$H2U(" : mihixtl zegpd")_$$EBOLD
 .S STW=STW_" "_$$BOLDRED_QNHNP_$$EBOLD_" "_$$SPACE_$$H2U(" : mekqa ")_" "_$$BOLDRED
 .S STW=STW_$J(SUMHNP,7,2)_$$EBOLD
 .D S1W
 ;
 S STW="&nbsp:"
 D S1W
 Q
 ;
BIT(HZM) ;
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"BIT",N)) Q:N=""  D  Q:OK
 .I N'["-",$P($G(^(N)),"*",4)'["xar" D
 ..I $G(MLZRP),'$$USL(HZM,MLZRP,N) Q
 ..S OK=1
 I OK!$G(MLZRP) Q OK
 ;
 N I F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D  Q:OK
 .I $$QN^W4HZMST(HZM,I)<0,'$$AVAR^W4HZMST(HZM,I) S OK=1
 Q OK
 ;
PRINTCSR ;
 D ^W4MDPPC N SM S SM=0
 N N,A S N="" F  S N=$O(@$$^W4MAIN("TMPS111")@(N)) Q:N=""  D
 .S A=$G(^(N))
 .D ^%W1PCSR($G(PRINT),A,SM)
 ;
 N ST S ST=$C(10,10,10,10,10)_$G(%MDP("CUT"))
 D S12^%W1PCSR
 Q
 ;
NOCSR(STAM) ;
 I $D(MAIL) Q 1
 Q 0
 ;
HRP ; 
 N HRP S HRP=$P(ST00,"*",4) ;;$$HR(ST0)
 I '$$NOCSR S ST=$J(HRP,30) D S1 ; -- HEARA
 S STW=STW_"<tr>"_$$TDLINE_$$BOLD("green")_$$H2U(HRP)_$$EBOLD_"</td></tr>"
 I '$$NOCSR I HRP'?.P S ST="" D S1
 I HRP'="" D
 .S STW=STW_$$EMPTYTBLINE
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
