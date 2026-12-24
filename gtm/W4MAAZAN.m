W4MAAZAN(DAT1,DAT2,RKZ) ; [ 23.11.26 14:19 ] [ 17.08.26 14:47 ] [ 08.07.26 13:30 ] 
 N (JB,%ARG,%REM,DAT1,DAT2,RKZ)
 Q:$G(%ARG("SHOW"))=0
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S W4MAAZAN=""
 D PREP^W4Z(DAT1,DAT2) ; --> DT1,DT2
 ;
 D PUT^%W1PRM("MANYREPS",1)
 D REPORT
 ;
 D KILLS
 Q
 ;
 ;
RKV(RKV) ;
 I $G(RKV)="" Q "&nbsp;"
 Q RKV
 ;
 ;
REPORT ;
 ; ------------------------- CREATE REPORT ---------------
 ;--------- ----------  HEADER
 W "<div align=""center"" dir="""_$$^%W1DIR_""" style="""_$$FONTFM^W3CSS_""">",!
  W "<div id=""excel"">",!
   D ^W4ZEX("S222")
   D DIVEXC^W4SVEX("S222")
  W "</div>",!
  ;
  N COD S COD="DEP"_DT2
  S FLCSV=$$FLCSV(COD)
  ;
  D BASICREP
  ;
  S %ARG("NOMNREP")=1
  ;
  I '$$RKZ D PCBREAK
  I $$RKZ W "<br><br>",!
  ;
  I '$$RKZ D
  .D KOT1("INVOICESREPORT")
  .D CREDITREP
  .N REPN S REPN="W4DHB"
  .S %SCRN="W4DHB"
  .S %ARG("NOPCREPSHAP")=1
  .D PC2^W4DMANY
  .D PCBREAK
  ;
  I $$RKZ D
  .D CREDITREP
  ;
  D KOT1("TOTALREPORT",DAT1_"<>"_DAT2)
  D SIKUM
  ;
  I '$$RKZ D PCBREAK
  I $$RKZ W "<br><br>",!
  ;
  I '$$RKZ D
  .D PCBREAK
  .;;D KOT1("GIFTCARDREP",DAT1_"<>"_DAT2)
  .D GFCREP^W4Z("S999")
  .D PCBREAK
  ;
  D EXOP(FLCSV)
  D PUT^%W1PRM("FLCSV",FLCSV)
  D DIVEXC^W4SVEX(COD)
  ;
  D KOT1("DEPREPORT",DAT1_"<>"_DAT2)
  D EX(DAT2_" jix`z cr "_DAT1_" jix`zn zewlgn g""ec ","H")
  D EXTR
  ;
  D DEPREP
  D PCBREAK
  C FLCSV 
  ;
  D NODEPREP
 W "</div>",!
 Q
 ;
 ;
BASICREP ;
 N ST,STP,TIPK,I,N
 D KOT("dtew g""ec")
 D KOT(DAT2_" jix`z cr "_DAT1_" jix`zn")
 W "<br><br>",!
 ;
 D OPTBL
 ;
 S ST=": cx`w htib: `""k k""dq : ihipit :"_$$^W4VT(7)_" : ine`l  : AM.EXP. : qxpiic :  dfie  : hxk`xyi "
 S ST=ST_":   wiy  :"
 S TIPK=$$TIPPS^W4TOT("")
 S ST=ST_" "_TIPK_" :"
 S ST=ST_"  onefn  : dtwd : oeict  :  jix`z :"
 D ST2TH(ST)
 ;
 ;-----------  BODY
 S STP="\\\\\\\\\BZ\B\BZ\BCZ"
 ;
 I '$$RKZ D
 .S N="" F  S N=$O(@$$^W4MAIN("S222")@(N)) Q:N=""  S ST=^(N) D
 ..D ST2TD(ST,STP,$G(@$$^W4MAIN("S222")@(N,"LINKZ")))
 ;
 ;----------- TOTALS
 D
 .N I S ST=$J($G(SZ("GFC")),2,2)_"\"_$J($G(SZ("V")),2,2)_"\"
 .F I=9:-1:1 D
 ..I $$USNO^W4Z(I) Q
 ..S ST=ST_$J($G(SZ("V"_I)),2,2)_"\"
 ;
 S ST=ST_$J($G(SZ("G")),2,2)_"\"_$J($G(SZ("T")),2,2)_"\"
 S ST=ST_$J($G(SZ("F")),2,2)_"\"_$J($G(SZ("H")),2,2)_"\"_$J($G(SZ("A")),2,2)_"\"_$$^%W1DICT("TOTAL")
 ;
 D ST2TOT(ST)
 ;
 W "</table>",!
 Q
 ;
 ;
CREDITREP ;
 S %ARG("DAT1")=DAT1
 S %ARG("DAT2")=DAT2
 S %ARG("NOEXCEL")=0 ;1
 S %ARG("REPN")="W4DHB"
 ;;I $$RKZ Q
 K ^[$$^W3MAIN]TMPSCR(JB)
 M ^[$$^W3MAIN]TMPSCR(JB,"ARG")=%ARG
 D PROG^W4REPSCR(JB)
 Q
 ;
 ;
SIKUM ;
 D OPTBL
  W "<tr>"
   W "<th>"_$$H2U("oeict")_"</th>"
   I $$NOMAM^W4PRM D
   .W "<th>"_$$H2U("n""rn setk oeict")_"</th>"
   .W "<th>"_$$H2U("n""rn xeht oeict")_"</th>"
   W "<th>"_$$H2U("dtwd")_"</th>"
   W "<th>"_$$H2U("qn z-yg")_"</th>"
   I $$NOMAM^W4PRM D
   .W "<th>"_$$H2U("n""rn setk zeipeayg")_"</th>"
   .W "<th>"_$$H2U("n""rn xeht zeipeayg")_"</th>"
   W "<th>"_$$H2U("zexikn k""dq")_"</th>"
   W "<th>"_$$H2U("zegeecn zeqpkd")_"</th>"
   I '$$NOMAM^W4PRM D
   .W "<th>"_$$H2U("n""rn iptl")_"</th>"
   I $$NOMAM^W4PRM D
   .W "<th>"_$$H2U("n""rn zetetk zeqepkd k""dq")
   .W "<th>"_$$H2U("n""rn zexeht zeqpkd k""dq")_"</th>"
   .W "<th>"_$$H2U("n""rn iptl zeqpkd k""dq")_"</th>"
   W "<th>"_$$H2U("n""rn")_"</th>"
  W "</tr>"
  ;
  S TOTREP=$$BG^W4MAIN("TMPREP")_"""TOT"")"
  S PDN=$G(SZ("A"))
  S TOTREP=$G(@TOTREP)
  S TOTINV=$P(TOTREP,"\",4)
  S MAMH=$P(TOTREP,"\",3)
  S MAMAH=$$MAMD^W4L($$^%L1DC(DAT2,3))
  N TOTM S TOTM=$G(SZ("A"))
  ;
  I $G(SZ("CMAM")) D
  .S TOTM=SZ("CMAM")
  ;
  S MAM=TOTM*MAMAH/(100+MAMAH)
  S LMAM=PDN-MAM
  S LMAMH=TOTINV-MAMH
  ;
  W "<tr style=""font-weight:bold;background-color:yellow"">"
   W "<td>"_$$ZPTN(PDN)_"</td>"
   I $$NOMAM^W4PRM D
   .W "<td>"_$$ZPTN(TOTM)_"</td>"
   .W "<td>"_$$ZPTN(PDN-TOTM)_"</td>"
   W "<td>"_$$ZPTN($G(SZ("H")))_"</td>"
   W "<td>"_$$ZPTN(TOTINV)_"</td>"
   ;
   N TOTMH S TOTMH=TOTINV
   I MAMAH S TOTMH=$J(MAMH*(100+MAMAH)/MAMAH,2,2)
   ;
   I $$NOMAM^W4PRM D
   .W "<td>"_$$ZPTN(TOTMH)_"</td>"
   .W "<td>"_$$ZPTN(TOTINV-TOTMH)_"</td>"
   ;
   W "<td>"_$$ZPTN(PDN+$G(SZ("H")))_"</td>"
   W "<td>"_$$ZPTN(PDN+TOTINV)_"</td>"
   ; 
   I $$NOMAM^W4PRM D
   .W "<td>"_$$ZPTN(TOTM+TOTMH)_"</td>"
   .W "<td>"_$$ZPTN(PDN+TOTINV-TOTM-TOTMH)_"</td>"
   ;
   W "<td>"_$$ZPTN(PDN+TOTINV-MAM-MAMH)_"</td>"
   W "<td>"_$$ZPTN(MAM+MAMH)_"</td>"
  W "</tr>"
 W "</table>",!
 Q
 ;
 ;
NODEPREP
  I '$G(%ARG("PRTNODEP")) Q
  N N,K S K=0
  S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  I $$DEP1^W4P(N)="" D
  .I $$^W4CDSRV(N) Q
  .S K=K+1
  .I K=1 D KOTNODEP
  .W "<tr>"
  . W "<td>"_N_"</td>",!
  . W "<td>"_$$RKV($$H2U($$SHEM^W4P(N)))_"</td>",!
  . W "<td>"_$$RKV($$MH^W4P(N))_"</td>",!
  . W "<td>"_$$SUG^W4P(N)_" "_$$H2U($$SUG1^W4P(N))_"</td>",!
  .W "</tr>",!
 W "</table>",!
 Q
 ;
KOTNODEP ;
 D KOT1("NODEPREPORT")
 ;
 D OPTBL
  W "<tr>"
   W "<th>"_$$H2U("hixt cew")_"</th>"
   W "<th>"_$$H2U("hixt my")_"</th>"
   W "<th>"_$$H2U("xign")_"</th>"
   W "<th>"_$$H2U("mihixt zveaw")_"</th>"
  W "</tr>",!
 Q
 ;
OPTBL W "<table class=""rep"" border=""0"" cellspacing=""0"" cellpadding=""3"" width=""96%"" >",!
 Q
 ;
 ;
S2 ;------ Z() --> ^S222
 ; ------- Z() --> SZ()
 ; ------- Z("V...") --> ^S333
 ; ------- Z("MTB",...") --> ^S444, SZ("MTB")
 ;------------------------------------------------------------
 ;------------------------ BASIC REPORT ----------------------
 N N,N2,ST,I,S2
 S SH=SH+1
 I '$$SHOWTIP S Z("T")=""
 S S2=$G(Z("GFC"))_"\"_$S($G(Z("V")):$J($G(Z("V")),2,2),1:"")_"\"
 F I=9:-1:1 D
 .I $$USNO^W4Z(I) Q
 .S S2=S2_$S($G(Z("V"_I)):$J($G(Z("V"_I)),2,2),1:"")_"\"
 ;
 S S2=S2_$G(Z("G"))_"\"_$G(Z("T"))_"\"
 S S2=S2_$G(Z("F"))_"\"_$G(Z("H"))_"\"_$G(Z("A"))_"\"_$$^%L1DC(DAT,1)
 ;
 S @$$^W4MAIN("S222")@(SH)=S2
 I $G(LINKZ) S @$$^W4MAIN("S222")@(SH,"LINKZ")=LINKZ
 ;
 S N2="" F  S N2=$O(Z(N2)) Q:N2=""  S SZ(N2)=$G(SZ(N2))+$G(Z(N2))
 ;
 D PREPGFC^W4Z
 Q
 ;
 ;
ST2TH(ST) ;
 N GL
 W "<tr>" N FLD1
 F J=$L(ST,":")-1:-1:2 D
 .S FLD=$P(ST,":",J)
 .I FLD="" S FLD1="&nbsp;"
 .E  S FLD1=$$H2U(FLD)
 .W "<th "
 .W ">"_FLD1_"</th>"
 W "</tr>",!
 Q
 ;
ST2TD(ST,STP,LINK) ;
 N J,OK,FLD,GL S OK=0
 F J=$L(ST,"\")-1:-1:1 D
 .S FLD=$$SPA^%L1FRM($P(ST,"\",J))
 .I FLD S OK=1
 ;;Q:'OK
 ;
 W "<tr>"
 F J=$L(ST,"\"):-1:1 D
 .S FLD=$$SPA^%L1FRM($P(ST,"\",J))
 .W "<td "
 .W " style="""
 .I $P(STP,"\",J)["B" W "font-weight:bold;"
 .I $P(STP,"\",J)["C" W "text-align:center;"
 .I $P(STP,"\",J)["Z" W "cursor:pointer;"
 .W """"
 .I $P(STP,"\",J)["Z",$G(LINK) D
 ..W " onClick=""ShowZ('"_LINK_"')"" "
 .W ">"_$$SHOW(FLD,"N")_"</td>"
 W "</tr>",!
 Q
 ;
ST2TOT(ST) ;
 N GL
 W "<tr>"
 F J=$L(ST,"\"):-1:1 D
 .S FLD=$$SPA^%L1FRM($P(ST,"\",J))
 .W "<td "
 .W " style=""background-color:yellow;font-weight:bold;border:solid 1px brown"
 .I J=$L(ST,"\") W ";text-align:center"
 .W """ "
 .W ">"_$$SHOW(FLD,"N")_"</td>"
 W "</tr>",!
 Q
 ;
KOT(TXT) ;
 W "<span "
 W " style=""font-size:"_$$^W3FSZ(14)_""""
 W ">"
 I TXT'="",TXT'="&nbsp;" W $$H2U(TXT)
 W "</span>",!
 Q
 ;
KOT1(TXT,PRM) ;
 W "<span "
 W " style=""font-size:"_$$^W3FSZ(14)_""""
 W ">"
 I TXT'="",TXT'="&nbsp;" W $$^%W1DICT(TXT,$G(PRM))
 W "</span>",!
 Q
 ;
SHOW(FLD,PR) ;
 I $$SPA^%L1FRM(FLD)="" Q "&nbsp;"
 I PR="N",$G(FLD),$$NUM(FLD) S FLD=$$ZPT^%L1FRM($J(FLD,2,2))
 I '$$NUM(FLD),FLD'="",FLD'="&nbsp;" Q $$H2U(FLD)
 I FLD<0 Q "<span style=""color:red;text-align:right"" dir=""LTR"" >"_FLD_"</span>"
 Q FLD
 ;
NUM(FLD) ;
 I FLD?."-"1N.N.".".N Q 1
 Q 0
 ;
SHOWTIP(STAM) ;
 N DD S DD="" I $G(DAT) S DD=$$^%L1DC(DAT,4)
 I '$G(DAT),$G(DT1) S DD=DT1
 I '$$TIPNO^W4TIPPD(DD) Q 1
 Q 0
 ;
TIPPD(STAM)
 Q $$^W4TIPPD($$^%L1DC($G(DAT),1))
 ;
KILLS ;
 K @$$^W4MAIN("TMPS111") ; --- TO SHOW
 K @$$^W4MAIN("S222") ; --- NORMAL LINES
 K @$$^W4MAIN("S999") ; --- NORMAL LINES
 K ^[$$^W3MAIN]TMPSCR(JB)
 Q
 ;
PCBREAK ;
 W "<br>",!
 W "<p style=""page-break-before:always"">",!
 W "<br>",!
 Q
 ;
 ;
DEPREP
  N (JB,%ARG,%REM,DT1,DT2,RKZ,COD,FLCSV,COD)
  D PRTSUM(DT1,DT2)
  ;
  D OPTBL
  ;
  K SSMAM
  ;
  I '$$RKZ D
  .D DEPREPBD D EXTR,EXTR
  ;
  I $$RKZ D PREPMAM ; --> SSMAM(DEP)
  ;
  D SIKUMDEP
  ;
  W "</table>",!
  C FLCSV
  ;
 Q
 ;
 ;
PREPMAM ;
 K SSMAM
 S DT="" F  S DT=$O(@$$^W4MAIN("VRM")@(DT)) Q:DT=""  I DT D
 .S DEP="" F  S DEP=$O(@$$^W4MAIN("VRM")@(DT,"DEP",DEP)) Q:DEP=""  I DEP?1N.N D
 .. S HNHP=$$DEPHNHP(DEP,DT)
 .. S QN=$$DEPSQN(DEP,DT)
 .. S SUM=$$DEPSUM(DEP,DT)
 .. S HNH=$$DEPHNH(DEP,DT)
 .. S DMS=$$DEPDMS(DEP,DT)
 .. S TIP=$$DEPTIP(DEP,DT)
 .. S TOT=SUM-HNHP-HNH+DMS
 .. I $$^W4TIPPD(DT) S TOT=TOT+TIP
 .. S AHMAM=$$MAMD^W4L(DT)
 .. I $$NODEPMAM(DEP) S AHMAM=0
 .. S MAM=TOT*AHMAM/(100+AHMAM)
 .. S SSMAM(DEP)=$G(SSMAM(DEP))+MAM
 Q
 ;
DEPSQN(DEP,DT) ;
 N DEPSQN
 N VRM S VRM=$$^W4MAIN("VRM")
 I $G(DT) D  Q DEPSQN
 .S DEPSQN=$G(@VRM@(DT,"DEP",DEP,"Q"))
 ;
 S DEPSQN=$G(@VRM@("DEP",DEP,"Q"))
 Q DEPSQN
 ;
 ;
DEPSUM(DEP,DT,WHAT) ;
 I $G(WHAT)="" S WHAT="DEP"
 N DEPSUM
 N VRM S VRM=$$^W4MAIN("VRM")
 I $G(DT) D  Q DEPSUM
 .S DEPSUM=$G(@VRM@(DT,WHAT,DEP,"S")) ;
 ;
 S DEPSUM=$G(@VRM@(WHAT,DEP,"S")) ;
 Q DEPSUM
 ;
 ;
DEPHNHP(DEP,DT) ;
 N VRM S VRM=$$^W4MAIN("VRM")
 I $G(DT) Q $G(@VRM@(DT,"DEP",DEP,"HP"))
 Q $G(@VRM@("DEP",DEP,"HP"))
 ;
DEPHNH(DEP,DT) ;
 N VRM S VRM=$$^W4MAIN("VRM")
 I $G(DT) Q $G(@VRM@(DT,"DEP",DEP,"HNH"))
 Q $G(@VRM@("DEP",DEP,"HNH"))
 ;
DEPDMS(DEP,DT) ;
 N VRM S VRM=$$^W4MAIN("VRM")
 I $G(DT) Q $G(@VRM@(DT,"DEP",DEP,"DMS"))
 Q $G(@VRM@("DEP",DEP,"DMS"))
 ;
DEPTIP(DEP,DT) ;
 N VRM S VRM=$$^W4MAIN("VRM")
 I $G(DT) Q $G(@VRM@(DT,"DEP",DEP,"TIP"))
 Q $G(@VRM@("DEP",DEP,"TIP"))
 ;
 ;
PRTSUM(DT1,DT2) ;
 N (DT1,DT2,JB,%ARG,%REM,RKZ,DAYS,PRMONTH,WHAT,FLCSV)
 I $G(WHAT)="" S WHAT="DEP"
 K @$$^W4MAIN("VRM")
 ;
 I '$D(%ARG("REPTRH")) D
 .F DT=DT1:1:DT2 D
 ..I $G(DAYS),'$E(DAYS,$$^%L1DC(DT,8)) Q
 ..
 ..S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  D PRTSUMHZ(DT,HZ,WHAT)
 ..D PRTSUMDT(DT,WHAT)
 ;
 I $D(%ARG("REPTRH")) D
 .S HZ="" F  S HZ=$O(@$$^W4MAIN("VIB")@(HZ)) Q:HZ=""  D
 ..S HZM=$$SPA^%L1FRM($E(HZ,10,18)) Q:'$D(@$$^W4ORD@(HZM))
 ..N DAT S DAT=$$TRH^W4HZMST(HZM)
 ..I DAT="" S DAT=$$DATK^W4HZMST(HZM)
 ..S DT=$$^%L1DC(DAT,3)
 ..I $G(DAYS),'$E(DAYS,$$^%L1DC(DT,8)) Q
 ..D PRTSUMHZ(DT,HZM,WHAT)
 .
 .F DT=DT1:1:DT2 D
 ..I $G(DAYS),'$E(DAYS,$$^%L1DC(DT,8)) Q
 ..D PRTSUMDT(DT,WHAT)
 ;
 I $D(PRMONTH) D SETVRMM(WHAT) Q  ;--- REPORT PER MONTH
 Q
 ;
 ;
DEP(PAR) ;
 S PAR=$P(PAR,"-")
 I PAR="" Q 0
 Q +$$DEP^W4P(PAR)
 ;
DEP1(DEP) ;
 N DEP1 S DEP1=$G(@$$^W4GL("DEP")@(DEP))
 I DEP1="" Q "dxcbed `l dwlgn"
 Q DEP1
 ;
 ;
KVZ(PAR) ;
 S PAR=$P(PAR,"-")
 I PAR="" Q 0
 Q +$$SUG^W4P(PAR)
 ;
KVZ1(KVZ) ;
 N KVZ1 S KVZ1=$G(@$$^W4GL("PARSUG")@(KVZ))
 I KVZ1="" Q "dxcbed `l dveaw"
 Q KVZ1
 ;
 ;
SIKUMDEP ;
  I '$$RKZ D
  .W "<tr class=""totdep"">"
  . W "<td colspan=""10"" style=""background-color:#eaeaea;text-align:center;font-size:14pt"">"_$$H2U("zewlgn mekiq")_"</td>",!
  .W "</tr>",!
  ;
  D KOTDEP
  ;
  S (SQN,SSUM,SHNHP,SHNH,SDMS,STIP,STOT,SMAM)=0
  S DR=2
  ;
  S DEP="" F  S DEP=$O(@$$^W4MAIN("VRM")@("DEP",DEP)) Q:DEP=""  I DEP?1N.N D
  .W "<tr "
  . I '$$RKZ W "class=""totdep"" "
  . W " style=""cursor:pointer"" "
  . W " onClick=""ShowDep(this,'"_DEP_"','"_DT1_"','"_DT2_"')"" "
  . W ">"
  .  W "<td>"_DEP_" "
  .  W $$H2U($$DEP1(DEP))_"</td>",!
  .  D EX($$DEP1(DEP),"H")
  .  S HNHP=$$DEPHNHP(DEP)
  .  S QN=$$DEPSQN(DEP)
  .  S SUM=$$DEPSUM(DEP)
  .  ;
  .  S SQN=SQN+QN
  .  S SSUM=SSUM+SUM
  .  S SHNHP=SHNHP+HNHP
  .  W "<td>"_QN_"</td>",!
  .  D EX(QN)
  .  W "<td>"_$J(SUM,DR,DR)_"</td>",!
  .  D EX(SUM,"N")
  .  W "<td>"_$J(HNHP,DR,DR)_"</td>",!
  .  D EX(HNHP,"N")
  .  S HNH=$$DEPHNH(DEP)
  .  S SHNH=SHNH+HNH
  .  W "<td>"_$J(HNH,DR,DR)_"</td>",!
  .  D EX(HNH,"N")
  .  S DMS=$$DEPDMS(DEP)
  .  S SDMS=SDMS+DMS
  .  W "<td>"_$J(DMS,DR,DR)_"</td>",!
  .  D EX(DMS,"N")
  .  S TIP=$$DEPTIP(DEP)
  .  S STIP=STIP+TIP
  .  I '$$TIPNO^W4TIPPD($G(DT2)) D
  ..  W "<td>"_$J(TIP,DR,DR)_"</td>",!
  ..  D EX(TIP,"N")
  .  S TOT=SUM-HNH-HNHP+DMS
  .  I $$^W4TIPPD($G(DT2)) S TOT=TOT+TIP ;,SSUM=SSUM+TIP
  .  S SMAM=SMAM+$G(SSMAM(DEP))
  .  W "<td>"_$J(TOT-$G(SSMAM(DEP)),DR,DR)_"</td>",!
  .  D EX(TOT-$G(SSMAM(DEP)),"N")
  .  W "<td>"_$J($G(SSMAM(DEP)),DR,DR)_"</td>",!
  .  D EX($G(SSMAM(DEP)),"N")
  .  W "<td>"_$J(TOT,DR,DR)_"</td>",!
  .  D EX(TOT,"N")
  .W "</tr>",!
  .D EXTR
  ;
  W "<tr class=""totdep"" style=""font-size:11pt;background-color:yellow"">"
   ;;W "<td>&nbsp;</td>",!
   W "<td>"_$$H2U("k""dq")_"</td>",!
   W "<td>"_SQN_"</td>",!
   W "<td>"_$$ZPT^%L1FRM($J(SSUM,DR,DR))_"</td>",!
   W "<td>"_$J(SHNHP,DR,DR)_"</td>",!
   W "<td>"_$J(SHNH,DR,DR)_"</td>",!
   W "<td>"_$J(SDMS,DR,DR)_"</td>",!
   I '$$TIPNO^W4TIPPD(DT2) D
   .W "<td>"_$J(STIP,DR,DR)_"</td>",!
   S STOT=SSUM-SHNHP-SHNH+SDMS
   I $$^W4TIPPD(DT2) S STOT=STOT+STIP
   S SLMAM=STOT-SMAM
   W "<td>"_$$ZPT^%L1FRM($J(SLMAM,DR,DR))_"</td>",!
   W "<td>"_$$ZPT^%L1FRM($J(SMAM,DR,DR))_"</td>",!
   W "<td>"_$$ZPT^%L1FRM($J(STOT,DR,DR))_"</td>",!
  W "</tr>",!
 Q
 ;
H2U(TXT) ;
 Q $$H2U^%L1FRM(TXT)
 ;
KOTDEP ;
  D W("<tr>")
   I $G(EXONLY)=1,$D(EXONLY("DT")) D EX("jix`z","H")
   D W("<th>"_$$H2U("dwlgn")_"</th>")
   D EX("dwlgn","H")
   ;;W "<th>"_$$H2U("dwlgn my")_"</th>"
   D W("<th>"_$$H2U("zenka xknp")_"</th>")
   D EX("zenka xknp","H")
   D W("<th>"_$$H2U("g""y xknp")_"</th>")
   D EX("g""y xknp","H")
   D W("<th>"_$$H2U("[-] zepnl zegpd")_"</th>")
   D EX("[-] zepnl zegpd","H")
   D W("<th>"_$$H2U("[-] zeillk zegpd")_"</th>")
   D EX("[-] zeillk zegpd","H")
   D W("<th>"_$$H2U("[+] gelyn / zexy inc")_"</th>")
   D EX("[+] gelyn / zexy inc","H")
   I '$$TIPNO^W4TIPPD(DT2) D
   .D W("<th>"_$$H2U($S($$^W4TIPPD(DT2):"[+]",1:"")_" mitih")_"</th>")
   .D EX($S($$^W4TIPPD(DT2):"[+]",1:"")_" mitih","H")
   D W("<th>"_$$H2U("n""rn iptl")_"</th>")
   D EX("n""rn iptl","H")
   D W("<th>"_$$H2U("n""rn")_"</th>")
   D EX("n""rn","H")
   D W("<th>"_$$H2U("zeqpkd k""dq")_"</th>")
   D EX("zeqpkd k""dq","H")
  D W("</tr>")
  I $G(EXONLY)'=-1 D EXTR
 Q
 ;
W(TX) ; 
 I $G(EXONLY)=1 Q
 W TX
 Q
 ;
DEPREPBD ;--- DOH MAHLAKOT LEFI TAARIHIM
 N DT,DMS,HNHP,QN,SUM,TIP,LMAM,MAM,TOT,EXONLY
 S EXONLY=1,EXONLY("DT")="" D KOTDEP K EXONLY
 ;
 S DT="" F  S DT=$O(@$$^W4MAIN("VRM")@(DT)) Q:DT=""  I DT?1N.N D
  .W "<tr>" S (SQN,SSUM,SHNHP,SHNH,SDMS,STIP,STOT,SMAM,SLMAM)=0
  . W "<td colspan=""10"" class=""totdat"">"_$ZD(DT,"DD.MM.YY")_"</td>",!
  .W "</tr>",!
  .
  .S EXONLY=-1 D KOTDEP K EXONLY
  .;
  .S DEP="" F  S DEP=$O(@$$^W4MAIN("VRM")@(DT,"DEP",DEP)) Q:DEP=""  I DEP?1N.N D
  ..W "<tr class=""depnorm"" style=""cursor:pointer"" "
  .. W " onClick=""ShowDep(this,'"_DEP_"','"_DT_"','"_DT_"')"" "
  ..W ">"
  .. W "<td>"_DEP_" "
  .. W $$H2U($$DEP1(DEP))_"</td>",!
  .. D EX($ZD(DT,"DD.MM.YY")),EX($$DEP1(DEP),"H")
  .. S HNHP=$$DEPHNHP(DEP,DT)
  .. S QN=$$DEPSQN(DEP,DT)
  .. S SUM=$$DEPSUM(DEP,DT)
  .. S SQN=SQN+QN
  .. S SSUM=SSUM+SUM
  .. S SHNHP=SHNHP+HNHP
  .. W "<td>"_QN_"</td>",!
  .. D EX(QN)  
  .. W "<td>"_$$ZPTN(SUM)_"</td>",!
  .. D EX(SUM,"N")
  .. W "<td>"_$$ZPTN(HNHP)_"</td>",!
  .. D EX(HNHP,"N")
  .. S HNH=$$DEPHNH(DEP,DT)
  .. S SHNH=SHNH+HNH
  .. W "<td>"_$$ZPTN(HNH)_"</td>",!
  .. D EX(HNH,"N")
  .. S DMS=$$DEPDMS(DEP,DT)
  .. S SDMS=SDMS+DMS
  .. W "<td>"_$$ZPTN(DMS)_"</td>",!
  .. D EX(DMS,"N")
  .. S TIP=$$DEPTIP(DEP,DT)
  .. S STIP=STIP+TIP
  .. I '$$TIPNO^W4TIPPD D
  ... W "<td>"_$$ZPTN(TIP)_"</td>",!
  ... D EX(TIP,"N")
  .. S TOT=SUM-HNHP-HNH+DMS
  .. I $$^W4TIPPD(DT) S TOT=TOT+TIP
  .. S AHMAM=$$MAMD^W4L(DT)
  .. S MAM=TOT*AHMAM/(100+AHMAM)
  .. S SMAM=SMAM+MAM
  .. S SSMAM(DEP)=$G(SSMAM(DEP))+MAM
  .. S LMAM=TOT-MAM
  .. W "<td>"_$$ZPTN(LMAM)_"</td>",!
  .. D EX(LMAM,"N")
  .. W "<td>"_$$ZPTN(MAM)_"</td>",!
  .. D EX(MAM,"N")
  .. W "<td>"_$$ZPTN(TOT)_"</td>",!
  .. D EX(TOT,"N")
  ..W "</tr>",!
  ..D EXTR
  .
  .S EXONLY=-1
  .W "<tr class=""totdep"">"
  . ;;W "<td>&nbsp;</td>"
  . W "<td>"_$$H2U($$^%L1DC(DT,1)_" k""dq")_"</td>",!
  . W "<td>"_SQN_"</td>",!
  . W "<td>"_$$ZPTN(SSUM)_"</td>",!
  . W "<td>"_$$ZPTN(SHNHP)_"</td>",!
  . W "<td>"_$$ZPTN(SHNH)_"</td>",!
  . W "<td>"_$$ZPTN(SDMS)_"</td>",!
  . I '$$TIPNO^W4TIPPD D
  .. W "<td>"_$$ZPTN(STIP)_"</td>",!
  . S STOT=SSUM-SHNHP-SHNH+SDMS
  . I $$^W4TIPPD(DT) S STOT=STOT+STIP
  . S SLMAM=STOT-SMAM
  . W "<td>"_$$ZPTN(SLMAM)_"</td>",!
  . W "<td>"_$$ZPTN(SMAM)_"</td>",!
  . W "<td>"_$$ZPTN(STOT)_"</td>",!
  .W "</tr>",!
  .K EXONLY
  Q
  ;
  ;
RKZ(STAM) ;
 I $G(RKZ)'?1N.N Q $G(%ARG("RKZ"))
 Q RKZ
 ;
PRTSUMHZ(DT,HZ,WHAT) ;
 N (DT,JB,%ARG,%REM,RKZ,PRMONTH,HZ,WHAT,FLCSV)
 I '$G(%ARG("HZMH")) Q:$$^W4HZMH(HZ)
 Q:$$I^W4PIZUL(HZ)
 I $G(WHAT)="" S WHAT="DEP"
 ;
 F I=1:1 Q:'$D(@$$^W4ORD@(HZ,I))  D
 .S ST=$G(^(I))
 .S PAR=$P(ST,"\") Q:PAR=""  Q:$E(PAR)="-"!($E(PAR)=":")
 .S MH=$P(ST,"\",4)
 .S QN=$P(ST,"\",5)
 .S AH=0 N NXTCD S NXTCD=$G(@$$^W4ORD@(HZ,I+1))
 .I $E(NXTCD)="-",NXTCD["%" S AH=+$P(NXTCD,"-",2)
 .S SUM=(MH*QN)*(100-AH)*.01
 .S HNHP=(MH*QN)-SUM
 .X "S DEP=$$"_WHAT_"(PAR)"
 .D SETVRM(DT,DEP,QN,(MH*QN),HNHP,HZ,PAR,WHAT)
 .S TSF="" F  S TSF=$O(@$$^W4ORD@(HZ,I,TSF)) Q:TSF=""  D
 ..S STT=$G(^(TSF))
 ..
 ..I $D(^(TSF))<9 D  Q
 ...X "S DEP=$$"_WHAT_"(TSF)"
 ...S MHT=$P(STT,"\",2)
 ...S QNT=$P(STT,"\",3)
 ...S SUMT=QNT*MHT*(100-AH)*.01
 ...S HNHPT=(QNT*MHT)-SUMT
 ...D SETVRM(DT,DEP,QNT,(QNT*MHT),HNHPT,HZ,TSF,WHAT) ; SUMT
 ..
 ..F II=1:1 Q:'$D(@$$^W4ORD@(HZ,I,TSF,II))  D
 ...S STT2=$G(^(II))
 ...S PAR2=$P(STT2,"\") I PAR2="" S PAR2=$P(STT2,"\",4)
 ...Q:PAR2=""
 ...S MH2=$P(STT2,"\",7)
 ...S QN2=$P(STT2,"\",3)
 ...X "S DEP=$$"_WHAT_"(PAR2)"
 ...S SUMT2=QN2*MH2*(100-AH)*.01
 ...S HNHPT2=(QN2*MH2)-SUMT2
 ...D SETVRM(DT,DEP,QN2,(QN2*MH2),HNHPT2,HZ,PAR2,WHAT) ; SUMT2
 Q
 ;
 ;
PRTSUMDT(DT,WHAT) ;  
 Q:$D(PRMONTH)
 I $G(WHAT)="" S WHAT="DEP"
 ;
 N OK,DEP,HZ,HNHP,SUMQN,SUMHZ,HNH,DMS,TIP,DEPHZ
 S OK=0
 S DEP="" F  S DEP=$O(@$$^W4MAIN("VRM")@(DT,WHAT,DEP)) Q:DEP=""  I DEP?1N.N D
 .I $$DEPSUM(DEP,DT)!$$DEPSQN(DEP,DT) S OK=1
 I 'OK K @$$^W4MAIN("VRM")@(DT)
 ;
 S HZ="" F  S HZ=$O(@$$^W4MAIN("VRM")@(DT,"HZ",HZ)) Q:HZ=""  D
 .S HNHP=$G(@$$^W4MAIN("VRM")@(DT,"HZ",HZ,"HP"))
 .S SUMQN=$G(^("Q"))
 .S SUMHZ=$G(^("S")) Q:'SUMHZ
 .S HNH=$$HNH^W4HZMST(HZ)
 .S DMS=$$DMSH^W4HZMST(HZ)
 .S TIP=$$TIP^W4HZMST(HZ)
 .
 .S DEP="" F  S DEP=$O(@$$^W4MAIN("VRM")@(DT,"HZ",HZ,DEP)) Q:DEP=""  I DEP?1N.N D
 ..S DEPHZ=$G(^(DEP,"S")) Q:'$G(SUMHZ)
 ..S @$$^W4MAIN("VRM")@(DT,WHAT,DEP,"HNH")=$G(@$$^W4MAIN("VRM")@(DT,WHAT,DEP,"HNH"))+(HNH*DEPHZ/SUMHZ)
 ..S @$$^W4MAIN("VRM")@(DT,WHAT,DEP,"DMS")=$G(@$$^W4MAIN("VRM")@(DT,WHAT,DEP,"DMS"))+(DMS*DEPHZ/SUMHZ)
 ..S @$$^W4MAIN("VRM")@(DT,WHAT,DEP,"TIP")=$G(@$$^W4MAIN("VRM")@(DT,WHAT,DEP,"TIP"))+(TIP*DEPHZ/SUMHZ)
 ..
 ..S @$$^W4MAIN("VRM")@(WHAT,DEP,"HNH")=$G(@$$^W4MAIN("VRM")@(WHAT,DEP,"HNH"))+(HNH*DEPHZ/SUMHZ)
 ..S @$$^W4MAIN("VRM")@(WHAT,DEP,"DMS")=$G(@$$^W4MAIN("VRM")@(WHAT,DEP,"DMS"))+(DMS*DEPHZ/SUMHZ)
 ..S @$$^W4MAIN("VRM")@(WHAT,DEP,"TIP")=$G(@$$^W4MAIN("VRM")@(WHAT,DEP,"TIP"))+(TIP*DEPHZ/SUMHZ)
 Q
 ;
 ;
SETVRMM(WHAT) ;
 N DEP,MM,HZ,DEPHZ,HNH,DMS,TIP
 ;
 S DEP="" F  S DEP=$O(@$$^W4MAIN("VRM")@(DEP)) Q:DEP=""  D
 .S MM="" F  S MM=$O(@$$^W4MAIN("VRM")@(DEP,"HZ",MM)) Q:MM=""  D
 ..S HZ="" F  S HZ=$O(@$$^W4MAIN("VRM")@(DEP,"HZ",MM,HZ)) Q:HZ=""  D
 ...S DEPHZ=$G(^(HZ)) Q:'DEPHZ
 ...S HNH=$$HNH^W4HZMST(HZ)
 ...S DMS=$$DMSH^W4HZMST(HZ)
 ...S TIP=$$TIP^W4HZMST(HZ)
 ...S SUMHZ=$$TSHL^W4HZMST(HZ)+HNH-DMS
 ...Q:'SUMHZ
 ...
 ...S @$$^W4MAIN("VRM")@(DEP,WHAT,MM,"HNH")=$G(@$$^W4MAIN("VRM")@(DEP,WHAT,MM,"HNH"))+(HNH*DEPHZ/SUMHZ)
 ...S @$$^W4MAIN("VRM")@(DEP,WHAT,MM,"DMS")=$G(@$$^W4MAIN("VRM")@(DEP,WHAT,MM,"DMS"))+(DMS*DEPHZ/SUMHZ)
 ...S @$$^W4MAIN("VRM")@(DEP,WHAT,MM,"TIP")=$G(@$$^W4MAIN("VRM")@(DEP,WHAT,MM,"TIP"))+(TIP*DEPHZ/SUMHZ)
 Q
 ;
 ;
SETVRM(DT,DEP,QN,SUM,HNHP,HZ,PRT,WHAT) ;
 S:$G(DEP)="" DEP=0
 N DT1 S DT1=DT
 ;
 I $D(PRMONTH) D  Q
 .S DT1=$ZD(DT,"MM")
 .S @$$^W4MAIN("VRM")@(DEP,WHAT,DT1,"S")=$G(@$$^W4MAIN("VRM")@(DEP,WHAT,DT1,"S"))+SUM
 .S @$$^W4MAIN("VRM")@(DEP,WHAT,DT1,"HP")=$G(@$$^W4MAIN("VRM")@(DEP,WHAT,DT1,"HP"))+HNHP
 .S @$$^W4MAIN("VRM")@(DEP,"HZ",DT1,HZ)=$G(@$$^W4MAIN("VRM")@(DEP,"HZ",DT1,HZ))+SUM-HNHP
 ; 
 S @$$^W4MAIN("VRM")@(DT1,WHAT,DEP,"Q")=$G(@$$^W4MAIN("VRM")@(DT1,WHAT,DEP,"Q"))+QN
 S @$$^W4MAIN("VRM")@(DT1,WHAT,DEP,"S")=$G(@$$^W4MAIN("VRM")@(DT1,WHAT,DEP,"S"))+SUM
 S @$$^W4MAIN("VRM")@(DT1,WHAT,DEP,"HP")=$G(@$$^W4MAIN("VRM")@(DT1,WHAT,DEP,"HP"))+HNHP
 ;;S ^AA1("W4MAAZAN",DT1,DEP,PRT,HZ)=$G(^AA1("W4MAAZAN",DT1,DEP,PRT,HZ))+QN
 ;;S ^AA1("W4MAAZAN",DT1,DEP)=$G(^AA("W4MAAZAN",DT1,DEP))+QN
 ;
 N A S A=$G(@$$^W4MAIN("VRM")@(DT1,WHAT,DEP,"PRT",PRT,HZ))
 S @$$^W4MAIN("VRM")@(DT1,WHAT,DEP,"PRT",PRT,HZ)=$P(A,"\")+QN_"\"_($P(A,"\",2)+SUM-HNHP)
 N A1 S A1=$G(@$$^W4MAIN("VRM")@(DT1,WHAT,DEP,"PRT",PRT))
 S @$$^W4MAIN("VRM")@(DT1,WHAT,DEP,"PRT",PRT)=$P(A1,"\")+QN_"\"_($P(A1,"\",2)+SUM-HNHP)
 ;
 S @$$^W4MAIN("VRM")@(WHAT,DEP,"Q")=$G(@$$^W4MAIN("VRM")@(WHAT,DEP,"Q"))+QN
 ;;S ^AA("W4MAAZAN",DEP,PRT,HZ)=$G(^AA("W4MAAZAN",DEP,PRT,HZ))+QN
 ;;S ^AA("W4MAAZAN",DEP)=$G(^AA("W4MAAZAN",DEP))+QN
 S @$$^W4MAIN("VRM")@(WHAT,DEP,"S")=$G(@$$^W4MAIN("VRM")@(WHAT,DEP,"S"))+SUM
 S @$$^W4MAIN("VRM")@(WHAT,DEP,"HP")=$G(@$$^W4MAIN("VRM")@(WHAT,DEP,"HP"))+HNHP
 ;
 S @$$^W4MAIN("VRM")@(DT1,"HZ",HZ,"Q")=$G(@$$^W4MAIN("VRM")@(DT1,"HZ",HZ,"Q"))+QN
 S @$$^W4MAIN("VRM")@(DT1,"HZ",HZ,"S")=$G(@$$^W4MAIN("VRM")@(DT1,"HZ",HZ,"S"))+SUM
 S @$$^W4MAIN("VRM")@(DT1,"HZ",HZ,"HP")=$G(@$$^W4MAIN("VRM")@(DT1,"HZ",HZ,"HP"))+HNHP
 S @$$^W4MAIN("VRM")@(DT1,"HZ",HZ,DEP,"Q")=$G(@$$^W4MAIN("VRM")@(DT1,"HZ",HZ,DEP,"Q"))+QN
 S @$$^W4MAIN("VRM")@(DT1,"HZ",HZ,DEP,"S")=$G(@$$^W4MAIN("VRM")@(DT1,"HZ",HZ,DEP,"S"))+SUM
 S @$$^W4MAIN("VRM")@(DT1,"HZ",HZ,DEP,"HP")=$G(@$$^W4MAIN("VRM")@(DT1,"HZ",HZ,DEP,"HP"))+HNHP
 ;
 Q
 ;
 ;
ZPTN(RKV) ; 
 Q $$ZPTN^%L1FRM(RKV)
 ;
FLCSV(COD) ;
 N FL,FLCSV,FMT S FMT=0
 S FL=$$FL^%W1FREPX(COD,FMT)
 S FLCSV=FL_"."_$$FMT^%W1PCEX(FMT)
 Q FLCSV
 ;
EXOP(FLCSV) ; --> FLCSV
 D OPEN^%W1FREPX(FLCSV)
 Q
 ;
EX(VL,RG) 
 I $G(EXONLY)=-1 Q
 I '$D(TS0)!'$D(TS1) D ^%L1TS
 ;
 I '$D(FLCSV) D  Q:$G(FLCSV)=""
 .I $G(COD)="" Q
 .S FLCSV=$$FLCSV(COD)
 ;
 I $G(RG)="N" S VL=$J(VL,2,2)
 N DLM S DLM=","
 S VL=$$SPA^%L1FRM(VL)
 I VL?2N1"."2N1"."2N!(VL?2N1"."2N1"."4N) S VL=$TR(VL,".","/")
 ;
 I $G(RG)="H" S VL=$$^%W1D2U(VL)
 I VL?9N.N S VL="'"_VL_"'"
 I $L($TR(VL," ",""))<6,$TR(VL," ","")?1N.N1"-"1N.N S VL="'"_VL_"'"
 ;
 U FLCSV W """"_VL_""""_DLM
 U 0 Q 
 ;
EXTR I '$D(FLCSV) D  Q:$G(FLCSV)=""
 .I $G(COD)="" Q
 .S FLCSV=$$FLCSV(COD)
 U FLCSV W ! U 0
 Q
 ;
NODEPMAM(DEP) 
 I $P($G(@$$^W4GL("DEP")@(DEP,1)),"\")=0 Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 







