W4HZHC2 ; DOCH HAZMANOT LEFI SHLIHIM ( CSR ) [ 27.12.18 06:16 ] [ 26.12.18 12:52 ] [ 20.12.18 19:34 ] 
 N (JB,%ARG,%REM)
 ;;S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$G(JB)
 ;
 D PRM
 ;
 S GLRF=$$^W4GL("W4LINKD")
 ;
 S VRM=$$^W4MAIN("VRM") K @VRM
 S TMPS111=$$^W4MAIN("TMPS111") K @TMPS111
 S SH=0,SM=1
 S %SCRN="P1HZ"
 ;
 I $$PRINT D ^W4MDPPC
 ;
 F DT=MEDT:1:ADDT D
 .S N="" F  S N=$O(@GLRF@(DT,N)) Q:N=""  D
 ..D HZM(N)
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
 ;
 I $$VP="XMENU" D BACKBUT^W4SGYOM
 ;
 W " <table width=""60%"">",!
 ;
 K SSUM
 S DTH="" F  S DTH=$O(@VRM@(DTH)) Q:DTH=""  I $D(^(DTH))>9 D
 .I $G(%ARG("DOP")),$D(@VRM@(DTH,%ARG("DOP")))<10 Q
 .D TRSP,TRSP,TRHR,TRHR
 .W "<tr><td colspan=""2"" "
 . W " style=""font-size:"_$$^W3FSZ(16)_";text-decoration:underlined"" "
 . W ">"
 .  W $$^%W1DICT("DATE")_" : "_$ZD(DTH,"DD.MM.YY")
 .  S TX=$ZD(DTH,"DD.MM.YY")_" : jix`z",L=$L(TX)
 .  D KAV("","*")
 .  S ST="" D S1
 .  S ST=$G(%MDP("BB"))_TX_$G(%MDP("N")) D S1
 . W "</td>"
 .W "</tr>",!
 .
 .S PSL="" F  S PSL=$O(@VRM@(DTH,PSL)) Q:PSL=""  D
 ..I $G(%ARG("DOP")),+PSL'=+%ARG("DOP") Q
 ..S PRPSL=1
 ..D TRSP
 ..W "<tr><td colspan=""2"">"
 .. W "<hr><span style=""color:green;font-weight:bold"">"
 ..  S PSL1=$G(@$$^W4GL("P1SL")@(PSL))
 ..  S TX=PSL1_" "_PSL,L=$L(TX)
 ..  S ST="" D S1
 ..  D KAV("","=")
 ..  S ST=$G(%MDP("B"))_TX_$G(%MDP("N")) D S1
 ..  D KAV("","=")
 ..  W PSL_" "_$$H2U^%L1FRM(PSL1)
 .. W "<hr>"
 ..W "</td></tr>",!
 ..
 ..S SHAA="" F  S SHAA=$O(@VRM@(DTH,PSL,SHAA)) Q:SHAA=""  D
 ...S HZM="" F  S HZM=$O(@VRM@(DTH,PSL,SHAA,HZM)) Q:HZM=""  D
 ....S A=$G(^(HZM))
 ....D GA^W4SCREF(%SCRN,$$^W4ORD_"(HZM)")
 ....D PRS^%L1FRM(A,"NMB\NAME\ADR\IR\SOAD\TSHL\DMSH\SHUL\SHULA\SUGT1\TIP\ITRA","\")
 ....S TRH=$$TRH^W4HZMST(HZM)
 ....I PRPSL=0 D KAV,TRHR
 ....I PRPSL=1 S PRPSL=0
 ....S ST=TRH_" ^ jix`z" D ST
 ....W "<tr><td>"_$$H2U^%L1FRM("jix`z")_"</td><td>"_TRH_"<td></tr>",!
 ....S ST=SHAA_" ^ dry" D ST
 ....W "<tr><td>"_$$H2U^%L1FRM("dry")_"</td><td>"_SHAA_"<td></tr>",!
 ....S ST=HZM_" ^ dpnfd" D ST
 ....W "<tr><td>"_$$H2U^%L1FRM("dpnfd")_"</td><td style=""font-weight:bold;cursor:pointer"" onClick=""ShowOrder('"_HZM_"')"">"_HZM_"<td></tr>",!
 ....S ST=NAME_" ^ gewl" D ST
 ....W "<tr><td>"_$$H2U^%L1FRM("gewl")_"</td><td>"_$$H2U^%L1FRM(NAME)_"<td></tr>",!
 ....S ST=ADR_" ^ zaezk" D ST
 ....W "<tr><td>"_$$H2U^%L1FRM("zaezk")_"</td><td>"_$$H2U^%L1FRM(ADR)_"<td></tr>",!
 ....D SSUM(DTH,PSL,"DMSH",DMSH)
 ....S ST=$J(DMSH,2,2)_" ^ gelyn inc" D ST
 ....W "<tr><td>"_$$H2U^%L1FRM("gelyn inc")_"</td><td>"_$J(DMSH,2,2)_"<td></tr>",!
 ....D SSUM(DTH,PSL,"TSHL",TSHL)
 ....S ST=$J(TSHL,2,2)_" ^ melyzl" D ST
 ....W "<tr><td>"_$$H2U^%L1FRM("melyzl")_"</td><td>"_$J(TSHL,2,2)_"<td></tr>",!
 ....S ST=SUGT1_" ^ melyz beq" D ST
 ....W "<tr><td>"_$$H2U^%L1FRM("melyz beq")_"</td><td>"_$$H2U^%L1FRM(SUGT1)_"<td></tr>",!
 ....D SSUM(DTH,PSL,"SHUL",SHUL)
 ....S ST=$J(SHUL,2,2)_" ^ mley" D ST
 ....W "<tr><td>"_$$H2U^%L1FRM("mley")_"</td><td>"_$J(SHUL,2,2)_"<td></tr>",!
 ....S ST=$J(SHULA,2,2)_" ^ dtwd" D ST
 ....D SSUM(DTH,PSL,"SHULA",SHULA)
 ....I $G(SHULA) W "<tr><td>"_$$H2U^%L1FRM("dtwd")_"</td><td>"_$J(SHULA,2,2)_"<td></tr>",!
 ....D SSUM(DTH,PSL,"TIP",TIP)
 ....I $G(TIP) S ST=$J(TIP,2,2)_" ^ tih" D ST
 ....I $G(TIP) W "<tr><td>"_$$H2U^%L1FRM("tih")_"</td><td>"_$J(TIP,2,2)_"<td></tr>",!
 ....S ITRA=TSHL+TIP-SHUL-SHULA
 ....S ST=$J(ITRA,2,2)_" ^ dxzi" D ST
 ....D SSUM(DTH,PSL,"ITRA",ITRA)
 ....W "<tr><td>"_$$H2U^%L1FRM("dxzi")_"</td><td>"_$J(ITRA,2,2)_"<td></tr>",!
 ..D TOT("P",PSL)
 .D TOT("D",DTH)
 ;
 I MEDT'=ADDT D TOT("A","ALL")
 ;
 W "</table>",!
 I $$VP="XMENU" W "<br><br>" D BACKBUT^W4SGYOM
 W "</div>",!
 ;
 I $$PRINT D
 .N N S N="" F  S N=$O(@TMPS111@(N)) Q:N=""  I N D PC($G(^(N)))
 .I $$VP'="XMENU" D
 ..D ^W4CUT($G(PRINT),$G(%MDP("CUT")))
 ;
 K @TMPS111,@VRM
 Q
 ;
 ;
HZM(HZM) ;
 S %SCRN="P1HZ"
 ;
 I $$HZM^W4MSD(HZM) Q 
 ;
 D GA^W4SCREF(%SCRN,$$^W4ORD_"(HZM)")
 I PSL="" S OK=0 Q
 ;
 N DTH S DTH=$$^%L1DC(TRH,3) Q:'DTH
 ;
 I DTH<MEDT S OK=0 Q
 I DTH>(ADDT+1) S OK=0 Q
 I DTH=(ADDT+1),SHAA'<$$SHAAZ^W4PRM!$$NIGHT^W4PRM!'$$^W4SHAAZ S OK=0 Q
 ;
 S BAIT=$$BAIT^W4HZMST(HZM),DIRA=$$DIRA^W4HZMST(HZM)
 I BAIT,DIRA S BAIT=BAIT_"/"_DIRA
 ;;S ADR=BAIT_" "_$$KTV^W4HZMST(HZM)
 S ADR=$$KTVM^W4HZMST(HZM)
 ;
 S IR=$$IR^W4HZMST(HZM)
 ;
 S SOAD=$$^W4SOAD(HZM)
 ;
 S SHAA=$P($P(SHAA,":",1,2)," ")
 ;
 I $$^W4ISCDLK(LKHN) S NMB=LKHN
 N NMB1 S NMB1=$TR(NMB,"-","")
 S SUGS=$$SUGL^W4L(NMB)
 D D(1)
 ;
 I $G(MEPSL),PSL<MEPSL!(PSL>$G(ADPSL)) S OK=0 Q
 ;
 S IR=$$SPA^%L1FRM($G(IR))
 I $$^W4MSL(NMB),IR="" S IR="TAKEAWAY"
 I IR="eti aia` lz" S IR="aia` lz"
 ;
VIBMKBL ;
 D D(2)
 ;
 N STS,I D MVT
 ;
 S SUGT="",STS=$G(@$$^W4ORD@(HZM,"CB"))
 F I=2:1:5 I $P(STS,"\",I) S SUGT=SUGT_(I-1)_","
 I $P(STS,"\",9) S SUGT=SUGT_"5,"
 I SUGT'[4,$D(@$$^W4ORD@(HZM,"CB","ASR")) S SUGT=SUGT_"4,"
 S SUGT=$E(SUGT,1,$L(SUGT)-1)
 ;
TS ;
 S MESUGT=$G(MESUGT)
 I '$G(ADSUGT) S ADSUGT=99999
 ;
 D D(5)
 I MESUGT>0 S OK=0 F I=MESUGT:1:ADSUGT I SUGT[I S OK=1 Q
 I MESUGT>0 Q:'OK
 ;
 D
 .S SUGT1=""
 .N I,S F I=1:1:$L(SUGT,",") S S=$P(SUGT,",",I),SUGT1=SUGT1_$G(MVT(S))_";"
 S SUGT1=$E(SUGT1,1,$L(SUGT1)-1)
 ;
 S SHAASG=$ZD($$MKRTIME^W4HZMST(HZM),"24:60")
 ;
 D D(7)
 ;
 S ITRA=TSHL+TIP-SHUL-SHULA
 I ITRA'>0 S ITRA=0
 I SHAA="" S SHAA=0
 S @VRM@(DTH,PSL,SHAA,HZM)=NMB_"\"_NAME_"\"_ADR_"\"_IR_"\"_SOAD_"\"_TSHL_"\"_DMSH_"\"_SHUL_"\"_SHULA_"\"_SUGT1_"\"_TIP_"\"_ITRA
 Q
 ;
 ;
TAW(STAM) ;
 N N,OK S N="",OK=0
 F  S N=$O(@$$^W4GL("SUGS")@(N)) Q:N=""  D  Q:OK
 .I $TR(^(N),". ","")="TAW"!($TR(^(N),". ","")="TAKEAWAY") S OK=1
 Q N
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
 I $G(%ARG("MEDATE"))="" S %ARG("MEDATE")=$ZD($$^W4DZ,"DD.MM.YY")
 I $G(%ARG("ADDATE"))="" S %ARG("ADDATE")=$ZD($$^W4DZ,"DD.MM.YY")
 ;
 I $$VP="XMENU" D
 .S %ARG("MEDATE")=$ZD($$^W4DZ,"DD.MM.YY")
 .S %ARG("ADDATE")=$ZD($$^W4DZ,"DD.MM.YY")
 .N PSL
 .I $$VP="XMENU" S PSL=$$GET^W4TMPANS("XMENU","CHOICEMESSENGER")
 .I PSL S %ARG("DOP")=PSL
 ;
 I $$VP="TELMENU" D
 .S PSL=$$GET^W4TMPANS("TELMENU","CHOICEMESSENGER")
 .I PSL?.E1"_".P1N.N.E S PSL=$$SPA^%L1FRM($P(PSL,"_",2))
 .S %ARG("MEDATE")=$$GET^W4TMPANS("TELMENU","MEDATE")
 .S %ARG("ADDATE")=$$GET^W4TMPANS("TELMENU","ADDATE")
 .I PSL S %ARG("DOP")=PSL
 .;;ZWR %ARG
 ;
 S MEDT=$$^%L1DC(%ARG("MEDATE"),3)
 S ADDT=$$^%L1DC(%ARG("ADDATE"),3)
 ;
 S MEPSL=$G(%ARG("MEPSL"))
 S ADPSL=$G(%ARG("ADPSL")) I 'ADPSL S ADPSL=9999
 ;
 S MESHAA=$G(%ARG("MESHAA"))
 S ADSHAA=$G(%ARG("ADSHAA"))
 I 'ADSHAA S ADSHAA=99
 I ADSHAA<MESHAA S ADSHAA=ADSHAA+24
 ;
 S MESUGT=$G(%ARG("MESUGT"))
 S ADSUGT=$G(%ARG("ADSUGT")) I 'ADSUGT S ADSUGT=99
 Q
 ;
 ;
TAKEAWAY(IR) ;
 I $TR(IR," .","")'="TAKEAWAY",$TR(IR," .","")'="TAW" Q 0
 Q 1
 ;
D(NOM) ; 
 ;;S ^D(HZM)=NOM 
 Q 
 ;
TRHR ; 
 W "<tr><td colspan=""2""><hr></td></tr>",! 
 Q 
 ;
TRSP ; 
 W "<tr><td colspan=""2"">&nbsp;</td></tr>",! 
 Q 
 ;
TRBOLD(STAM) ; 
 Q "<tr style=""font-weight:bold"">" 
 ; 
S1 ; 
 S SH=$O(@TMPS111@(9999),-1)+1 
 S @TMPS111@(SH)=$J(ST,$$WD)
 Q
 ;
ST ; 
 N RK,RK1
 S RK=$P(ST,"^")
 S RK1=$P(ST,"^",2)
 S SH=$O(@TMPS111@(9999),-1)+1 
 S @TMPS111@(SH)=$$HBR^%L1FRM(RK,20)_" : "_$$HBR^%L1FRM(RK1,15)
 Q 
 ;
ST1 ; 
 N RK,RK1
 S RK=$P(ST,":")
 S RK1=$P(ST,":",2)
 S SH=$O(@TMPS111@(9999),-1)+1 
 S @TMPS111@(SH)=$$HBR^%L1FRM(RK,10)_" : "_$$HBR^%L1FRM(RK1,25)
 Q 
 ;
KAV(L,SMB) ;
 I '$G(L) S L=$$WD
 I $G(SMB)="" S SMB="-"
 S SH=$O(@TMPS111@(9999),-1)+1 
 S @TMPS111@(SH)=$TR($J("",L)," ",SMB)
 Q 
 ;
WD(STAM) ; 
 Q 38 
 ;
PC(TXT) I '$G(PRINT) G EPC
 I $$GETP^%W1PRM("NOPC") G EPC
 I '$D(TS0)!'$D(TSS) D ^%L1TS
 I '$G(SM) S SM=0
 N ST S ST=$J("",SM)_$TR(TXT,TS0,TSS)
S11 S @$$^W4PC@(PRINT,$ZP(@$$^W4PC@(PRINT,""))+1)=$E(ST,1,255)
EPC K TXT
 Q
 ;
PRINT(STAM) ;
 Q $G(%ARG("PRINT"))
 ;
TOT(PR,PSL) ;
 I $G(PR)="" Q
 I $G(PSL)="" Q
 ;
 I PR="D"!(PR="A"),MEDT=ADDT Q
 ;;I PR="P",$G(%ARG("DOP")),MEDT=ADDT Q
 ;
 D KAV N PSL1
 D TRHR,TRSP
 ;
 I $G(PR)="P" D
 .S PSL1=$G(@$$^W4GL("P1SL")@(PSL))
 .S ST=$G(%MDP("B"))_PSL_" gily itl k""dq"_$G(%MDP("N")) D S1
 .W $$TRBOLD_"<td colspan=""2"" style=""color:green"">"_$$H2U^%L1FRM(PSL1_" gily itl k""dq")_"</td><td>&nbsp;<td></tr>",!
 ;
 I $G(PR)="D" D
 .S PSL1=$ZD(PSL,"DD.MM.YY")_" jix`z itl k""dq"
 .S ST=$G(%MDP("B"))_PSL1_$G(%MDP("N")) D S1
 .W $$TRBOLD_"<td colspan=""2"" style=""color:green"">"_$$H2U^%L1FRM(PSL1)_"</td><td>&nbsp;<td></tr>",!
 ;
 I $G(PR)="A" D
 .S PSL1=": dtewzl k""dq"
 .S ST=$G(%MDP("B"))_PSL1_$G(%MDP("N")) D S1
 .W $$TRBOLD_"<td colspan=""2"" style=""color:green"">"_$$H2U^%L1FRM(PSL1)_"</td><td>&nbsp;<td></tr>",!
 ;
 S ST=$J($G(SSUM(PSL,"DMSH")),2,2)_" : gelyn inc k""dq" D ST1
 W $$TRBOLD_"<td>"_$$H2U^%L1FRM("gelyn inc k""dq")_"</td><td>"_$J($G(SSUM(PSL,"DMSH")),2,2)_"<td></tr>",!
 S ST=$J($G(SSUM(PSL,"TSHL")),2,2)_" : melyzl k""dq" D ST1
 W $$TRBOLD_"<td>"_$$H2U^%L1FRM("melyzl k""dq")_"</td><td>"_$J($G(SSUM(PSL,"TSHL")),2,2)_"<td></tr>",!
 S ST=$J($G(SSUM(PSL,"SHUL")),2,2)_" : mley k""dq" D ST1
 W $$TRBOLD_"<td>"_$$H2U^%L1FRM("mley k""dq")_"</td><td>"_$J($G(SSUM(PSL,"SHUL")),2,2)_"<td></tr>",!
 S ST=$J($G(SSUM(PSL,"SHULA")),2,2)_" : dtwd k""dq" D ST1
 W $$TRBOLD_"<td>"_$$H2U^%L1FRM("dtwd k""dq")_"</td><td>"_$J($G(SSUM(PSL,"SHULA")),2,2)_"<td></tr>",!
 S ST=$J($G(SSUM(PSL,"TIP")),2,2)_" : tih k""dq" D ST1
 W $$TRBOLD_"<td>"_$$H2U^%L1FRM("tih k""dq")_"</td><td>"_$J($G(SSUM(PSL,"TIP")),2,2)_"<td></tr>",!
 S ST=$J($G(SSUM(PSL,"ITRA")),2,2)_" : dxzi k""dq" D ST1
 W $$TRBOLD_"<td>"_$$H2U^%L1FRM("dxzi k""dq")_"</td><td>"_$J($G(SSUM(PSL,"ITRA")),2,2)_"<td></tr>",!
 Q
 ;
SSUM(DTH,PSL,RKV,VL)
 S SSUM(PSL,RKV)=$G(SSUM(PSL,RKV))+VL
 S SSUM(DTH,RKV)=$G(SSUM(DTH,RKV))+VL
 S SSUM("ALL",RKV)=$G(SSUM("ALL",RKV))+VL
 Q
 ;
VP(STAM) ;
 Q $$VP^W4SCASK
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
