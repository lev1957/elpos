W4MRKG ; [ 01.01.24 12:42 ] [ 09.06.22 07:45 ] [ 23.04.21 15:06 ] 
 N (JB,%ARG,%REM)
 I $G(%ARG("MEDAT"))="" Q
 N $ZT S $ZT="S $ZGBLDIR=$$^W3MAIN ZG "_$ZL_":SVER^%L1X"
 S UCI=$$^W4GFUCI Q:UCI=""
 S $ZGBLDIR=UCI
 ;
 D ^W4GFILTR
 ;
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$G(%ARG("ADDAT"))
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 I 'MEDT,'ADDT Q
 ;
 S SP="&nbsp;&nbsp;"
 S RKZ=$G(%ARG("RKZ"))
 ;
 D FRMRKZ(MEDT,ADDT,RKZ)
 ;
 D MMRKZ($G(%ARG("MRKZ")))
 S VRMEX=$$^W4MAIN("VRMEX")
 K @VRMEX
 ;
 S GLREP=$$GLREP
 W "<div align=""right"" dir="""_$$^%W1DIR_""">",!
  D PROT(MEDAT,ADDAT)
 W "</div>",!
 W "<br>",!
 ;
 S SH=0
 W "<div align=""right"" dir="""_$$^%W1DIR_""">",!
  D DIVEXC($$GLOB)
  S SH=SH+1,COL=0 D W("") S COL=1
  W "<span><b>" D W($$^%W1DICT("MEDAT")_" "_MEDAT_" "_$$^%W1DICT("ADDAT")_" "_ADDAT)
  I RKZ D W(" ( "_$$^%W1DICT("CONCENTRATEDPERDATE")_" )")
  W "</b></span>",!
  W "<br><br>",!
  W "<table dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""3"" >",!
   W "<tr>"
    S COL=0,SH=SH+1
    I 'RKZ D
    .W "<th>"
    . D W($$^%W1DICT("DATE"))
    .W "</th>"
    ;
    W "<th>"
     D W($$^%W1DICT("SNIF"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("TOTINCLUDETIPS"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("TOTWITHOUTTIPS"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("TOTRESTMORNING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("TOTRESTEVENING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("TOTREST"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("GUESTSMORNING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("GUESTSEVENING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("GUESTSTOTAL"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("AVMSDMORNING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("AVMSDEVENING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("AVRGREST"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("TOTDLVRY"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("DLVRYMORNING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("DLVRYEVENING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("TOTDLVRYWITHOUTTIPS"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("QNDLVRYMORNING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("QNDLVRYEVENING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("QNDLVRY"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("AVMSLMORNING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("AVMSLEVENING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("AVRGDLVRY"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("TOTTAWMORNING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("TOTTAWEVENING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("TOTTAW"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("AVRGTAWMORNING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("AVRGTAWEVENING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("AVRGTAW"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("QNTAMORNING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("QNTAEVENING"))
    W "</th>"
    W "<th>"
     D W($$^%W1DICT("QNTA"))
    W "</th>"
   W "</tr>"
   ;
  S SH0=SH K TOT
  I 'RKZ D
  .F DT=MEDT:1:ADDT I $$IFDAY(DT) D LINE(DT)
  ;
  I RKZ D
  .D LINE("RKZ")
  ;
  I 'RKZ D PCLINE("TOTALL","TOT")
  ;
  W "</table>",!
 W "</div>",!
 ;
 D ^W4MRKEX($$GLOB)
 ;
 ;K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRMEX")
 K @$$^W4MAIN("VRMPROT")
 ;
END S $ZGBLDIR=$$^W3MAIN
 Q
 ;
 ;
LINE(DT) ;
 I '$G(%ARG("SIK")) S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D PCLINE(DT,N)
 D PCLINE(DT,"TOT")
 Q
 ;
 ;
PCLINE(DT,N) ;
 N STR
 ;S STR="SUMALLT,SUMALL,SUMMSD,SUMMSD-1,SUMMSD-2,"
 ;S STR=STR_"SSOAD,SSOAD-1,SSOAD-2,AVMSD,AVMSD-1,AVMSD-2,"
 ;S STR=STR_"SUMMSLT,SUMMSL,SUMMSL-1,SUMMSL-2,KAMMSL,KAMMSL-1,KAMMSL-2,AVMSL,AVMSL-1,AVMSL-2,"
 ;S STR=STR_"SUMDLP,SUMDLP-1,SUMDLP-2,AVDLP,AVDLP-1,AVDLP-2,KAMDLP,KAMDLP-1,KAMDLP-2"
 ;
 S STR="SUMALLT,SUMALL,SUMMSD-1,SUMMSD-2,SUMMSD,"
 S STR=STR_"SSOAD-1,SSOAD-2,SSOAD,AVMSD-1,AVMSD-2,AVMSD,"
 S STR=STR_"SUMMSLT,SUMMSL-1,SUMMSL-2,SUMMSL,KAMMSL-1,KAMMSL-2,KAMMSL,AVMSL-1,AVMSL-2,AVMSL,"
 S STR=STR_"SUMDLP-1,SUMDLP-2,SUMDLP,AVDLP-1,AVDLP-2,AVDLP,KAMDLP-1,KAMDLP-2,KAMDLP"
 ;
 W "<tr "
 D
 .I DT="TOTALL" W " style=""background-color:yellow"" " Q
 .I N="TOT" W " style=""background-color:#E5FFEE"" "
 W ">"
  S COL=0,SH=SH+1
  I DT D WDAT(DT)
  ;
  I DT="TOTALL" D
  . W "<td>"
  .  W "&nbsp;"
  . W "</td>"
  ;
  W "<td>"
   D
   .I N'["TOT" D W(N_" "_$$H2U^%L1FRM(MMRKZ(N))) Q
   .I DT="TOTALL" D W($$^%W1DICT("TOTALL")) Q
   .D W($$^%W1DICT("TOTAL"))
  W "</td>"
 I DT'="TOTALL" D
 .F JJ=1:1:$L(STR,",") S PKIND=$P(STR,",",JJ) D
 .. S IND=0 I PKIND["-" S IND=$P(PKIND,"-",2),PKIND=$P(PKIND,"-")
 .. W "<td>"
 ..  N SUM S SUM=$$J($$SUM(PKIND,N,DT,IND),PKIND)
 ..  D W(SUM)
 ..  I N="TOT" D
 ..  .S TOT(PKIND,IND)=$G(TOT(PKIND,IND))+SUM
 .. W "</td>"
 .W "</tr>"
 ;
 I DT="TOTALL" D
 .N A
 .F JJ=1:1:$L(STR,",") S PKIND=$P(STR,",",JJ) D
 .. S IND=0 I PKIND["-" S IND=$P(PKIND,"-",2),PKIND=$P(PKIND,"-")
 .. W "<td>"
 ..  S A=$G(TOT(PKIND,IND))
 ..  I PKIND="AVMSD" D
 ...  N SSOAD S SSOAD=$G(TOT("SSOAD",IND)) Q:'SSOAD
 ...  S A=$J($G(TOT("SUMMSD",IND))/SSOAD,2,2)
 ..
 ..  I PKIND="AVMSL" D
 ...  N SSOAD S SSOAD=$G(TOT("KAMMSL",IND)) Q:'SSOAD
 ...  S A=$J($G(TOT("SUMMSL",IND))/SSOAD,2,2)
 ..
 ..  I PKIND="AVDLP" D
 ...  N SSOAD S SSOAD=$G(TOT("KAMDLP",IND)) Q:'SSOAD
 ...  S A=$J($G(TOT("SUMDLP",IND))/SSOAD,2,2)
 ..
 ..  I A="" S A="&nbsp;"
 ..  I A'="" S A=$$J(A,PKIND)
 ..  W A,!
 .. W "</td>"
 .W "</tr>"
 ;
 Q
 ;
SUM(PKIND,N,DT,J) ;
 S:'$G(J) J=3
 N A,VRM
 S VRM=$$^W4MAIN("VRM")
 I DT'="RKZ" S VRM=$E(VRM,1,$L(VRM)-1)_",DT)"
 S A=$G(@VRM@(N,PKIND,J))
 ;
 I N="TOT",PKIND="AVMSD" D
 .N SSOAD S SSOAD=$G(@VRM@(N,"SSOAD",J)) Q:'SSOAD
 .S A=$J($G(@VRM@(N,"SUMMSD",J))/SSOAD,2,2)
 I N="TOT",PKIND="AVMSL" D
 .N SSOAD S SSOAD=$G(@VRM@(N,"KAMMSL",J)) Q:'SSOAD
 .S A=$J($G(@VRM@(N,"SUMMSL",J))/SSOAD,2,2)
 I N="TOT",PKIND="AVDLP" D
 .N SSOAD S SSOAD=$G(@VRM@(N,"KAMDLP",J)) Q:'SSOAD
 .S A=$J($G(@VRM@(N,"SUMDLP",J))/SSOAD,2,2)
 I A="" S A="&nbsp;"
 I A=0!A,$E(PKIND,1,3)'="KAM",PKIND'["SSOAD" S A=$J(A,2,2)
 Q A
 ;
MMRKZ(ARGM) ;
 K MMRKZ N MSDR
 N MSDR S MSDR=$G(ARGM)
 I 'MSDR,$G(%ARG("MSDR")) S MSDR=%ARG("MSDR")
 I 'MSDR S MSDR=$$GETP^%W1PRM("MSDR")
 ;
 N GL S GL="^|$$^W3MAIN|W3MSDR"
 ;
 I MSDR,$D(@GL@(MSDR)) D  Q
 .N N,K S N="",K=0 F  S N=$O(@GL@(MSDR,N)) Q:N=""  I $G(^(N)) D
 ..I $D(NETSEND),$G(^(N,"NOSEND")) Q
 ..S MMRKZ(N)=$$NAME^W3MSD(N)
 ;
 S MMRKZ(+$$^%L1MRK)=$$^%L1HEAD
 Q
 ;
 ;
COLMRK(MSDR)
 N GL S GL="^|$$^W3MAIN|W3MSDR"
 N K S K=0
 I $G(MSDR),$D(@GL@(MSDR)) D
 .N N S N="" F  S N=$O(@GL@(MSDR,N)) Q:N=""  I $G(^(N)) S K=K+1
 Q K
 ;
FRMRKZ(MEDT,ADDT,RKZ) ;
 N DT,MRKZ
 N VRM S VRM=$$^W4MAIN("VRM") K @VRM
 N DOCH S DOCH=$$GLREP
 I '$G(RKZ) S VRM=$$BG^W4MAIN("VRM")_"DT)"
 ;
 F DT=MEDT:1:ADDT D
 .I '$$IFDAY(DT) Q
 .S MRKZ="" F  S MRKZ=$O(@DOCH@(DT,MRKZ)) Q:MRKZ=""  I MRKZ?1N.N D
 ..S VD="" F  S VD=$O(@DOCH@(DT,MRKZ,VD)) Q:VD=""  I VD'="SUMALL" D
 ...D VRMADD(DT,MRKZ,VD)
 ..
 ..D SETVRM(MRKZ)
 .
 D MMRKZ($G(%ARG("MRKZ")))
 I $G(RKZ) S MRKZ="" F  S MRKZ=$O(MMRKZ(MRKZ)) Q:MRKZ=""  I MRKZ?1N.N D TOT(MRKZ)
 ;
 D SETVRM("TOT")
 Q
 ;
VRMADD(DT,MRKZ,VD) ;
 Q:'DT  I VD["SUMALL"!(VD="SUMMSLT")!($E(VD,1,2)="AV") Q
 S @VRM@(MRKZ,VD,1)=$G(@VRM@(MRKZ,VD,1))+$G(@DOCH@(DT,MRKZ,VD,1))
 S @VRM@(MRKZ,VD,2)=$G(@VRM@(MRKZ,VD,2))+$G(@DOCH@(DT,MRKZ,VD,2))
 S @VRM@(MRKZ,VD,3)=$G(@VRM@(MRKZ,VD,1))+$G(@VRM@(MRKZ,VD,2))
 ;
 S @VRM@("TOT",VD,1)=$G(@VRM@("TOT",VD,1))+$G(@DOCH@(DT,MRKZ,VD,1))
 S @VRM@("TOT",VD,2)=$G(@VRM@("TOT",VD,2))+$G(@DOCH@(DT,MRKZ,VD,2))
 S @VRM@("TOT",VD,3)=$G(@VRM@("TOT",VD,1))+$G(@VRM@("TOT",VD,2))
 Q
 ;
 ;
SETVRM(MRKZ) ;
 S SSOAD1=$G(@VRM@(MRKZ,"SSOAD",1))
 S SSOAD2=$G(@VRM@(MRKZ,"SSOAD",2))
 S SSOAD3=SSOAD1+SSOAD2
 ;
 I MRKZ'="TOT" D
 .S @VRM@(MRKZ,"SUMALL",1)=$J($G(@VRM@(MRKZ,"SUMMSD",1))+$G(@VRM@(MRKZ,"SUMMSL",1))+$G(@VRM@(MRKZ,"SUMDLP",1)),2,2)
 .S @VRM@(MRKZ,"SUMALL",2)=$J($G(@VRM@(MRKZ,"SUMMSD",2))+$G(@VRM@(MRKZ,"SUMMSL",2))+$G(@VRM@(MRKZ,"SUMDLP",2)),2,2)
 .S @VRM@(MRKZ,"SUMALL",3)=$J(@VRM@(MRKZ,"SUMALL",1)+@VRM@(MRKZ,"SUMALL",2),2,2)
 .
 .S @VRM@(MRKZ,"SUMALLT",1)=$G(@VRM@(MRKZ,"SUMALL",1))+$$TIP(MRKZ,1)+$$DMSH(MRKZ,1)
 .S @VRM@(MRKZ,"SUMALLT",2)=$G(@VRM@(MRKZ,"SUMALL",2))+$$TIP(MRKZ,2)+$$DMSH(MRKZ,2)
 .S @VRM@(MRKZ,"SUMALLT",3)=$G(@VRM@(MRKZ,"SUMALLT",1))+$G(@VRM@(MRKZ,"SUMALLT",2))
 .
 .S @VRM@(MRKZ,"SUMMSLT",1)=$G(@VRM@(MRKZ,"SUMMSL",1))+$$DMSH(MRKZ,1)+$$TIPMSL(MRKZ,1)
 .S @VRM@(MRKZ,"SUMMSLT",2)=$G(@VRM@(MRKZ,"SUMMSL",2))+$$DMSH(MRKZ,2)+$$TIPMSL(MRKZ,2)
 .S @VRM@(MRKZ,"SUMMSLT",3)=$G(@VRM@(MRKZ,"SUMMSLT",1))+$G(@VRM@(MRKZ,"SUMMSLT",2))
 .;
 .I '$G(RKZ) D TOT(MRKZ)
 ;
 S @VRM@(MRKZ,"AVMSD",1)="&nbsp;"
 S @VRM@(MRKZ,"AVMSD",2)="&nbsp;"
 S @VRM@(MRKZ,"AVMSD",3)="&nbsp;"
 I SSOAD1 D
 .S @VRM@(MRKZ,"AVMSD",1)=$J($G(@VRM@(MRKZ,"SUMMSD",1))/SSOAD1,2,2)
 I SSOAD2 D
 .S @VRM@(MRKZ,"AVMSD",2)=$J($G(@VRM@(MRKZ,"SUMMSD",2))/SSOAD2,2,2)
 I SSOAD3 D
 .S @VRM@(MRKZ,"AVMSD",3)=$J($G(@VRM@(MRKZ,"SUMMSD",3))/SSOAD3,2,2)
 ;
 S MSL1=$G(@VRM@(MRKZ,"KAMMSL",1))
 S MSL2=$G(@VRM@(MRKZ,"KAMMSL",2))
 S MSL3=MSL1+MSL2
 ;
 S @VRM@(MRKZ,"AVMSL",1)="&nbsp;"
 S @VRM@(MRKZ,"AVMSL",2)="&nbsp;"
 S @VRM@(MRKZ,"AVMSL",3)="&nbsp;"
 ;
 I MSL1 D
 .S @VRM@(MRKZ,"AVMSL",1)=$J($G(@VRM@(MRKZ,"SUMMSL",1))/MSL1,2,2)
 I MSL2 D
 .S @VRM@(MRKZ,"AVMSL",2)=$J($G(@VRM@(MRKZ,"SUMMSL",2))/MSL2,2,2)
 I MSL3 D
 .S @VRM@(MRKZ,"AVMSL",3)=$J($G(@VRM@(MRKZ,"SUMMSL",3))/MSL3,2,2)
 ;
 S DLP1=$G(@VRM@(MRKZ,"KAMDLP",1))
 S DLP2=$G(@VRM@(MRKZ,"KAMDLP",2))
 S DLP3=DLP1+DLP2
 ;
 S @VRM@(MRKZ,"AVDLP",1)="&nbsp;"
 S @VRM@(MRKZ,"AVDLP",2)="&nbsp;"
 S @VRM@(MRKZ,"AVDLP",3)="&nbsp;"
 ;
 I DLP1 D
 .S @VRM@(MRKZ,"AVDLP",1)=$J($G(@VRM@(MRKZ,"SUMDLP",1))/DLP1,2,2)
 I DLP2 D
 .S @VRM@(MRKZ,"AVDLP",2)=$J($G(@VRM@(MRKZ,"SUMDLP",2))/DLP2,2,2)
 I DLP3 D
 .S @VRM@(MRKZ,"AVDLP",3)=$J($G(@VRM@(MRKZ,"SUMDLP",3))/DLP3,2,2)
 Q
 ;
 ;
INIT ;
 D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))
 Q
 ;
W(TXT,DR) ;
 I TXT="" S TXT="&nbsp;"
 I TXT,$G(DR) S TXT=$J(TXT,DR,DR)
 I '$$NUM(TXT,$G(DR)) W TXT,!
 S COL=$G(COL)+1
 N TXT1 S TXT1=$$RPL^%L1FRM(TXT,"&nbsp;"," ")
 I '$$NUM(TXT,$G(DR)) S TXT1=$$U2H^%L1FRM(TXT1)
 S @VRMEX@(SH,COL)=TXT1
 I $$NUM(TXT,$G(DR)) D
 .I +TXT=0 W "<span style=""color:grey"">"_TXT_"</span>",! Q
 .I TXT<0 W "<span style=""color:red"">"_TXT_"</span>",! Q
 .W TXT
 Q
 ;
NUM(TXT,DR) ;
 I TXT?."-"1N.N.".".N Q 1
 I $G(DR) Q 1
 Q 0
 ;
SHCOL(IND) ;
 S SH=SH0+J-1
 S COL='RKZ+IND+1
 Q
 ;
DIVEXC(COD) ;
 W "<div id=""excel"" dir="""_$$^%W1DIR_""" "_$$^%W1ALIGN_">",!
 N FLCSV,FLTXT,DIR,FL
 S DIR=$$DIRWEB^%W1PCEX
 S FL=COD_$$^W4MYDVN
 S FLCSV=DIR_FL_".csv"
  ;
 W "<table>"
  W "<tr>"
   W "<td>",!
    W "<a href="""_FLCSV_"""><img src=""w3excel.png"" > "_FL_".csv</a>",!
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "</div>",!
 Q
 ;
GLOB(STAM) ;
 I $$^W4NETM Q "MRK2WEB"
 Q "DOHMRK"
 ;
GLREP(STAM) ;
 Q "^"_$$GLOB
 ;
PROT(MEDAT,ADDAT) ;
 N N,DT,MEDT,ADDT
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 S VRMPROT=$$^W4MAIN("VRMPROT")
 K @VRMPROT
 D MMRKZ($G(%ARG("MRKZ")))
 ;
 F DT=MEDT:1:ADDT I $$IFDAY(DT) D
 .S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 ..I '$D(@$$GLREP@(DT,N)) D
 ...S @VRMPROT@(DT,N)=""
 ;
 I $D(@VRMPROT) D
 .W "<div dir="""_$$^%W1DIR_""">",!
 .  W "<span><b>"
 .   W $$^%W1DICT("NODATAPROTOCOL")_" "_$$^%W1DICT("MEDAT")_" "_MEDAT_" "_$$^%W1DICT("ADDAT")_" "_ADDAT
 .  W "</span>"
 .  W "<br><br>",!
 .  W "<table dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""3"" >",!
 .   W "<th>"_$$^%W1DICT("DATE")_"</th>",!
 .   S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .   .W "<th>"_N_" "_$$H2U^%L1FRM(MMRKZ(N))_"</th>",!
 .   S DT="" F  S DT=$O(@VRMPROT@(DT)) Q:DT=""  D
 .   .W "<tr>"
 .   . W "<td> "_$$^%L1DC(DT,1)_" </td>",!
 .   . S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .   .  .W "<td align=""center"">"
 .   .  . D
 .   .   ..I $D(@VRMPROT@(DT,N)) W "<span style=""font-size:22;color:red"">-</span>",! Q
 .   .   ..W "<span style=""font-size:16;color:green;font-weight:bold"">+</span>",! Q
 .   .  .W "</td>"
 .   .W "</tr>",!
 .  W "</table>",!
 .W "</div>",!
 Q
 ;
TIP(MRKZ,IND) ;
 Q $$TIPMSD(MRKZ,IND)+$$TIPMSL(MRKZ,IND)+$$TIPDLP(MRKZ,IND)
 ;
TIPMSD(MRKZ,IND) ;
 Q $G(@VRM@(MRKZ,"TIPMSD",IND))
 ;
TIPMSL(MRKZ,IND) ;
 Q $G(@VRM@(MRKZ,"TIPMSL",IND))
 ;
TIPDLP(MRKZ,IND) ;
 Q $G(@VRM@(MRKZ,"TIPDLP",IND))
 ;
DMSH(MRKZ,IND) ;
 Q $G(@VRM@(MRKZ,"DMSH",IND))
 ;
 ;
TOT(MRKZ) ;
 ;W "MRKZ="_MRKZ_" SUMALL1="_$G(@VRM@(MRKZ,"SUMALL",1)),!
 S @VRM@("TOT","SUMALL",1)=$G(@VRM@("TOT","SUMALL",1))+$G(@VRM@(MRKZ,"SUMALL",1))
 ;W "TOT1="_@VRM@("TOT","SUMALL",1),!
 ;W "MRKZ="_MRKZ_" SUMALL2="_$G(@VRM@(MRKZ,"SUMALL",2)),!
 S @VRM@("TOT","SUMALL",2)=$G(@VRM@("TOT","SUMALL",2))+$G(@VRM@(MRKZ,"SUMALL",2))
 ;W "TOT2="_@VRM@("TOT","SUMALL",2),!
 S @VRM@("TOT","SUMALL",3)=$G(@VRM@("TOT","SUMALL",1))+$G(@VRM@("TOT","SUMALL",2))
 ;
 S @VRM@("TOT","SUMALLT",1)=$G(@VRM@("TOT","SUMALLT",1))+$G(@VRM@(MRKZ,"SUMALLT",1))
 S @VRM@("TOT","SUMALLT",2)=$G(@VRM@("TOT","SUMALLT",2))+$G(@VRM@(MRKZ,"SUMALLT",2))
 S @VRM@("TOT","SUMALLT",3)=$G(@VRM@("TOT","SUMALLT",1))+$G(@VRM@("TOT","SUMALLT",2))
 ;
 S @VRM@("TOT","SUMMSLT",1)=$G(@VRM@("TOT","SUMMSLT",1))+$G(@VRM@(MRKZ,"SUMMSLT",1))
 S @VRM@("TOT","SUMMSLT",2)=$G(@VRM@("TOT","SUMMSLT",2))+$G(@VRM@(MRKZ,"SUMMSLT",2))
 S @VRM@("TOT","SUMMSLT",3)=$G(@VRM@("TOT","SUMMSLT",1))+$G(@VRM@("TOT","SUMMSLT",2))
 Q
 ;
IFDAY(DT)
 N DD
 S DD=$$^%L1DC(DT,8)
 I $G(%ARG("DAYS")),%ARG("DAYS")'[DD Q 0
 Q 1
 ;
J(RKV,PKIND) ;
 Q $J(RKV,$S(PKIND["SSOAD"!(PKIND["KAM"):"",1:2))
 ;
WDAT(DT) ;
 W "<td>"
  D W($$^%L1DC(DT,1)_" "_$$H2U^%L1FRM($$^%L1DC(DT,9)))
 W "</td>"
 Q
 ;
TDLTR ;
 W "<td dir=""LTR"" align=""right"">"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
