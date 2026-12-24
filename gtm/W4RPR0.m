W4REPAIR ;  [ 07.06.18 11:30 ] [ 16.01.17 05:08 ] [ 20.09.15 11:47 ] 
 ;--- INPUT - OVED,DAT
 N (JB,%ARG,%REM)
 ;
 S OVED=$G(%ARG("OVED"))
 ;
 I '$$GROUP Q:OVED=""
 I '$$GROUP D
 .S OVED=$$DOP^W4NAME(OVED)
 .S OVED1=$$OVED1(OVED)
 ;
 S DAT=$G(%ARG("DAT"))
 ;W "DAT="_DAT,!
 Q:DAT=""
 S DTOV=$$^%L1DC(DAT,3)
 ;
 D KOT
 ;
 D SEARCH^%W1FREPA($$SRCH)
 ;
 D PUT^%W3DEB("W4REPAIR","OVED=OVED & DATOV=DATOV")
 ;
 S K=0
 ;
 I '$$GROUP D SHOWOVED(OVED,OVED1)
 ;
 I $$GROUP D
 .S OVED="" F  S OVED=$O(@$$^W4GL("NAME")@(OVED)) Q:OVED=""  D
 ..S OVED1=$$OVED1(OVED)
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
 ;;W "<span style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_""">"_OVED_" "_$$H2U^%L1FRM($$^W4NAME(OVED))_"</span><br />",!
 W "<span style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("CSRDATE")_" "_DAT_"</span><br />",!
 ;
 W "<br />",!
 W " <table width=""80%"" id=""Tbl"" border=""1"" cellspacing=""0"" cellpadding=""3"">",!
 W "  <tr id=""trid0"">"
 W "   <th width=""5%"">&nbsp;</th>",!
 W "   <th width=""15%"">"_$$^%W1DICT("WORKERNUMBER")_"</th>",!
 W "   <th width=""20%"">"_$$^%W1DICT("WORKERNAME")_"</th>",!
 W "   <th width=""15%"">"_$$^%W1DICT("ENTRANCE")_"</th>",!
 W "   <th width=""15%"">"_$$^%W1DICT("EXIT")_"</th>",!
 W "   <th width=""15%"">"_$$^%W1DICT("WORKTIME")_"</th>",!
 W "   <th width=""15%"">"_$$^%W1DICT("CHANGED")_"</th>",!
 W "  </tr>",!
 Q
 ;
SAVE(PRM) ;
 N OVED,DAT,DATI,DATO,INTM,OUTM,END,WASIN
 D FILE
 D PUT^%W3DEB("W4REPAIR-SAVE","PRM=PRM")
 S DAT=$P(PRM,";",1)
 S DTOV=$$^%L1DC(DAT,3)
 S DAT=$$^%L1DC(DAT,2)
 I DAT'?6N Q -2
 S J=2 D
 .S OVED=$P(PRM,";",J) Q:'OVED
 .N VER S VER=$O(@FILE@(OVED,"OLD",DAT,99999),-1)+1
 .;
 .;
 .N INTM,OUTM
 .N LAST S LAST=0
 .I $O(@FILE@(OVED,DAT))'?6N S LAST=1
 .;
 .S INTM=$P(PRM,";",J+1)
 .S OUTM=$P(PRM,";",J+2)
 .S INTM=INTM*3600+($P(INTM,":",2)*60)
 .S OUTM=OUTM*3600+($P(OUTM,":",2)*60)
 .
 .S DATI=DAT,DATO=DAT
 .I OUTM<INTM,INTM,OUTM S DATO=$$^%L1DC(DTOV+1,2)
 .
 .I INTM S @FILE@(OVED,DATI,INTM)="I" D
 ..S @FILE@(OVED,DATI,INTM,"ARM")=$H
 ..N COD,CIO,DAT,%TIM
 ..S %TIM=$$T^%L1TIME(INTM)
 ..S COD=OVED,CIO="I",DAT=DATI ;;D PC^W4CLKVW
 ..D ^%S2GLSV(FILE_"("""_OVED_""","""_DATI_""")",$$^W4FGIB)
 .
 .I OUTM S @FILE@(OVED,DATO,OUTM)="O" D
 ..S @FILE@(OVED,DATO,OUTM,"ARM")=$H
 ..N COD,CIO,DAT,%TIM
 ..S %TIM=$$T^%L1TIME(OUTM)
 ..S COD=OVED,CIO="O",DAT=DATO ;;D PC^W4CLKVW
 ..D ^%S2GLSV(FILE_"("""_OVED_""","""_DATO_""")",$$^W4FGIB)
 .
 .D TIKCIO^W4DATL(OVED)
 .D ^%S2GLSV(FILE_"("""_OVED_""",""CIO"")",$$^W4FGIB)
 ;
 Q 1
 ;
 ;
SELTIME(PRM,SHK,SHI) ;
 N I,SEL
 S SEL="<select name=""hr"" id=""selhr"_PRM_SHK_""" onChange=""OnChange("_SHK_")"" >"
 F I=0:1:23 D
 .N NN S NN=$TR($J(I,2)," ",0)
 .S SEL=SEL_"<option value="""_NN_""""_$S(+NN=+$$VALHR(PRM,SHI):" selected=""selected""",1:"")_" >"_NN_"</option>"
 S SEL=SEL_"</select>"
 ;
 S SEL=SEL_"<select name=""mn"" id=""selmn"_PRM_SHK_""" onChange=""OnChange("_SHK_")"" >"
 F I=0:5:55 D
 .N NN S NN=$TR($J(I,2)," ",0)
 .S SEL=SEL_"<option value="""_NN_""""_$S(+NN=+$$VALMN(PRM,SHI):" selected=""selected""",1:"")_" >"_NN_"</option>"
 S SEL=SEL_"</select>"
 Q SEL
 ;
VALHR(PRM,SH) ;
 I PRM="IN" Q +$G(IN(SH))
 I PRM="OU" Q +$G(OU(SH))
 Q ""
 ;
VALMN(PRM,SH) ;
 N MN
 S MN=$S(PRM="IN":$G(IN(SH)),1:$G(OU(SH)))
 S MN=$P(MN,":",2)
 S MN=MN\5*5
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
 S END=0,WASIN=0,I=0
 ;
 F DT=DTOV:1:DTOV+1 D
 .S DATOV=$$^%L1DC(DT,2)
 .S N="" F  S N=$O(@FILE@(OVED,DATOV,N)) Q:N=""  D  Q:END
 ..S A=$G(^(N))
 ..S TM=$$T^%L1TIME(N)
 ..I A="I",DT=(DTOV+1) S END=1 Q
 ..I A="I" S I=I+1,IN(I)=TM,IN(I,"DT")=DT S WASIN=N
 ..I A="O",DT=DTOV,N<21000,'WASIN Q
 ..I A="O" D  S OU(I)=TM
 ...S:'I I=1
 ...N I1 F I1=I:1 Q:'$D(OU(I1))
 ...S OU(I1)=TM
 ...I '$D(IN(I1)) S IN(I1)="00:00"
 ...S I=I1
 ;
 D PUT^%W3DEB("W4REPAIR","IN=[IN & OU=[OU")
 ;
 F I=1:1 Q:'$D(IN(I))&'$D(OU(I))  D OVLINE(OVED,I)
 ;
 I I=1,'$D(IN(I))&'$D(OU(I))  D OVLINE(OVED,I)
 Q
 ;
 ;
OVLINE(OVED,I) ;
 S K=K+1 ;
 S OVED1=$$OVED1(OVED)
 W "<tr id=""trid"_K_""" ",!
  I $L($$SRCH),$$^W4NAME(OVED)[$$SRCH W " style=""background-color:yellow"" "
 W ">"
 W " <td align=""center""><span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"""
 W " onClick=""NewLine('"_K_"','"_OVED_"','"_OVED1_"')""> + </span><br />"
 W " <span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""" "
 W "onClick=""DeleteRow('"_K_"')"" > - </span></td>",!
 W " <td id=""oved"_K_""" align=""center"">"_OVED_"</td>"
 W " <td >"_$$H2U^%L1FRM($$^W4NAME(OVED))_"</td>"
 W " <td align=""center"" dir=""LTR"">&nbsp;" W $$SELTIME("IN",K,I) W "&nbsp;</td>",!
 W " <td align=""center"" dir=""LTR"">&nbsp;" W $$SELTIME("OU",K,I) W "&nbsp;</td>",!
 W " <td id=""worktime"_K_""" align=""center"" dir=""LTR"">&nbsp;"
  S HROU=+$$VALHR("OU",I)
  S HRIN=+$$VALHR("IN",I)
  S MNOU=+$$VALMN("OU",I)
  S MNIN=+$$VALMN("IN",I)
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
CLEAROV(DAT,OVED) ;
 N FILE D FILE
 N FILEOLD S FILEOLD=$$^W4GL("FILEOLD")
 N DATOV,DTOV,A,N,VERS,DT,END,WASIN
 S DTOV=$$^%L1DC(DAT,3)
 S END=0,WASIN=0
 ;
 F DT=DTOV:1:DTOV+1 D
 .S DATOV=$$^%L1DC(DT,2)
 .S N="" F  S N=$O(@FILE@(OVED,DATOV,N)) Q:N=""  D  Q:END
 ..S A=$G(^(N))
 ..I A="I",DT=(DTOV+1) S END=1 Q
 ..I A="I",DT=DTOV S WASIN=1
 ..I A="O",DT=DTOV,N,N<21000,'WASIN Q
 ..S VERS=+$H_$TR($J($P($H,",",2),5)," ",0)
 ..M @FILEOLD@(DATOV,VERS,OVED,N)=@FILE@(OVED,DATOV,N)
 ..K @FILE@(OVED,DATOV,N)
 ;
 Q
 ;
SRCH(STAM) ; 
 Q $$INVH^%L1FRM($G(%ARG("SRCH")))
 
 
 
 
 
 
