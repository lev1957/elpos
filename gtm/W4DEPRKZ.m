W4DEPRKZ ; [ 14.10.26 17:57 ] [ 13.10.26 08:17 ] [ 12.10.26 08:45 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$G(JB) W "JB NOT DEFINED !" Q
 ;
 S TMPDEP=$$^W4MAIN("TMPDEP")
 S TMPDEP1=$$^W4MAIN("TMPDEP1")
 D ^%W1ARG
 S DT1=$$^%L1DC(MEDAT,3)
 S DT2=$$^%L1DC(ADDAT,3)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W $$^%W1DICT("HZMH")_"&nbsp;"
  W "<input type=""checkbox"" id=""bid"" onClick=""Show()"" "_$S($G(%ARG("BID")):"checked=""checked"" ",1:"")_" />"
  W "<br>",!
  ;
  W "<table id=""TblDep"" width=""98%"" cellspacing=""0"" cellpadding=""0"" border=""1"">",! 
   W "<tr>",!
    W "<th>"_$$^%W1DICT("DATE")_"</th>"
    S DEP="" F  S DEP=$O(@TMPDEP1@(DEP)) Q:DEP=""  D
    .I '$G(@TMPDEP1@(DEP,"QN")) Q
    .N NMDEP S NMDEP=$G(@$$^W4GL("DEP")@(DEP))
    .I NMDEP="" Q  ;S NMDEP=DEP
    .E  S NMDEP=$$H2U^%L1FRM(NMDEP)
    .W "<th>"_NMDEP_"</th>"
    .I $G(@TMPDEP1@(DEP,"TM")) D
    ..W "<th>"_$$H2U^%L1FRM("dpkd onf")_"</th>"
    ;
    W "<th>"_$$^%W1DICT("QNORDS")_"</th>" 
    W "<th>"_$$^%W1DICT("TAKEAWAYORDERS")_"</th>" 
   W "</tr>",!
   ;
   F DT=DT1:1:DT2 D
   .W "<tr>",!
   .W "<td>"_$ZD(DT,"DD.MM.YY")_"</td>",!
   .S DEP="" F  S DEP=$O(@TMPDEP1@(DEP)) Q:DEP=""  D
   ..N NMDEP S NMDEP=$G(@$$^W4GL("DEP")@(DEP)) Q:NMDEP=""
   ..I '$G(@TMPDEP1@(DEP,"QN")) Q
   ..W "<td "_$$^W4TOUCH_"=""ClickDep('"_DT_"','"_DEP_"')"" style=""cursor:pointer"">"_$G(@TMPDEP@(DT,DEP,"QN"))_"</td>",!
   ..I $G(@TMPDEP1@(DEP,"TM")) D
   ...N TIME,TIME1 S TIME=$G(@TMPDEP@(DT,DEP,"TM"))
   ...N MIN S MIN=TIME#60 I $L(MIN)<2 S MIN=$TR($J(MIN,2)," ",0)
   ...S TIME1=TIME\60_":"_MIN
   ...I 'TIME S (TIME,TIME1)=""
   ...W "<td style=""background-color:#eaeaea"" >"
   ... W "<table width=""100%"" border=""0"">"
   ...  W "<tr>" 
   ...    W "<td style=""width:50%"">"_TIME_"</td>"
   ...    W "<td style=""color:grey;font-size:"_$$^W3FSZ(10)_""">"
   ...      W TIME1
   ...    W "</td>"
   ...  W "</tr>" 
   ... W "</table>"
   ...W "</td>"
   .
   .W "<td>"_$P($G(@TMPDEP@(DT)),"\")_"</td>",! 
   .W "<td>"_$P($G(@TMPDEP@(DT)),"\",2)_"</td>",! 
   .W "</tr>",!
   ;
   ;;D TOT ;  
   W "</table>",!
  W "</div>",! 
  Q 
  ;
  ;
PREP(JB,MEDAT,ADDAT,BID) ;
 N (JB,MEDAT,ADDAT,BID)
 S ^AA("W4DEPRKZ-PREP","BID")=$G(BID)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S TMPDEP=$$^W4MAIN("TMPDEP") K @TMPDEP
 S TMPDEP1=$$^W4MAIN("TMPDEP1") K @TMPDEP1
 S TMPORD=$$^W4TMPORD 
 D ^%W1ARG
 ;
 S DT1=$$^%L1DC(MEDAT,3)
 S DT2=$$^%L1DC(ADDAT,3)
 ;
 S (TAWQ,MSLQ)=0
 F DT=DT1:1:DT2 D  S @TMPDEP@(DT)=MSLQ_"\"_TAWQ S @TMPDEP1=($P($G(@TMPDEP1),"\")+MSLQ)_"\"_($P($G(@TMPDEP1),"\",2)+TAWQ)
 .S (TAWQ,MSLQ)=0
 .S HZ="" F  S HZ=$O(@$$^W4GL("W4LINKD")@(DT,HZ)) Q:HZ=""  D
 ..K @TMPORD
 ..I '$$^W4GETHZ(HZ) Q
 ..
 ..I '$$HZM^W4MSL(HZ) Q
 ..I $$DEL^W4DEL(HZ) Q
 ..I $$^W4PIZUL(HZ) Q
 ..I '$G(BID),$$^W4HZMH(HZ) Q
 ..
 ..S TRH=$$TRH^W4HZMST(HZ)
 ..N TDT S TDT=$$^%L1DC(TRH,3)
 ..I TDT<DT1!(TDT>DT2) Q
 ..
 ..I $$TAKEAWAY^W4HZMST(HZ) S TAWQ=TAWQ+1
 ..S MSLQ=MSLQ+1
 ..
 ..S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N D
 ...S A=$G(^(N))
 ...S CD=$$CDST^W3HZMST(JB,N) Q:'CD
 ...I $$NODPIT^W4THN(CD) Q
 ...S ITTM=$G(@$$^W4GL("W4ITTIME")@(CD))
 ...S DEP=+$$DEP^W4P(CD)
 ...S QN=$$QNSTA^W3HZMST(JB,N)
 ...S ITTM=ITTM*QN
 ...S B=$G(@TMPDEP@(DT,DEP))
 ...S @TMPDEP@(DT,DEP,"QN")=$G(@TMPDEP@(DT,DEP,"QN"))+QN
 ...S @TMPDEP@(DT,DEP,"TM")=$G(@TMPDEP@(DT,DEP,"TM"))+ITTM
 ...S @TMPDEP1@(DEP,"QN")=$G(@TMPDEP1@(DEP,"QN"))+QN
 ...S @TMPDEP1@(DEP,"TM")=$G(@TMPDEP1@(DEP,"TM"))+ITTM
 ;
 S FMT=0,COD="W4DEPRKZ"
 S FL=$$FL^%W1FREPX(COD,FMT)
 S FLCSV=FL_"."_$$FMT^%W1PCEX(FMT)
 ;
 ;;S ^AA("W4DEPRKZ","FLCSV")=FLCSV
 C FLCSV:(DELETE)
 O FLCSV:(WRITE:NEWVERSION)
 U FLCSV
  D WRITECSV
 C FLCSV
 ;
 D PUT^%W1PRM("W4DEPRKZ",1)
 Q
 ;
 ;
FLCSV(PR) ; 
 N COD,DIR,IND
 S COD="W4DEPRKZ"
 S DIR=""
 I $G(PR)="L" S DIR=$$DIRL^%W1PCEX
 I $G(PR)="W" S DIR=$$DIRWEB^%W1PCEX
 S FL=COD_$$^W4MYDVN
 S FLCSV=DIR_FL_".csv"
 Q FLCSV
 ;
 ;
WRITECSV ;
 N HD,DEP,LNG
 S LNG=$$^%W1LNG
 S HD=$$RKV($$TV^%W1DICT(LNG,"DATE"))
 ;
 S DEP="" F  S DEP=$O(@TMPDEP1@(DEP)) Q:DEP=""  D
 .I '$G(@TMPDEP1@(DEP,"QN")) Q
 .N NMDEP S NMDEP=$G(@$$^W4GL("DEP")@(DEP))
 .I NMDEP="" S NMDEP=DEP
 .S HD=HD_$$RKV(NMDEP)
 .I $G(@TMPDEP1@(DEP,"TM")) D
 ..S HD=HD_$$RKV("dpkd onf")
 ;
 S HD=HD_$$RKV($$TV^%W1DICT(LNG,"QNORDS"))
 S HD=HD_$$RKV($$TV^%W1DICT(LNG,"TAKEAWAYORDERS"))
 W HD,!!
 ;
 F DT=DT1:1:DT2 D
 .S ST=$$RKV($ZD(DT,"DD.MM.YY"))
 .S DEP="" F  S DEP=$O(@TMPDEP1@(DEP)) Q:DEP=""  D
 ..S ST=ST_$G(@TMPDEP@(DT,DEP,"QN"))_","
 ..I $G(@TMPDEP1@(DEP,"TM")) S ST=ST_$$RKV($G(@TMPDEP@(DT,DEP,"TM")))
 .
 .S ST=ST_$$RKV($P($G(@TMPDEP@(DT)),"\"))
 .S ST=ST_$$RKV($P($G(@TMPDEP@(DT)),"\",2))
 .W ST,! 
 Q
 ;
TOT ;
 N DEP
 W "<tr style=""background-color:yellow"">",! 
  W "<td>&nbsp;</td>",!
  S DEP="" F  S DEP=$O(@TMPDEP1@(DEP)) Q:DEP=""  D
  .W "<td>"_$G(@TMPDEP1@(DEP,"QN"))_"</td>",!
  .I $G(@TMPDEP1@(DEP,"TM")) W "<td style=""background-color:#eaeaea"" >"_$G(@TMPDEP1@(DEP,"TM"))_"</td>"
  W "<td>"_$P($G(@TMPDEP1),"\")_"</td>",!
  W "<td>"_$P($G(@TMPDEP1),"\",2)_"</td>",!  ;
 W "</tr>",!
 Q
 ; 
 ;
RKV(VL) ;
 Q $$RKV^%W1PCEX(VL)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
