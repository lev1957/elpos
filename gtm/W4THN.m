W4THN(DAT) ; [ 21.10.26 16:06 ] [ 13.10.26 08:34 ] [ 12.10.26 15:21 ] 
 N (JB,%ARG,DAT)
 I $G(%ARG("SHOW"))=0 Q
 S ISSUETIME=$H
 I DAT?5N S DAT=$ZD(DAT,"DD.MM.YY")
 ;
 S TMPTHN=$$^W4MAIN("TMPTHN")
 K @TMPTHN
 I $$DEP S TMPTHN=$E(TMPTHN,1,$L(TMPTHN)-1)_",DEP)"
 ;
 I $G(%ARG("DAY")),'$G(%ARG("DAY1")),$G(%ARG("SHAOT"))?.P D DEPCHKBOX Q
 I $G(%ARG("DAY")),'$G(%ARG("DAY1")),$G(%ARG("SHAOT"))'?.P D DAY(DAT,%ARG("SHAOT")) Q
 ;
 S DAT0=DAT
 D ^%W1ARG
 S DAT=DAT0
 ;
 I $G(%ARG("ACTORDS"))="" S %ARG("ACTORDS")=1
 ;
 I $$DEP!$$SET,DAT'["-",$G(%ARG("DAY1"))<2 D DETRKZ
 I $$DEP,$$DEPRKZ  W $$NBSP^%L1FRM(10) D BACK
 I $G(%ARG("DAY1"))=1 S %ARG("DAY1")=2
 ;
 S (DAT1,DAT2)=DAT
 S (DTP1,DTP2)=$$^%L1DC(DAT,3)
 I DAT["-" D
 .S DAT1=$P(DAT,"-"),DAT2=$P(DAT,"-",2)
 .S DTP1=$$^%L1DC(DAT1,3)
 .S DTP2=$$^%L1DC(DAT2,3)
 ;
 D TEMP,TEMPT,TEMPTOT
 ;
 K @TEMP,@TEMPT,@TEMPTOT
 ;
 I $$DEP S TEMP=$E(TEMP,1,$L(TEMP)-1)_",DEP)"
 S TMPTHN=$$^W4MAIN("TMPTHN")
 K @TMPTHN
 I $$DEP S TMPTHN=$E(TMPTHN,1,$L(TMPTHN)-1)_",DEP)"
 ;
 S TMPTHN1=$$^W4MAIN("TMPTHN1")
 K @TMPTHN1
 I $$DEP S TMPTHN1=$E(TMPTHN1,1,$L(TMPTHN1)-1)_",DEP)"
 ;
 S TMPTHN2=$$^W4MAIN("TMPTHN2")
 K @TMPTHN2
 I $$DEP S TMPTHN2=$E(TMPTHN2,1,$L(TMPTHN2)-1)_",DEP)"
 ;
 S TMPTHN3=$$^W4MAIN("TMPTHN3")
 K @TMPTHN3
 I $$DEP S TMPTHN3=$E(TMPTHN3,1,$L(TMPTHN3)-1)_",DEP)"
 ;
 ;-------------------------------------------------------------------
 ;
 S ^A1("W4THN","MEADSHAA",$G(MESHAA)_"-"_$G(ADSHAA))=""
 S MESHAA=$G(MESHAA),ADSHAA=$G(ADSHAA)
 ;
 I '$$DEPDET D
 .K @TEMP
 .F DT=DTP1:1:DTP2 D
 ..S HZ="" F  S HZ=$O(@$$^W4GL("W4LINKD")@(DT,HZ)) Q:HZ=""  D VWIT4ORD(HZ,1)
 .M @TEMPTOT=@TEMP K @TEMP
 ;
 I '$G(%ARG("DISPATH")) D
 .F DT=DTP1:1:DTP2 D
 ..S HZ="" F  S HZ=$O(@$$^W4GL("W4LINKD")@(DT,HZ)) Q:HZ=""  D VWIT4ORD(HZ)
 ;
 I $G(%ARG("DISPATH")) D
 .N DT S DT=$$^W4DZ
 .S HZ="" F  S HZ=$O(@$$^W4GL("W4LINKD")@(DT,HZ)) Q:HZ=""  D
 ..I $$DLV^W4CLOSE(HZ) Q
 ..I $$^W4HZMH(HZ) Q
 ..N READY S READY=$G(@$$^W4ORD@(HZ,"READY"))
 ..I $$DELIS^W4PRM,READY Q  ; -- 19.03.24
 ..D VWIT4ORD(HZ)
 ;------------------------ SHOW ------------------------------------
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
 ;
 I $G(%ARG("DISPATH")) D PRNBACK
 ;
 I $G(%ARG("DAY1"))<2 D
 .W "<br>",!
 . D SPAN(16) W $$H2U^%L1FRM($G(@$$^W4PL@("ESEK",1))) W "</span>",!
 .W "<br>",!
 ;
 ;
 N PRMDEP S PRMDEP=$G(%ARG("MDEP"))
 ;
 I $$DEP D  I $G(%ARG("LATE")),$G(%ARG("LATEHOUR"))="" Q
 .I '$G(%ARG("DAY1")),'$$DEPRKZ D DEPCHKBOX
 .I $G(%ARG("LATE")),$G(%ARG("LATEHOUR"))="" Q
 .;
 .S DEP="" F  S DEP=$O(@TMPTHN) Q:DEP=""  D
 ..I PRMDEP,","_PRMDEP_","'[(","_DEP_",") Q
 ..D BODY
 ;
 I '$$DEP D BODY
 ;
 I $G(%ARG("DISPATH")) D PRNBACK
 ;
 W "</div>",!
 K @$$^W4MAIN("TMPTHN")
 K @$$^W4MAIN("TMPTHN1")
 K @$$^W4MAIN("TMPTHN2")
 K @$$^W4MAIN("TMPTHN3")
 K @$$^W4MAIN("TEMP")
 Q
 ;
 ;
BODY ;
 I $$DEP,'$$DEPDET,$O(@TEMP@(""))="" Q  ; -- 19/06/25; *** ???
 ;
 I $$DEP,$G(DEP) W "<div id=""deptrh"_DEP_""" dir="""_$$^%W1DIR_""" align=""center"">",!
 W "<hr>",!
 D SPAN
 D HZGTRH(DAT) ; --> TX
 W $$H2U^%L1FRM(TX)
 W "</span>",!
 I $$DEP,$G(DEP) W "</div>",!
 ;
 I $$SET,'$$NSET D  Q
 .N SHEM
 .W "<br>"
 .W "<select id=""SET"" onChange=""ChangeSet()"" >",!
 . W "<option value=""0"">"_$$H2U^%L1FRM("-- hq xga --")_"</option>",!
 . S N="" F  S N=$O(@$$^W4GL("P1SET")@(N)) Q:N=""  D
 . . S SHEM=$G(^(N))
 . . W "<option value="""_N_""">"_N_" "_$$H2U^%L1FRM(SHEM)_"</option>",!
 .W "</select>",!
 ;
BODY1 N DEPCONT
 ;
 I $$DEP,'$$DEPDET,$O(@TEMP@(""))="" Q ; ***
 ;
 I $$DEP D  W "</div>",! D CONC(1) G EBODY
 .S DEPCONT=0
 .W $$SDVIG
 .W "<div id=""dep"_DEP_""" name=""dep"" dir="""_$$^%W1DIR_""" align=""center"" >",!
 .W " <span style=""font-size:"_$$^W3FSZ(14)_";color:brown"">"
 .W $$^%W1DICT("DEPARTMENT")_" : "_DEP_" "_$$H2U^%L1FRM($G(@$$^W4GL("DEP")@(DEP)))
 .W "</span>",!
 .W " <span style=""font-size:"_$$^W3FSZ(9)_";color:grey"">"
 . W "<br>",!
 . W $$^%W1DICT("ISSUEREPTIME",$ZD(ISSUETIME,"DD.MM.YY 24:60"))
 .W " </span>"  
 .W "<hr>",!
 .I '$$DEPDET Q
 .
 .D TBL($G(DEP),$$WDTB,1)
 .N TMZ,HZ,PAR,N,QN,FIRST,HR
 .
 .I $$THNDEPHR D  W "</table>" Q
 ..S TMZ="" F  S TMZ=$O(@TMPTHN2@(TMZ)) Q:TMZ=""  D
 ...S HZ="" F  S HZ=$O(@TMPTHN2@(TMZ,HZ)) Q:HZ=""  I $D(^(HZ))>9 D
 ....S FIRST=1
 ....S N="" F  S N=$O(@TMPTHN2@(TMZ,HZ,N)) Q:N=""  D
 .....N ST S ST=$G(^(N)),PAR=$P(ST,"\"),NAME=$P(ST,"\",2),QN=$P(ST,"\",3),HR=$P(ST,"\",4)
 .....I $$SET,$$NSET,'$D(@$$^W4GL("P1SET")@($$NSET,PAR)) Q 
 .....I FIRST D KOTHZ S FIRST=0,DEPCONT=1
 .....W "<tr><td>"_PAR_"</td><td>"_$$H2U^%L1FRM(NAME)_$$LOAZ(PAR)_"</td><td> "_$$VWQN(QN)_" </td><td>"_$$H2U^%L1FRM(HR)_"</td>"
 .....W "</tr>",!
 .
 .I $$THNDEPARZ D  W "</table>" Q
 ..S FIRST=1 N I,I1
 ..S PAR="" F  S PAR=$O(@TMPTHN3@(PAR)) Q:PAR=""  D  S FIRST=0
 ...N SQN S SQN=0
 ...N OK S OK=0 S HZ="" F I=1:1 S HZ=$O(@TMPTHN3@(PAR,HZ)) Q:HZ=""  D
 ....S QN=$G(^(HZ)) I QN S OK=1 S SQN=SQN+QN
 ...Q:'OK
 ...W "<tr><td width=""10%"">"_PAR_"</td><td width=""25%"">"_$$NAME(PAR,$G(DEP))_"</td>"
 ...W "<td width=""5%"" style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;background-color:yellow""> "
 ... W $$VWQN(SQN)
 ...W "</td>"
 ...S HZ="" F I=1:1 S HZ=$O(@TMPTHN3@(PAR,HZ)) Q:HZ=""  D
 ....S QN=$G(^(HZ))
 ....;;I FIRST D KOTHZ S FIRST=0,DEPCONT=1
 ....W "<td width=""3%"" style=""cursor:pointer"" onClick=""CurrentBorder(this);ShowOrd('"_HZ_"')""> "_$$VWQN(QN)_" </td>"
 ...I $$DEPDET F I1=I+1:1:20 W "<td>&nbsp;</td>"
 ...W "</tr>",!
 .
 .
 .S TMZ="" F  S TMZ=$O(@TMPTHN1@(TMZ)) Q:TMZ=""  D
 ..S HZ="" F  S HZ=$O(@TMPTHN1@(TMZ,HZ)) Q:HZ=""  I $D(^(HZ))>9 D
 ...I $G(MESHAA)?1N.E,$$MIN(TMZ)<$$MIN(MESHAA) Q
 ...I $G(ADSHAA)?1N.E,$$MIN(TMZ)>$$MIN(ADSHAA) Q
 ...S FIRST=1
 ...S N="" F  S N=$O(@TMPTHN1@(TMZ,HZ,N)) Q:N=""  D
 ....I N["%" Q
 ....S QN=$G(^(N))
 ....I $$SET,$$NSET,'$D(@$$^W4GL("P1SET")@($$NSET,N)) Q 
 ....I FIRST D KOTHZ S FIRST=0,DEPCONT=1
 ....S NAME=$$SHEM^W4P(N)
 ....W "<tr><td>"_N_"</td><td>"_$$NAME(N,$G(DEP))_"</td><td> "_$$VWQN(QN)_" </td>"
 ....W "</tr>",!
 .W "</table>",!
 .
 ;
 S NSET=$$NSET
 I $$SET,NSET D:'$G(%ARG("CONC"))  D CONC(1) G EBODY
 .W $$SDVIG
 .W " <span style=""font-size:"_$$^W3FSZ(12)_";color:green"">"
 .W $$^%W1DICT("SET")_" : "_NSET_" "_$$H2U^%L1FRM($G(@$$^W4GL("P1SET")@(NSET)))
 .W "</span>",!
 .W "<hr>",!
 ;
 I $G(%ARG("CONC")) G END
 ;
 D TBL($G(DEP),90)
 S TMZ="" F  S TMZ=$O(@TMPTHN@(TMZ)) Q:TMZ=""  D
 .S LKH="" F  S LKH=$O(@TMPTHN@(TMZ,LKH)) Q:LKH=""  D
 ..S HZ="" F  S HZ=$O(@TMPTHN@(TMZ,LKH,HZ)) Q:HZ=""  D
 ...D HZGLKH(LKH,TMZ,HZ) ; ---- LAK & ZMAN
 ...S N="" F  S N=$O(@TMPTHN@(TMZ,LKH,HZ,N)) Q:N=""  D
 ....S NS="",NS1=0 F  S NS=$O(@TMPTHN@(TMZ,LKH,HZ,N,NS)) Q:NS=""  S NS1=NS D
 .....S ST=$G(^(NS)) Q:ST=""
 .....I NS=1 D  Q
 ......S CDP=$P(ST,"\") I CDP["-"!(CDP["%") Q
 ......W "<tr "_$$^%W1ALIGN_" style=""font-weight:bold"" >" 
 ...... S NMP=$P(ST,"\",3) I NMP="" S NMP=""
 ...... S QNP=$P(ST,"\",5)
 ...... S HRP=$$CLR($P(ST,"\",8))
 ......
 ...... W "<td width=""15%"">"_CDP_"</td>"
 ...... W "<td width=""40%"">"_$$H2U^%L1FRM(NMP)_"</td>"
 ...... W "<td>"_$$VWQN(QNP)_"</td>"
 ...... W "<td>"_$$H2U^%L1FRM(HRP)_"</td>"
 ......W "</tr>",!
 .....
 .....S CDT=$P(ST,"\")
 .....S NMT=$P(ST,"\",2)
 .....S QNT=$P(ST,"\",4)
 .....S HRT=$$CLR($P(ST,"\",5))
 .....
 .....W "<tr>" 
 ..... W "<td>"_$$SDVIG_CDT_"</td>"
 ..... W "<td>"_$$SDVIG_$$H2U^%L1FRM(NMT)_"</td>"
 ..... W "<td>"_$$SDVIG_$$VWQN(QNT)_"</td>"
 ..... W "<td>"_$$SDVIG_$$H2U^%L1FRM(HRT)_"</td>"
 .....W "</tr>",!
 ....
 ....I NS1>1 W "<tr><td colspan=""4"" >&nbsp;</td></tr>",!
 
 W "</table>",!
 ;
 ;------------------ SVODNY DOCH
 W "<hr>",!
 ;
END I '$$DEP D CONC(2)
 K @TEMP,@TEMPT,@TEMPTOT
 Q
 ;
 ;
TEMP S TEMP=$$^W4MAIN("TEMP")
 Q
TEMPT S TEMPT=$$^W4MAIN("TEMPT")
 Q
 ;
TEMPTOT S TEMPTOT=$$^W4MAIN("TEMPTOT")
 Q
 ;
CONC(COL) ;
 D TEMPTOT
 I $$DEP,$G(DEP) D
 .W "<div id=""depcnc"_DEP_""" name=""depcnc"" dir="""_$$^%W1DIR_""" align=""center"" >",!
 I $$DEPDET,'$G(DEPCONT) W:$$DEP&$G(DEP) "</div>",! Q
 ;
 S I=0
 W "<br>",!
 D SPAN
  W $$^%W1DICT("ITEMCONCDEPREP")
 W "</span>",!
 ;
 I $$DEP D
 .N DEP1 S DEP1="" I DEP S DEP1=$G(@$$^W4GL("DEP")@(DEP))
 .W $$SDVIG
 .W " <span style=""font-size:"_$$^W3FSZ(14)_";color:brown"">"
 . W " "_$$^%W1DICT("DEPARTMENT")_" "_DEP_" "_$$H2U^%L1FRM(DEP1)
 .W "</span>",!
 ;
 W "<br><br>",!
CONCB ;
 N TMP S TMP=$$^W4MAIN("TMP") K @TMP
 ;
 N I S N="",I=0 F  S N=$O(@TEMP@(N)) Q:N=""  S I=I+1
 N MAX S MAX=I\2+1
 ;
 N K,AMUD S K=0
 S N="" F  S N=$O(@TEMP@(N)) Q:N=""  D  Q:N=""
 .;;N IND S IND=$J($$DEP^W4P(N),5)_"--"_$$ABCPAR(N)_"-"_$J(N,8)
 .N IND S IND="--"_$$ABCPAR(N)_"-"_$J(N,8)
 .I COL=1 S @TMP@(IND)=$G(@TEMP@(N))
 .I COL=2 D
 ..S @TMP@(IND)=$G(@TEMP@(N)),@TMP@(IND,"N")=N
 ;
 S TMP1=$$^W4MAIN("TMP1") K @TMP1
 ;
 N N,K,K1
 S N="",K=0,K1=0 F  S N=$O(@TMP@(N)) Q:N=""  D
 .S K=K+1,K1=K1+1
 .I K'>MAX M @TMP1@(1,K1)=@TMP@(N) S:K=MAX K1=0 Q
 .M @TMP1@(2,K1)=@TMP@(N)
 ;
 M ^TEMP2=@TEMP
 ;
 I COL=1 D
 .N NN
 .D TBL("cnc"_$G(DEP),$$WDTB,1)
 .S (SVQN,SVQN1,STIM)=0
 .S N="" F  S N=$O(@TMP@(N)) Q:N=""  D  Q:N=""
 ..I N["%" Q
 ..S QN=+$G(^(N)) Q:'QN
 ..S NN=$$NN(N) Q:NN=""
 ..I $$DEP,+$$DEP^W4P(NN)'=DEP,$$PRTDEP(NN)'=DEP Q
 ..I $$SET,$$NSET,'$D(@$$^W4GL("P1SET")@($$NSET,NN)) Q 
 ..S NAME=$$SHEM^W4P(NN)
 ..N QNTOT S QNTOT=$G(@TEMPTOT@(NN))
 ..N VQN S VQN=$$VWQN(QN)
 ..I '$$DEPDET,$G(%ARG("SHAOT"))'?.P S VQN=VQN_" <span style=""color:grey;font-size:"_$$^W3FSZ(10)_""" > ( "_QNTOT_" ) </span>"
 ..W "<tr style=""cursor:pointer"
 .. I $$NODPIT(NN,DEP) W ";background-color:lightgrey"
 .. W """ "
 .. W " onClick=""OrdList('"_NN_"','"_DAT_"','"_MESHAA_"','"_ADSHAA_"','"_$G(%ARG("BIDS"))_"','"_$G(%ARG("LATEHOUR"))_"')"" "
 ..W ">",!
 .. W "<td "_$$LEFT_" width=""20%"">"_NN_"</td>"
 .. ;;W "<td width=""50%"">"_$$NAME(NN,$G(DEP))_"</td>"
 .. W "<td >"_$$NAME(NN,$G(DEP))_"</td>"
 .. W "<td "_$$LEFT_" width=""15%""> "_VQN_" </td>"
 .. I '$$NODPIT(NN,DEP) S SVQN=SVQN+VQN
 .. I '$$NODPIT(NN,DEP),QNTOT,'$$DEPDET S SVQN1=SVQN1+QNTOT
 .. S STIM=STIM+$G(@TEMPT@(NN))
 .. W $$VWTIME(NN)
 ..W "</tr>",!
 .
 .W "<tr style=""background-color:lightyellow"" >"
 . W "<td>&nbsp;</td>"
 . W "<td>&nbsp;</td>"
 . W "<td style=""font-weight:bold"">" W:SVQN1&($G(%ARG("SHAOT"))'?.P) " ("_SVQN1_") " W SVQN W "</td>"
 . I $$THNDEPHR W "<td style=""font-weight:bold"">"_$S(STIM:STIM,1:"&nbsp;")_"</td>"
 .W "</table>",!
 ;
 I COL=2 D
 .D TBL("cnc"_$G(DEP),90,1)
 .S K=0
 .S K="" F  S K=$O(@TMP1@(1,K)) Q:K=""  D
 ..S QN=$G(@TMP1@(1,K)) Q:'QN
 ..N NN S NN=$G(@TMP1@(1,K,"N"))
 ..S NAME=$$SHEM^W4P(NN)
 ..
 ..W "<tr>"
 .. W "<td>"_$$NAME(NN,$G(DEP))_"</td><td "_$$LEFT_"> "_$$VWQN(QN)_" </td>"_$$VWTIME(NN),!
 ..
 .. W "<td style=""background-color:grey"">&nbsp;</td>"
 ..
 .. S QN=$G(@TMP1@(2,K))
 .. S NN=$G(@TMP1@(2,K,"N"))
 .. S NAME=$$SHEM^W4P(NN)
 ..
 .. W "<td width=""3%"" style=""background-color:grey"" >&nbsp;</td>"
 ..
 .. W "<td>"_$$NAME(NN,$G(DEP))_"</td><td "_$$LEFT_"> "_$$VWQN(QN)_" </td>"_$$VWTIME(NN),!
 ..W "</tr>",!
 .
 .W "</table>",!
 ;
 I '$$DEPDET W "<br>",!
 I $$DEPDET D
 .I TMPTHN[",DEP",$O(@TMPTHN)="" Q
 .W "<p style=""page-break-before:always"">",!
 .W "<br><br>",!
 ;
 W "</div>",!
 K @TMP
EBODY Q
 ;
 ;
LEFT(STAM) ;
 Q " dir=""LTR"" "_$$^%W1ALIGN
 ;
NN(N) ;
 Q $$SPA^%L1FRM($P(N,"-",4))
 ;
NS(STAM) ;
 Q $O(@TMPTHN@(TMZ,LKH,HZ,N,99999),-1)+1
 ;
NS2(STAM) ;
 Q $O(@TMPTHN2@(TMZ,HZ,99999),-1)+1
 ;
FNDSLPLAN(HZ)
 N D S D=$$^%L1DC(DAT,3)+1
 N END S END=""
 N J F J=1:1:500 S D=$O(@$$^W4GL("W4SLPLAN")@(D),-1) Q:D=""  D  Q:END
 .I $D(@$$^W4GL("W4SLPLAN")@(D,HZ)) S END=$G(^(HZ))
 Q END
 ;
TMZ(HZ) ;--- KOGDA NACHAT GOTOVIT
 N TM,TMZ
 S TM=$$SHAA^W4HZMST(HZ)
 N IR S IR=$TR($$IR(HZ),"-"," ")
 S SMT=0
 S TMZ=""
 ;
 ;;I $$DELIS^W4PRM D  I TMZ'="" Q TMZ
 .N A S A=$$FNDSLPLAN(HZ)
 .N TIM S TIM=$P(A,"\",4)
 .I TIM?1N.E,TIM'="00:00" D
 ..S TMZ=TIM
 ..;;N NEWSHAA S NEWSHAA=TMZ-1 I NEWSHAA<0 S NEWSHAA=23
 ..;;S TMZ=NEWSHAA_":"_$P(TMZ,":",2)
 ..N NEWSHAA S NEWSHAA=TMZ*60+$P(TMZ,":",2)-30 I NEWSHAA<0 S NEWSHAA=NEWSHAA+(24*60)
 ..S TMZ=NEWSHAA\60_":"_(NEWSHAA#60)
 ..S TMZ=$$TS^%L1TIME(TMZ)
  ;
 N INDIR S INDIR=$$FND(IR)
 I $L(IR),INDIR D
 .N SMMIN S SMMIN=$P($G(@$$^W4GL("P1IR")@(INDIR,1)),"\",2)
 .N TMIN S TMIN=TM*60+$P(TM,":",2)-SMMIN
 .S TM=TMIN\60_":"_(TMIN#60)
 S TMZ=$$J($P(TM,":",1)-SMT)_":"_$P($$J(TM),":",2)
 S TMZ=$$TS^%L1TIME(TMZ)
 Q TMZ
 ;
 ;
J(TM) Q $TR($J(TM,2)," ",0)
 ;
IR(HZ) ;
 N IR S IR=$$IR^W4HZMST(HZ)
 N LK S LK=$$NMB^W4HZMST(HZ)
 I IR?.P,LK S IR=$$IR^W4L(LK)
 Q IR
 ;
HZGTRH(DAT) ;
 I DAT'["-" D  Q
 .S TX="'"_$$^%L1DC(DAT,9)_" "_DAT_" : jix`zl dcear zipkez "
 .I $G(%ARG("LATE")) D
 ..S TX=$G(%ARG("LATEHOUR"))_" dry ixg` mcew meia eribdy  '"_$$^%L1DC(DAT,9)_" "_DAT_" jix`zl zepnfd zniyx "
 .  
 .I $$MIN(MESHAA)!$$MIN(ADSHAA) D
 ..S TX=ADSHAA_" dry cr "_MESHAA_" dryn "_TX
 .I '$$MIN(MESHAA),'$$MIN(ADSHAA),$G(%ARG("DAY")) D
 ..S TX="zeryd lk- "_TX
 ;
 N DAT1,DAT2
 S DAT1=$P(DAT,"-"),DAT2=$P(DAT,"-",2)
 S TX=DAT1_" - "_DAT2_" : dtewzl mihixt z`ved "
 Q
 ;
HZGLKH(LKH,TMZ,HZ) ;
 N LKHNAME,IR
 S LKHNAME=$$LKH^W4L(LKH)
 S IR=$$IR^W4HZMST(HZ)
 ;
 W "<tr><td colspan=""5"">"
  W "<br>"
  W $$H2U^%L1FRM(TMZ_" : dryl oikdl")_$$SDVIG
  W $$H2U^%L1FRM($S($L(IR):IR_" , ",1:"")_LKHNAME_" "_LKH_" : gewll")
  W "&nbsp;&nbsp;&nbsp;"
  W "<span style=""color:darkblue;cursor:pointer"" onClick=""ShowOrd('"_HZ_"')"" >"
   W $$H2U^%L1FRM(HZ_" : dpnfd")
  W "</span>",!
 W "</td></tr>",!
 Q
 ;
TA(IR) ;
 I IR="aia` lz" Q 1
 I IR="aia`-lz" Q 1
 I IR="`z" Q 1
 I IR="`""z" Q 1
 I IR="`''z" Q 1
 Q 0
 ;
SPAN(SZ) ; 
 I '$G(SZ) S SZ=14
 W "<span style=""font-size:"_$$^W3FSZ(SZ)_";text-align:center"">"
 Q 
 ;
SDVIG(STAM) ; 
 Q $$NBSP^%L1FRM(10) 
 ;
TBL(DEP,WD,BORDER) ; 
 W "<table width="""_WD_"%"" style=""font-size:"_$$^W3FSZ(12)_""" "
 I $L($G(DEP)) D
 .I DEP'["cnc" W " id=""tbl"_DEP_""" name=""tbl"" " Q
 .W " id=""tbl"_DEP_""" name=""tblcnc"" " Q
 I $G(BORDER) W "border=""1"" cellspacing=""0"" cellpadding=""1"" "
 W ">",! 
 Q 
 ;
CLR(TX) 
 S TX=$$CLR^W4CLRMN(TX)
 S TX=$$^W4CLRCMN(TX) 
 Q TX 
 ;
DEP(STAM) ; 
 Q $G(%ARG("DEP")) 
 ;
DEPDET(STAM) ; 
 Q $G(%ARG("DEPDET"))&(+$G(%ARG("CONC"))=0)
 ;
DEPRKZ(STAM) ; 
 Q $G(%ARG("DEPRKZ"))
 ;
SET(STAM) ; 
 Q $G(%ARG("SET")) 
 ;
NSET(STAM) ; 
 Q $G(%ARG("NSET")) 
 ;
SMSHAA(SHAA) 
 Q $$SMSHAA^W4SLPLAN(SHAA) 
 ;
SELTIME(TX,ID) ;
 W "<td align=""left"">"_$$^%W1DICT(TX)_"</td>"
 W "<td dir=""LTR"">"
 N I,SEL
 S SEL="<select name=""hr"" id="""_ID_"hr"" >"
 F I=0:1:23 D
 .N NN S NN=$TR($J(I,2)," ",0)
 .S SEL=SEL_"<option value="""_NN_""">"_NN_"</option>"
 S SEL=SEL_"</select>"
 ;
 S SEL=SEL_"<select name=""mn"" id="""_ID_"mn"" >"
 F I=0:1:59 D
 .N NN S NN=$TR($J(I,2)," ",0)
 .S SEL=SEL_"<option value="""_NN_""">"_NN_"</option>"
 S SEL=SEL_"</select>"
 W SEL
 W "</td>"
 Q
 ;
MIN(SHAA) ;
 Q SHAA*60+$P(SHAA,":",2)
 ;
 ;---------------------------- PREP ---------------------------------
 ;
VWIT4ORD(HZ,TOT) ;
 N (JB,%ARG,HZ,DAT,DEP,SHOW,MESHAA,ADSHAA,DAT1,DAT2,DTP1,DTP2,TEMP,TMPTHN,TMPTHN1,TMPTHN2,TMPTHN3,TOT,MHZ)
 D TEMP,TEMPT
 S A=$G(@$$^W4ORD@(HZ)) Q:A=""
 S LKH=$$NMB^W4HZMST(HZ) I '$$^W4MSL(LKH) Q
 I $$^W4PIZUL(HZ) Q
 ;;I $$TSHL^W4HZMST(HZ)<0 Q
 ;;I $D(@$$^W4GL("P1DEL")@(HZ)) Q
 I $$DEL^W4DEL(HZ) Q
 I $$^W4HZMH(HZ),'$G(%ARG("BIDS")) Q
 I '$$^W4HZMH(HZ),'$G(%ARG("ACTORDS")) Q
 N DATCB S DATCB=$$DATCB^W4HZMST(HZ)
 N DTCB S DTCB=$$^%L1DC($P(DATCB,"  "),3)
 ;
 I $G(%ARG("TODAY")),DTCB'=+$H Q
 ;
 S TRH=$$TRH^W4HZMST(HZ)
 N TDT S TDT=$$^%L1DC(TRH,3)
 I TDT<DTP1!(TDT>DTP2) Q
 ;
 S TIMECB=$P($$DATCB^W4HZMST(HZ),"  ",2)
 ;
 S OK=0
 I $G(%ARG("LATE")) D  Q:'OK
 .;;S (MESHAA,ADSHAA)=0
 .S DTT1=$$^%L1DC(TRH,8)
 .I $$DELIS^W4PRM D
 ..I DTCB=(TDT-1)&(DTT1'=1)!(DTCB=(TDT-2)&(DTT1=1)),$$MIN(TIMECB)'<$$MIN($G(%ARG("LATEHOUR"))) S OK=1 Q
 ;
 S TMZ=$$TMZ(HZ)
 I '$G(TOT),$$MIN(MESHAA)!$$MIN(ADSHAA),$$MIN(TMZ)<$$MIN(MESHAA)!($$MIN(TMZ)>$$MIN(ADSHAA)) Q
 I $G(TOT),$$MIN(MESHAA),$$MIN(TMZ)<$$MIN(MESHAA) Q
 ;
 S MHZ(HZ)=""
 S N="",NS=0 F  S N=$O(@$$^W4ORD@(HZ,N)) Q:N=""  I N?1N.E,$G(^(N))'?.P D
 .N ST S ST=$G(^(N)) 
 .S PAR=$P($G(^(N)),"\") Q:PAR=""  Q:$E(PAR)="-"  Q:$E(PAR)=":"
 .I $$^W4CDSRV(PAR) Q
 .I PAR=0 S PAR="0-"_N
 .S DEP=+$$DEP^W4P(PAR)
 .N QN S QN=$P($G(@$$^W4ORD@(HZ,N)),"\",5)
 .S @TEMP@(PAR)=$G(@TEMP@(PAR))+QN
 .Q:$G(TOT)
 .
 .S @TMPTHN1@(TMZ,HZ,PAR)=$G(@TMPTHN1@(TMZ,HZ,PAR))+QN
 .S @TMPTHN@(TMZ,LKH,HZ,N,$$NS)=$G(@$$^W4ORD@(HZ,N)); -- 21/10/26
 .I $$PRTDEP(PAR) D; -- 21/10/26
 ..N DEP S DEP=$$PRTDEP(PAR)
 ..S @TMPTHN@(TMZ,LKH,HZ,N,$$NS)=$G(@$$^W4ORD@(HZ,N))
 .
 .I '$$NODPIT(PAR) D
 ..I $G(@$$^W4GL("W4ITTIME")@(PAR)) D
 ...N TIME S TIME=$G(^(PAR))
 ...;;S ^AA("W4THN",PAR,"TIME")=TIME
 ...;;S ^AA("W4THN",PAR,"QN")=QN
 ...S @TEMPT@(PAR)=$G(@TEMPT@(PAR))+(TIME*QN)
 ...;;S ^AA("W4THN",PAR,"STIME")=@TEMPT@(PAR)
 ..
 ..;;S @TMPTHN@(TMZ,LKH,HZ,N,$$NS)=$G(@$$^W4ORD@(HZ,N))
 ..
 ..;;I $$PRTDEP(PAR) D
 ...N DEP S DEP=$$PRTDEP(PAR)
 ...S @TMPTHN@(TMZ,LKH,HZ,N,$$NS)=$G(@$$^W4ORD@(HZ,N))
 .
 .S PAR1=$P(ST,"\",3)
 .S HR=$P(ST,"\",8)
 .S:PAR="" PAR="0-"_N
 .S @TMPTHN2@(TMZ,HZ,$$NS2)=PAR_"\"_PAR1_"\"_QN_"\"_HR
 .
 .I '$$NODPIT(PAR) D
 ..S @TMPTHN3@(PAR,HZ)=$G(@TMPTHN3@(PAR,HZ))+QN
 ..I $$PRTDEP(PAR) D
 ...N DEP S DEP=$$PRTDEP(PAR)
 ...S @TMPTHN2@(TMZ,HZ,$$NS2)=PAR_"\"_PAR1_"\"_QN_"\"_HR
 ...S @TMPTHN3@(PAR,HZ)=$G(@TMPTHN3@(PAR,HZ))+QN
 .
 .S N1="" F  S N1=$O(@$$^W4ORD@(HZ,N,N1)) Q:N1=""  I N1?1N.E D
 ..S ST=$G(@$$^W4ORD@(HZ,N,N1))
 ..I $$^W4CDSRV(N1) Q
 ..S DEP=+$$DEP^W4P(N1)
 ..S @TMPTHN@(TMZ,LKH,HZ,N,$$NS)=N1_"\"_ST
 ..N QN1 S QN1=$P($G(@$$^W4ORD@(HZ,N,N1)),"\",3)
 ..I $$DELIS^W4PRM,$$SUG^W4P(PAR)=2 S DEP=+$$DEP^W4P(N1)
 ..
 ..I '$$NODPIT(N1) D
 ...S @TEMP@(N1)=$G(@TEMP@(N1))+QN1
 ...S @TMPTHN1@(TMZ,HZ,N1)=$G(@TMPTHN1@(TMZ,HZ,N1))+QN1
 ...I $$PRTDEP(N1) D
 ....N DEP S DEP=$$PRTDEP(N1)
 ....S @TMPTHN@(TMZ,LKH,HZ,N,$$NS)=N1_"\"_ST
 ....S @TMPTHN1@(TMZ,HZ,N1)=$G(@TMPTHN1@(TMZ,HZ,N1))+QN
 ..
 ..N PAR,QN,HR S PAR=N1,PAR1=$P(ST,"\"),QN=$P(ST,"\",3),HR=$P(ST,"\",4)
 ..S @TMPTHN2@(TMZ,HZ,$$NS2)=PAR_"\"_PAR1_"\"_QN_"\"_HR
 ..I '$$NODPIT(PAR) D
 ...S @TMPTHN3@(PAR,HZ)=$G(@TMPTHN3@(PAR,HZ))+QN1
 ...I $$PRTDEP(PAR) D
 ....N DEP S DEP=$$PRTDEP(PAR)
 ....S @TMPTHN2@(TMZ,HZ,$$NS2)=PAR_"\"_PAR1_"\"_QN_"\"_HR
 ....S @TMPTHN3@(PAR,HZ)=$G(@TMPTHN3@(PAR,HZ))+QN1
 Q
 ;
 ;
NODPIT(PAR,DEP) ;
 I $G(PAR)="" Q 1
 I $D(@$$^W4GL("W4NODPIT")@(PAR)) Q 1
 I $G(DEP),$$PRTDEP(PAR),$$PRTDEP(PAR)=DEP Q 1
 Q 0
 ;
RKV(VL,PRM)
 I $G(PRM)="H" S VL=$$H2U^%L1FRM(VL)
 Q "<span style=""font-weight:bold"">"_VL_"</span>"
 ;
KOTHZ ; 
 N COLSP S COLSP=3
 I $$DEPDET,$$THNDEPHR S COLSP=COLSP+1
 ;
 W "<tr><td colspan="""_COLSP_""" align=""center"" style=""background-color:lightgrey"">"
  W "<table dir="""_$$^%W1DIR_""" width=""100%"">",!
  W " <tr>"
   W "<td width=""25%"">"_$$^%W1DICT("TIME")_" "_$$RKV(TMZ)_"</td>"
   W "<td width=""25%"" style=""cursor:pointer"" onClick=""ShowOrd('"_HZ_"')"" >"
    W $$^%W1DICT("ORDER")_" "_$$RKV(HZ)
   W "</td>"
   I '$$DELIS^W4PRM D
   .W "<td>"_$$^%W1DICT("CUSTOMER")_" "_$$RKV($$NMB^W4HZMST(HZ))_" "_$$RKV($$NAME^W4HZMST(HZ),"H")_"</td>"
   I $$THNDEPHR D
   .W "<td>&nbsp;</td>"
  W "</tr>",!
 W "</table>",!
 W "</td></tr>",!
 Q
 ;
WDTB(STAM) ; 
 I $$DEPDET Q $S($$THNDEPARZ:90,1:80) 
 Q 70; 60
 ;
CALCKIND ; 
 W "<td>" 
  W $$^%W1DICT("ACTORDS")
  W "&nbsp;"
  W "<input type=""checkbox"" id=""actords"" "
  I $G(%ARG("ACTORDS"))!($G(%ARG("ACTORDS"))="") W "checked=""checked"" "
  W "onClick=""ShowProgramm()"" >"
 W "</td>" 
 ;
 W "<td>" 
  W $$^%W1DICT("BIDS")
  W "&nbsp;"
  W "<input type=""checkbox"" id=""bids"" "
  I $G(%ARG("BIDS")) W "checked=""checked"" "
  W "onClick=""ShowProgramm()"" >"
 W "</td>" 
 ;
 W "<td>" 
  W $$^%W1DICT("TODAYORDERSONLY")
  W "&nbsp;"
  W "<input type=""checkbox"" id=""today"" "
  I $G(%ARG("TODAY")) W "checked=""checked"" "
  W "onClick=""ShowProgramm()"" >"
 W "</td>" 
 ;
 I '$$DEP D
  .W "<td>" 
  .W $$^%W1DICT("CONCONLY")
  .W "&nbsp;"
  .W "<input type=""checkbox"" id=""conc"" "
  .I $G(%ARG("CONC")) W "checked=""checked"" "
  .W "onClick=""ShowProgramm()"" >"
  .W "</td>" 
 Q 
 ;
 ;
THNDEPHR(STAM) ;
 Q $G(@$$^W4PRM@("THNDEP"))=1 
 ; 
THNDEPARZ(STAM) ;
 Q $G(@$$^W4PRM@("THNDEP"))=2 
 ; 
VWQN(QN) ; 
 I QN'["." Q QN 
 Q $J(QN,3,3) 
 ; 
VWHZMH(STAM) ;
 I $$GETP^%W1PRM("REPNAME")="WORKPROGRAMM" Q 1
 I $$GETP^%W1PRM("REPNAME")="DEPPERIODREPORT" Q 1
 Q 0
 ;
ITTIME(STAM) ;
 Q $D(@$$^W4GL("W4ITTIME"))>9
 ;
VWTIME(PAR) ;
 I '$$ITTIME Q "" 
 I $G(PAR)="" Q ""
 N ST 
 S ST="<td style=""color:darkblue"">"_$G(@TEMPT@(PAR))_" "_$$^%W1DICT("MINUT")_"</td>"
 Q ST 
 ;
STIME(DEP) ;
 D TEMPT
 N STIME S STIME=0
 N N S N="" F  S N=$O(@TEMPT@(N)) Q:N=""  D
 .I $$DEP,$G(DEP)?1N.N,$$DEP^W4P(N)'=DEP,$$PRTDEP(N)'=DEP Q
 .S STIME=STIME+$G(@TEMPT@(N)) 
 Q STIME 
 ;
 ;
ORDLIST(DAT,PAR,MESHAA,ADSHAA,BIDS,LATEHOUR) ;
 N (JB,%ARG,DAT,PAR,MESHAA,ADSHAA,BIDS,LATEHOUR)
 ;;S ^AA("W4THN","MESHAA")=MESHAA
 ;;S ^AA("W4THN","ADSHAA")=ADSHAA
 ;;S ^AA("W4THN","PAR")=PAR
 ;;S ^AA("W4THN","DAT")=DAT
 ;;S ^AA("W4THN","BIDS")=$G(BIDS)
 ;
 S %ARG("BIDS")=+$G(BIDS)
 I $L($G(LATEHOUR)) D
 .S %ARG("LATE")=1
 .S %ARG("LATEHOUR")=LATEHOUR
 ;
 D ^W4IN
 S MEPAR="",ADPAR=99999999
 S MESHAA1="",ADSHAA1=24
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 I DAT["-" S DT1=$$^%L1DC($P(DAT,"-",1),3),DT2=$$^%L1DC($P(DAT,"-",2),3)
 E  S (DT1,DT2)=$$^%L1DC(DAT,3)
 I $G(PAR)="" Q
 ;
 D ^%W1PCVRM K @VRM
 ;
 S HZM=""
 F DT=DT1:1:DT2 D
 .F  S HZM=$O(@$$^W4GL("W4LINKD")@(DT,HZM)) Q:HZM=""  I $D(@$$^W4ORD@(HZM)) D
 ..I $$HZM^W4MSD(HZM) Q
 ..I $$^W4HZMH(HZM),'$G(%ARG("BIDS")) Q
 ..N SHAA S SHAA=$$TMZ(HZM) ;;$$SHAA^W4HZMST(HZM)
 ..I $G(MESHAA),$$MIN(SHAA)<$$MIN(MESHAA) Q
 ..I $G(ADSHAA),$$MIN(SHAA)>$$MIN(ADSHAA) Q
 ..
 ..I $G(%ARG("LATE")) D  Q:'OK
 ...S OK=0
 ...N DATCB S DATCB=$$DATCB^W4HZMST(HZM)
 ...N DTCB S DTCB=$$^%L1DC($P(DATCB,"  "),3)
 ...N TIMECB S TIMECB=$P(DATCB,"  ",2)
 ...N DTT1,TDT S TDT=DT,DTT1=$$^%L1DC(DT,8)
 ...I $$DELIS^W4PRM D
 ....I DTCB=(TDT-1)&(DTT1'=1)!(DTCB=(TDT-2)&(DTT1=1)),$$MIN(TIMECB)'<$$MIN($G(%ARG("LATEHOUR"))) S OK=1
 ..
 ..I $G(%ARG("DISPATH")),$$TM^W4HZMST(HZM) Q
 ..
 ..D CRPAR^W4PRHZ(HZM)
 ..S M1(HZM)=""
 ;
 S SHAA="" F  S SHAA=$O(@VRM@(DT,SHAA)) Q:SHAA=""  D
 .S HZM="" F  S HZM=$O(@VRM@(DT,SHAA,HZM)) Q:HZM=""  D
 ..I $D(@VRM@(DT,SHAA,HZM,PAR)) D
 ...S M(PAR,HZM)=$P($G(^(PAR)),"*")
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_"""> ",!
 W "<p>"
  W "<h3>"
   S PAR1=$$SHEM^W4P(PAR)
   W $$^%W1DICT("ORDERLIST4ITEM")
  W "</h3>"
    W "<span style=""color:brown""><h3>" 
     W PAR_" "_$$H2U^%L1FRM(PAR1)
    W "</h3></span>"
 W "</p>",!
 ;
 W "<table cellpadding=""5"" style=""width:80%;font-size:"_$$^W3FSZ(12)_""" border=""1"" cellspacing=""0"" >",! 
 S HZM="" F  S HZM=$O(M(PAR,HZM)) Q:HZM=""  D 
 .W "<tr style=""cursor:pointer"">",!
 . W "<td id=""td"_HZM_""" onClick=""ShowOrd('"_HZM_"',this)"" align=""center"">"
 .  W HZM_"<span style=""color:grey""> [ "_M(PAR,HZM)_" ]</span>"
 . W "</td>"
 .W "</tr>",!   
 W "</table>",!
 W "<br><br>",!
 D ^W4BTN("CLOSE","Close()","RED")
 W "</div>",! 
 Q 
 ;
 ;
DAY(DAT,SHAOT) ; 
 N (JB,%ARG,DAT,SHAOT) 
 I $G(SHAOT)="",$$DELIS^W4PRM S SHAOT="7,8,10,12,14,15,16"
 ;
 K %ARG("DAY")
 S %ARG("SHAOT")=SHAOT
 S %ARG("DAY1")=1
 ;
 F I=$L(SHAOT,","):-1:1 I $P(SHAOT,",",I)="" S SHAOT=$P(SHAOT,",",1,I-1)
 ;
 S MESHAA=""
 ;;S ^AA("W4THN","SHAOT")=SHAOT
 S SHAOT="0,"_SHAOT_",23"
 ;;S ^AA("W4THN","SHAOT1")=SHAOT
 ;
 F I=1:1:$L(SHAOT,",")-1 D 
 .S MESHAA=$P(SHAOT,",",I)
 .S ADSHAA=$P(SHAOT,",",I+1)
 .S %ARG("ADSHAA")=$TR($J(ADSHAA,2)," ",0)_$S(ADSHAA=23:":59",1:":00")
 .S %ARG("MESHAA")=$TR($J(MESHAA,2)," ",0)_":01"
 .;;S ^AA("W4THN","MEADSHAA",MESHAA_"-"_ADSHAA)=""
 .D W4THN(DAT)
 ;
 S %ARG("MESHAA")="00:00"
 S %ARG("ADSHAA")="00:00"
 D ^W4THN(DAT)
 Q
 ;
 ; 
GETSHAOT ; 
 W "<table dir="""_$$^%W1DIR_""" align=""center"" width=""100%"" >",!
 W "<tr>",!
  W "<td width=""20%"">"
   W $$^%W1DICT("HOURSDIVIDES"),"&nbsp;"
  W "</td>"   
   D
   . N TVAH,TVH,I
   . S TVAH=$G(@$$^W4PRM@("THNSHAOT"))
   . F I=1:1:11 D
   .. S TVH(I)=$P(TVAH,",",I)
   .. W "<td><input type=""text"" size=""1"" id=""shaot"_I_""" value='"_$G(TVH(I))_"' onClick=""this.select()"" /></td>"
  W "</td>",!
  ;
 W "</tr>",! 
 W "</table>",!
 Q
 ;
 ;
DETRKZ ;
 W $$^%W1DICT("SHOWDETAILREP")," "
 W "<input type=""radio"" id=""detail"" name=""depdet"" "
 I $$DEPDET W " checked=""checked"" "
 D
 .I $$DEP=1.7!($$DEP=1.8) W "onChange=""ClickDetail()"" />" Q
 .W "onChange=""ShowDeps()"" />"
 ;
 I $$DEP D
 .W $$NBSP^%L1FRM(10)
 .W $$^%W1DICT("SHOWCONCDEP")," "
 .W "<input type=""radio"" id=""deprkz"" name=""depdet"" "
 .I '$$DEPDET W " checked=""checked"" "
 .D
 .I $$DEP=1.7!($$DEP=1.8) W "onChange=""ClickDepRkz()"" />" Q
 .W "onChange=""ShowDeps()"" />"
 Q
 ;
 ;
DEPCHKBOX ;
 S PRMDEP=$G(%ARG("MDEP"))
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
 W "<table width=""98%"" border=""0"">",!
  W "<tr>",!
  D
  .S TMPTHN=$$^W4MAIN("TMPTHN") K @TMPTHN
  .S TMPTHN=$E(TMPTHN,1,$L(TMPTHN)-1)_",DEP)"
  .N DEP S DEP=""
  .F  S DEP=$O(@$$^W4GL("DEP")@(DEP)) Q:DEP=""  D
  ..N DEP1 S DEP1=$G(@$$^W4GL("DEP")@(DEP))
  ..;;I $$MAAD^W4PRM,$E(DEP1,$L(DEP1)-1,$L(DEP1))=".x" Q; -- 30.07.25 --> COMMENT
  ..S @TMPTHN=DEP1
  ;
  N JJ,KK S JJ=0,KK=0
  N DEP S DEP="" F  S DEP=$O(@TMPTHN) Q:DEP=""  D
  .I KK>18 D  S KK=0
  ..W "</tr>",!,"<tr>",!
  .W "<td>"
  . N DEP1 S DEP1=$$H2U^%L1FRM($G(@$$^W4GL("DEP")@(DEP)))
  . I DEP1?.P S DEP1=$$^%W1DICT("DEPARTMENT")_" "_DEP
  . W "<span style=""font-size:"_$$^W3FSZ(9)_""">"_DEP1_"&nbsp;</span>"
  . W " <input type=""checkbox"" name=""mdep"" id=""mdep"_DEP_""" "
  . W " onClick=""ClickDep('"_DEP_"',this)"" "
  . D
  .. I ","_PRMDEP_","[(","_DEP_",") W " checked=""checked"" " Q
  . W ">"
  .S JJ=JJ+1,KK=KK+1
  .W "</td>" 
  ;  
 W "<td "_$$INV^%W1ALIGN_" >" 
  D ^W4BUTTON("clear","CLEAR","ChkDeps(false)","color:red")
  S JJ=JJ+1
 W "</td>"
 ;
 W "<td>"
  D ^W4BUTTON("all","ALL","ChkDeps(true)","color:green")
  S JJ=JJ+1
 W "</td>"
 ;
 I $$1024^W4WDSCR W "</tr>",!,"<tr>"
 D
 .S WD=$$^W4KF(180)
 .I $$1024^W4WDSCR S WD=WD*.7 
 .W "<td "
 . I '$$1024^W4WDSCR W "width="""_WD_"px"" "
 . I $$1024^W4WDSCR W "colspan="""_(JJ-2)_"""  "
 .W ">"
 .I $G(%ARG("DAY")),$G(%ARG("SHAOT"))?.P D GETSHAOT
 .W "</td>"
 ;
 I $G(%ARG("LATE")) D
 .S WD=$$^W4KF(220)
 .I $$1024^W4WDSCR S WD=WD*.7 
 .W "<td width="""_WD_"px"" dir=""LTR"" >"
 .  N VL S VL=$G(%ARG("LATEHOUR"))
 .  I VL="" S VL=$G(@$$^W4PRM@("LATEHOUR"))
 .  D TIME^%W1DAT("shaot",VL)
 .  W "&nbsp;"
 .  W $$^%W1DICT("LATEHOUR")
 .W "</td>"
 ;
 W "<td>"
   D ^W4BUTTON("show","SHOW","ShowDeps()")
 W "</td>"
 ;
 W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ; 
PRNBACK ; 
 W "<div id=""divbut"" dir="""_$$^%W1DIR_""" align=""center"">",!
 D ^W4BTN("PRINT","Print()","blue")
 W $$NBSP^%L1FRM(10)
 D BACK
 W "</div>",!
 Q
 ;
BACK ;
 D ^W4BTN("BACK","Back()","red")
 Q
 ;
FND(IR) ; 
 I $G(IR)="" Q 0
 S IR=$$SPA^%L1FRM(IR)
 S IR=$TR(IR,"-"," ")
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  D  Q:OK
 .I $TR($G(^(N)),"-"," ")=IR S OK=N
 Q OK 
 ;
ABCPAR(PAR) ; 
 N PAR1 S PAR1=$$SHEM^W4P(PAR)
 S PAR1=$$SPA^%L1FRM(PAR1) 
 S PAR1=$TR(PAR1,"-"," ")
 ;;S PAR1=$$RPL^%L1FRM(PAR1,"ybn","")
 S PAR1=$$INVH^%L1FRM(PAR1)
 S PAR1=PAR1_$J("",10)
 S PAR1=$E(PAR1,1,10)
 S PAR1=PAR1_$J(PAR,1,8)
 Q PAR1 
 ;
NAME(PAR,DEP) ; 
 I $G(PAR)="" Q ""
 N SHEM S SHEM=$$SHEM^W4P(PAR) 
 S SHEM=$$H2U^%L1FRM(SHEM)
 I $$SHEML^W4P(PAR)'?.P S SHEM=SHEM_$$LOAZ(PAR)
 I $D(@$$^W4GL("W4NODPIT")@(PAR)) S SHEM="*** "_SHEM_" ***" 
 I $G(DEP),$$PRTDEP(PAR),$$PRTDEP(PAR)=DEP S SHEM="--- "_SHEM_" ---" 
 Q SHEM 
 ;
PRTDEP(PAR) ; 
 I $G(PAR)="" Q ""
 Q $G(@$$^W4GL("W4PRTDEP")@(PAR))
 ;
LOAZ(PAR) ; 
 N SHEML S SHEML=$$SHEML^W4P(PAR)
 I SHEML?.P Q ""
 Q "<br>"_SHEML
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
