W4COPYZ(PRM) ; [ 22.03.26 13:44 ] [ 04.02.26 13:46 ] [ 13.03.24 16:28 ] 
 N (JB,%ARG,%REM,PRM)
 N DAT,DT,IND,NP,A
 S DAT=$P(PRM,";")
 S IND=$P(PRM,";",2)
 S DT=$$^%L1DC(DAT,3)
 N Z D Z
 I DT="" Q
 I IND D COPYZIND(DT,IND) Q
 ;
 S GL=$$^W4GL("Z")
 S IND="" F  S IND=$O(@GL@(DT,IND)) Q:IND=""  D COPYZIND(DT,IND)
 Q
 ;
 ;
COPYZIND(DT,IND) ;
 I $D(@Z@(DT,IND))<10 D  Q
 .W "<script>",!
 .W " MsgA(""NODATA!"")",!
 .W "</script>",!
 ;
 N ZPR S ZPR=$G(@Z@(DT,IND))
 I ZPR["B" D  Q
 .S %SCRN="W4TOT"
 .I ZPR["L" S %SCRN="W4TOTLKH"
 .M @$$^W4MAIN("TMPREP")=@Z@(DT,IND)
 .D KOTZ^W4DMANY($ZD(DT,"DD.MM.YY"),IND)
 .D ^%W1FREP(%SCRN)
 ;
 S PRZ=0,PRZM=0,PRY=0
 W "<table dir="""_$$^%W1DIR_""">",!
 S NP="" F  S NP=$O(@Z@(DT,IND,NP)) Q:NP=""  D
 .S A=$G(^(NP))
 .N ALG S ALG=$$^%W1ALIGN
 .I A["- Z -" S PRZ=1,PRZM=1,PRY=0
 .I A[" g""ec",A'["zexikn",A'["mei zxibq",A'="zelaw",A'="dxibn" S PRZM=0
 .I A["- Y -" S PRY=1
 .I (A["- X -") S PRY=0
 .I A["- Y -"!(A["- X -") S PRZ=0
 .I A["- Z -"!(A["- Y -")!(A["- X -") S ALG=" align=""center"" "
 .I $G(@$$^W4PRM@("MAAD")),A["uega eaiegy `""k k""dq" Q
 .I $G(%ARG("OPT"))="ZONLY",'PRZ Q
 .I $G(%ARG("OPT"))="ZMANY",'PRZ!'PRZM Q
 .I $G(%ARG("OPT"))="YONLY",'PRY Q
 .S STYLE=" style="""
 .I A["- X -"!(A["- Y -")!(A["- Z -")!(A["g""ec") S STYLE=STYLE_"font-weight:bold"
 .S STYLE=STYLE_""""
 .W "<tr><td "_ALG_" "_STYLE_" >"_$$H2U^%L1FRM(A)_"</td></tr>",!
 .;;W "<tr>" D WTD^W4S1VW(A,2) W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
SELOPT ;
 W "<select id=""selopt"" dir="""_$$^%W1DIR_""" onChange=""Submit()"" >",!
 I '$$SF^W4PRM W " <option value=""ALL"">"_$$^%W1DICT("SHOWALLREPORTS")_"</option>",!
 W " <option value=""ZONLY"">"_$$^%W1DICT("SHOWZONLY")_"</option>",!
 W " <option value=""ZMANY"">"_$$^%W1DICT("SHOWZMANY")_"</option>",!
 W " <option value=""YONLY"">"_$$^%W1DICT("SHOWYONLY")_"</option>",!
 I $$SF^W4PRM W " <option value=""ALL"">"_$$^%W1DICT("SHOWALLREPORTS")_"</option>",!
 W "</select>",!
 Q
 ;
SELDAT ;
 N Z,DT,IND,I D Z
 W "<select id=""DAT"" onChange=""Submit()"" dir="""_$$^%W1DIR_""">",!
 S DT="" F I=1:1:1000 S DT=$O(@Z@(DT),-1) Q:DT=""  D
 .S IND="" F  S IND=$O(@Z@(DT,IND),-1) Q:IND=""  D
 ..S A=$ZD(DT,"DD.MM.YY")_"&nbsp;&nbsp;&nbsp;"_$$H2U^%L1FRM($$^%L1DC(DT,9))_"'&nbsp;&nbsp;&nbsp;"_IND
 ..W " <option value="""_DT_";"_IND_""" "
 ..I $G(%ARG("IND"))=IND W " selected=""selected"" "
 ..W ">" W A
 ..W " </option>",!
 W "</select>",!
 Q
 ;
Z ;
 S Z=$$^W4GL("Z")
 Q
 ;
PRINT(PRM) ;
 D ^W4MDPPC
 N DAT,DT,IND,OPT,NP,A
 S DAT=$P(PRM,";")
 S IND=$P(PRM,";",2)
 S OPT=$P(PRM,";",3)
 S DT=$$^%L1DC(DAT,3)
 N Z D Z
 I DT=""!(IND="") Q
 ;
 S TXT=$G(%MDP("B"))_"!!! wzrd "_$G(%MDP("N")) D S1^W4PCST
 S TXT=$ZD($H,"DD/MM/YY  24:60")_" : dqtcd onf" D S1^W4PCST
 S TXT="" D S1^W4PCST
 ;
 D PRINTZ(DT,IND,OPT)
PRINTE Q
 ;
PRINTZ(DT,IND,OPT)
 S PRZ=0,PRZM=0,PRY=0
 S NP="" F  S NP=$O(@Z@(DT,IND,NP)) Q:NP=""  D
 .S A=$G(^(NP))
 .I A["- Z -" S PRZ=1,PRZM=1
 .I A[" g""ec",A'["zexikn",A'["mei zxibq",A'="zelaw",A'="dxibn" S PRZM=0
 .I A["- Y -"!(A["- X -") S PRZ=0
 .I A["- Z -"!(A["- X -") S PRY=0
 .I OPT="ZONLY",'PRZ Q
 .I OPT="ZMANY",'PRZ!'PRZM Q
 .I OPT="YONLY",'PRY Q
 .S TXT=A D S1^W4PCST
 ;
 D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
PRINTCSR(STAM) ;
 N DAT,DT,IND,Z,PRM
 S PRM=$G(%ARG("DAT"))
 S DAT=$P(PRM,";")
 S IND=$P(PRM,";",2)
 S DT=$$^%L1DC(DAT,3)
 I 'DT!'IND Q 0
 D Z
 I $G(@Z@(DT,IND))["B" Q 0
 I $$^W4LKH,'$$DOCCSR^W4LKHCSR Q 0
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
