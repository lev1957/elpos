W4REPAIR ;  [ 23.08.24 07:54 ] [ 22.07.24 14:34 ] [ 04.02.24 15:29 ] 
 ;--- INPUT - OVED,DAT
 N (JB,%ARG,%REM)
 I '$D(%ARG("MEDAT"))!'$D(%ARG("ADDAT")) W "A RANGE NOT DEFINED !" 
 ;
 S DT1=$$^%L1DC(%ARG("MEDAT"),3)
 S DT2=$$^%L1DC(%ARG("ADDAT"),3)
 ;
 I $G(%ARG("MEDAT")) D PUT^%W1PRM("MEDATRPR",%ARG("MEDAT"))
 S OVED=$G(%ARG("OVED"))
 ;
 I '$$GROUP Q:OVED=""
 I '$$GROUP D
 .S OVED=$$DOP^W4NAME(OVED)
 .S OVED1=$$OVED1(OVED)
 ;
 D KOT
 ;
 D PUT^%W3DEB("W4REPAIR","OVED=OVED & DATOV=DATOV")
 ;
 S K=0
 ;
 I '$$GROUP D SHOWOVED(OVED,OVED1)
 ;
 I $$GROUP D
 .S OVED="" F  S OVED=$O(@$$^W4GL("NAME")@(OVED)) Q:OVED=""  I OVED?5N D
 ..I '$$GET1^W4LEVPR(OVED,"PAIL") Q
 ..S OVED1=$$OVED1(OVED)
 ..I $G(%ARG("SUGOV")),$$SUG^W4LEVSUG(OVED)'=%ARG("SUGOV") Q
 ..D SHOWOVED(OVED,OVED1)
 ;
 W "</table>",!
 ;
 W "</div>",!
 Q
 ;
 ;
KOT ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<table width=""80%"">",!
  W "<tr>"
   W "<td width=""25%"" "_$$^%W1ALIGN_" >"
    I $$GROUP D
    .W "<select id=""sugov"" onChange=""Show()"">",! 
    . W "<option value=""ALL"">"_$$^%W1DICT("CHOICEWORKERKIND")_"</option>",!
    . N N S N="" F  S N=$O(@$$^W4GL("LEVKVZ")@(N)) Q:N=""  D
    . . W "<option value="""_N_""">"_$$H2U^%L1FRM($G(^(N)))_"</option>",!
    .W "</select>",!
   W "</td>"
   ;
   W "<td align=""center"" style=""font-size:"_$$^W3FSZ(14)_""">"
    I $G(%ARG("MEDAT"))'=$G(%ARG("ADDAT")) D
    .W $$^%W1DICT("FROMDATETODATE",$G(%ARG("MEDAT"))_"<>"_$G(%ARG("ADDAT")))
    I $G(%ARG("MEDAT"))=$G(%ARG("ADDAT")) D
    .W $$^%W1DICT("TODATE",$G(%ARG("MEDAT")))
   W "</td>"
   ;
   W "<td width=""25%"">"
    W "&nbsp;"
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "<br />",!
 I $$GROUP D SEARCH^%W1FREPA($$SRCH)
 ;
 W " <table width=""100%"" id=""Tbl"" border=""1"" cellspacing=""0"" cellpadding=""3"">",!
 W "  <tr id=""trid0"">"
 W "   <th width=""5%"">&nbsp;</th>",!
 W "   <th width=""12%"">"_$$^%W1DICT("WORKERNUMBER")_"</th>",!
 W "   <th width=""18%"">"_$$^%W1DICT("WORKERNAME")_"</th>",!
 W "   <th width=""14%"">"_$$^%W1DICT("DATE")_"</th>",!
 W "   <th width=""12%"">"_$$^%W1DICT("ENTRANCE")_"</th>",!
 W "   <th width=""12%"">"_$$^%W1DICT("EXIT")_"</th>",!
 W "   <th width=""12%"">"_$$^%W1DICT("WORKTIME")_"</th>",!
 W "   <th width=""6%"">"_$$^%W1DICT("CHANGED")_"</th>",!
 W "  </tr>",!
 Q
 ;
 ;
SAVE(PRM) ;
 N OVED,DAT,DATI,DATO,INTM,OUTM,END,WASIN
 D FILE
 D PUT^%W3DEB("W4REPAIR-SAVE","PRM=PRM")
 ;
 S DAT=$P(PRM,";",1)
 S DTOV=$$^%L1DC(DAT,3)
 S DAT=$$^%L1DC(DAT,2)
 I DAT'?6N Q -2
 ;
 S J=2 D
 .S OVED=$P(PRM,";",J) Q:'OVED
 .N VER S VER=$O(@FILE@(OVED,"OLD",DAT,99999),-1)+1
 .;
 .N INTM,OUTM
 .N LAST S LAST=0
 .I $O(@FILE@(OVED,DAT))'?6N S LAST=1
 .;
 .S INTM=$P(PRM,";",J+1)
 .S OUTM=$P(PRM,";",J+2)
 .S INTM=INTM*3600+($P(INTM,":",2)*60)
 .S OUTM=OUTM*3600+($P(OUTM,":",2)*60)
 .I 'INTM,'OUTM Q
 .
 .S DATI=DAT,DATO=DAT
 .I OUTM<INTM,INTM,OUTM S DATO=$$^%L1DC(DTOV+1,2)
 .
 .I INTM S @FILE@(OVED,DATI,INTM)="I" D
 ..S @FILE@(OVED,DATI,INTM,"ARM")=$H
 ..N COD,CIO,DAT,%TIM
 ..S %TIM=$$T^%L1TIME(INTM)
 ..S COD=OVED,CIO="I",DAT=DATI ;;D PC^W4CLKVW
 ..D ^%S3GLSV(FILE_"("""_OVED_""","""_DATI_""")",$$^W4FGIB)
 .
 .I OUTM S @FILE@(OVED,DATO,OUTM)="O" D
 ..N WHO S WHO=$P(PRM,";",J+4)
 ..S @FILE@(OVED,DATO,OUTM,"ARM")=$H_"^"_$$INVH^%L1FRM(WHO)_"^"_$$^W4MYDVN
 ..N COD,CIO,DAT,%TIM
 ..S %TIM=$$T^%L1TIME(OUTM)
 ..S COD=OVED,CIO="O",DAT=DATO ;;D PC^W4CLKVW
 ..D ^%S3GLSV(FILE_"("""_OVED_""","""_DATO_""")",$$^W4FGIB)
 .
 .D TIKCIO^W4DATL(OVED)
 .D ^%S3GLSV(FILE_"("""_OVED_""",""CIO"")",$$^W4FGIB)
 ;
 Q 1
 ;
 ;
SELTIME(PRM,DT,SHK,SHI) ;
 N I,SEL
 S SEL="<select name=""hr"" id=""selhr"_PRM_SHK_""" onChange=""OnChange("_SHK_")"" >"
 F I=0:1:23 D
 .N NN S NN=$TR($J(I,2)," ",0)
 .S SEL=SEL_"<option value="""_NN_""""_$S(+NN=+$$VALHR(PRM,DT,SHI):" selected=""selected""",1:"")_" >"_NN_"</option>"
 S SEL=SEL_"</select>"
 ;
 S SEL=SEL_"<select name=""mn"" id=""selmn"_PRM_SHK_""" onChange=""OnChange("_SHK_")"" >"
 F I=0:1:59 D
 .N NN S NN=$TR($J(I,2)," ",0)
 .S SEL=SEL_"<option value="""_NN_""""_$S(+NN=+$$VALMN(PRM,DT,SHI):" selected=""selected""",1:"")_" >"_NN_"</option>"
 S SEL=SEL_"</select>"
 Q SEL
 ;
VALHR(PRM,DT,SH) ;
 I PRM="IN" Q +$G(IN(DT,SH))
 I PRM="OU" Q +$G(OU(DT,SH))
 Q ""
 ;
VALMN(PRM,DT,SH) ;
 N MN
 S MN=$S(PRM="IN":$G(IN(DT,SH)),1:$G(OU(DT,SH)))
 S MN=$P(MN,":",2)
 ;;S MN=MN\5*5
 Q MN
 ;
FILE S FILE=$$^W4GL("FILE")
 Q
 ;
WORKTIME(PRM) ;
 N HROU,MNOU,HRIN,MNIN
 S HRIN=$P(PRM,";")
 S MNIN=$P(PRM,";",2)
 S HROU=$P(PRM,";",3)
 S MNOU=$P(PRM,";",4)
 I 'HRIN,'MNIN Q "&nbsp;"
 I 'HROU,'MNOU Q "&nbsp;"
 N DIF S DIF=HROU*3600+(MNOU*60)-(HRIN*3600)-(MNIN*60)
 I DIF<0 S DIF=DIF+(24*3600)
 Q $$T^%L1TIME(DIF)
 ;
GROUP(STAM) ;
 Q ($G(%ARG("OVED"))="")
 ;
 ;
SHOWOVED(OVED,OVED1) ;
 N IN,OU,DT,END,N,A,TM,I,WASIN D FILE
 S END=0
 ;
 F DT=DT1:1:DT2+1 D  Q:END
 .S I=0,WASIN=0
 .S DATOV=$ZD(DT,"YYMMDD")
 .S N="" F  S N=$O(@FILE@(OVED,DATOV,N)) Q:N=""  D  Q:END
 ..S A=$G(^(N))
 ..S TM=$$T^%L1TIME(N)
 ..I A="I",DT=(DT2+1) S END=1 Q
 ..I A="I" S I=$$NEXTI(DT,"I"),IN(DT,I)=TM S WASIN=N
 ..I A="O",DT=DT1,N<21000,'WASIN Q
 ..S DTOV=DT
 ..I A="O" D  S OU(DTOV,I)=TM
 ...I N<21000 S DTOV=DT-1
 ...N I1 S I1=$$NEXTI(DTOV,"O")
 ...S OU(DTOV,I1)=TM
 ...I '$D(IN(DTOV,I1)) S IN(DTOV,I1)="00:00"
 ...S I=I1
 ;
 D PUT^%W3DEB("W4REPAIR","IN=[IN & OU=[OU")
 ;
 F DT=DT1:1:DT2 D
 .N OK S OK=0
 .F I=1:1:100 I $D(IN(DT,I))!$D(OU(DT,I)) D OVLINE(DT,OVED,I) S OK=1
 .I 'OK D OVLINE(DT,OVED,1)
 Q
 ;
 ;
OVLINE(DT,OVED,I) ;
 S K=K+1 ;
 N DAT S DAT=$ZD(DT,"YYMMDD")
 S OVED1=$$OVED1(OVED)
 W "<tr id=""trid"_K_""" ",!
  I $L($$SRCH),$$^W4NAME(OVED)[$$SRCH W " style=""background-color:yellow"" "
 W ">"
 W " <td align=""center""><span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"""
 W " onClick=""NewLine('"_K_"','"_OVED_"','"_OVED1_"')""> + </span><br />"
 W " <span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""" "
 W "onClick=""DeleteRow('"_K_"')"" > - </span></td>",!
 ;
 W " <td id=""oved"_K_""" align=""center"">"_OVED_"</td>"
 W " <td >"_$$H2U^%L1FRM($$^W4NAME(OVED))_"</td>"
 N DAT1 S DAT1=$$^%L1DC(DAT,1)
 W " <td id=""dat"_K_""" style=""text-align:center"">"_DAT1_" "_$$H2U^%L1FRM($$^%L1DC(DAT1,9))_"</td>"
 W " <td align=""center"" dir=""LTR"">&nbsp;" W $$SELTIME("IN",DT,K,I) W "&nbsp;</td>",!
 W " <td align=""center"" dir=""LTR"">&nbsp;" W $$SELTIME("OU",DT,K,I) W "&nbsp;</td>",!
 W " <td id=""worktime"_K_""" align=""center"" dir=""LTR"">&nbsp;"
  S HROU=+$$VALHR("OU",DT,I)
  S HRIN=+$$VALHR("IN",DT,I)
  S MNOU=+$$VALMN("OU",DT,I)
  S MNIN=+$$VALMN("IN",DT,I)
  W $$WORKTIME(HRIN_";"_MNIN_";"_HROU_";"_MNOU)
 W "&nbsp;</td>",!
 W " <td align=""center"">",!
 W "  <input name=""chn"" id=""chn"_K_""" type=""checkbox"" disabled=""disabled"" />"
 W " </td>",!
 W "</tr>",!
 Q
 ;
OVED1(OVED) ;
 N OVED1
 S OVED1="" I $G(OVED) S OVED1=$$^W4NAME(OVED)
 S OVED1=$$RPL^%L1FRM(OVED1,"'","\'")
 S OVED1=$$H2U^%L1FRM(OVED1)
 Q OVED1
 ;
 ;
CLEAR(PRM)
 N DAT,OV
 S DAT=$P(PRM,";") Q:DAT="" "NOTDATE"
 S OV=$P(PRM,";",2) Q:OV="" "NOTWORKER"
 ;
 D CLEAROV(DAT,OV)
 Q 1
 ;
 ;
CLEAROV(DAT,OVED) ;
 N FILE D FILE
 N FILEOLD S FILEOLD=$$^W4GL("FILEOLD")
 N DATOV,DTOV,DT,A,N,VERS,END,WASIN
 S DTOV=$$^%L1DC(DAT,3)
 S END=0,WASIN=0
 ;
 F DT=DTOV:1:DTOV+1 D
 .S DATOV=$ZD(DT,"YYMMDD")
 .S N="" F  S N=$O(@FILE@(OVED,DATOV,N)) Q:N=""  D  Q:END
 ..S A=$G(^(N))
 ..I A="I",DT=(DTOV+1) S END=1 Q
 ..I A="I",DT=DTOV S WASIN=1
 ..I A="O",DT=DTOV,N,N<21000,'WASIN Q
 ..S VERS=+$H_$TR($J($P($H,",",2),5)," ",0)
 ..M @FILEOLD@(DATOV,VERS,OVED,N)=@FILE@(OVED,DATOV,N)
 ..I N K @FILE@(OVED,DATOV,N)
 ;
 Q
 ;
 ;
SRCH(STAM) ; 
 Q $$INVH^%L1FRM($G(%ARG("SRCH")))
 ;
NEXTI(DT,SUG) ; 
 I SUG="I" Q $O(IN(DT,999),-1)+1 
 Q $O(OU(DT,999),-1)+1 
 ;
MEDATREP(DAT) ; 
 S DAT=$TR(DAT,"/",".")
 S DAT="01."_$P(DAT,".",2,3) 
 Q DAT 
 ; 
ADDATREP(DAT) ; 
 S DAT=$TR(DAT,"/",".")
 S DAT=$$^%L1DC($$LM^%L1DC(DAT),1)
 Q DAT 
 ; 
SNDRSTG(DTOV) 
 S DTOV=$$^%L1DC(DTOV,3) 
 I $$RSTGO^W4PRM D 
 .D OPNJSN^W4RSTGSN(DTOV,"wrk") 
 .D WORK^W4RSTGSN(DTOV) 
 .D SEND^W4RSTGSN(DTOV,"wrk") 
 Q 1 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
