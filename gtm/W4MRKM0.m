W4MRKM ; [ 30.06.13 16:26 ] [ 26.06.13 14:51 ] [ 09.06.13 12:26 ]
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S $ZGBLDIR=$$^W3MAIN ZG "_$ZL_":SVER^%L1X"
 S UCI=$$^W4GFUCI Q:UCI=""
 S $ZGBLDIR=UCI
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$G(%ARG("ADDAT"))
 S MEDT=$$^%L1DC(MEDAT,3) Q:'MEDT
 S ADDT=$$^%L1DC(ADDAT,3)
 I 'MEDT,'ADDT Q
 ;
 S %ARG("NOSIK")=1
 S %ARG("NOMRK")=1
 D ^W4GFILTR
 ;
 S SP="&nbsp;&nbsp;"
 S RKZ=$G(%ARG("RKZ"))
 ;
 D FRMRKZ(MEDT,ADDT,RKZ)
 ;
 D MMRKZ("")
 S VRMEX=$$^W4MAIN("VRMEX")
 K @VRMEX
 ;
 S GLREP=$$GLREP
 D PROT(MEDAT,ADDAT)
 W "<br>",!
 ;
 S SH=0
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  D DIVEXC("MRK2WEB")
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
    W "<th>"
     D W("")
    W "</th>"
     D W("")
    W "<th>"
    W "</th>"
    S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
    .S MRKZ1=MMRKZ(N)
    .W "<th>"
    . D W(N_" "_$$H2U^%L1FRM(MRKZ1))
    .W "</th>",!
    W "<th>"
     D W($$^%W1DICT("TOTAL"))
    W "</th>",!
   W "</tr>"
   ;
  S SH0=SH
  I 'RKZ F DT=MEDT:1:ADDT D
  .I '$$IFDAY(DT) Q
  .D LINE(DT)
 ;
  I RKZ D
  .D LINE("RKZ")
  W "</table>",!
 W "</div>",!
 ;
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRMEX")
 K @$$^W4MAIN("VRMPROT")
 ;
END S $ZGBLDIR=$$^W3MAIN
 Q
 ;
 ;
LINE(DT) ;
 F PKIND="SUMMSD","SUMDLP","SUMMSL","SUMALL" D
 .S SH0=SH0+4,COL=0
 .S SH=SH0
 .W "<tr>"
 . I 'RKZ D WDAT(DT)
 .
 . W "<td>"
 .  D W($$PROFITKIND(PKIND))
 . W "</td>"
 .
 . W "<td>"
 .  W "<table dir="""_$$^%W1DIR_""">",!
 .   F J=1:1:3 D
 .   .D SHCOL(0)
 .   .W "<tr>",!
 .   . W "<td>"
 .   .  D W($$DAYTIME(J))
 .   . W "</td>"
 .   .W "</tr>",!
 .  W "</table>",!
 . W "</td>"
 . S K=0
 . S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .  . W "<td>"
 .  .  S K=K+1
 .  .  W "<table dir="""_$$^%W1DIR_""">",!
 .  .   F J=1:1:3 D
 .  .    .D SHCOL(K)
 .  .    .W "<tr>",!
 .  .    . W "<td>"
 .  .    .  D W($J($$SUM(PKIND,N,DT,J),2,2))
 .  .    . W "</td>"
 .  .    .W "</tr>",!
 .  .  W "</table>",!
 .  . W "</td>",!
 .  .
 .  W "<td>"
 .   S K=K+1
 .   W "<table dir="""_$$^%W1DIR_""">",!
 .    F J=1:1:3 D
 .     .D SHCOL(K)
 .     .W "<tr>",!
 .     . W "<td>"
 .     .  D W($J($$SUM(PKIND,"TOT",DT,J),2,2))
 .     . W "</td>"
 .     .W "</tr>",!
 .   W "</table>",!
 .  W "</td>",!
 ;
 ;
 F QKIND="SSOAD","KAMDLP","KAMMSL" D
 .S SH0=SH0+4,COL=0
 .S SH=SH0
 .W "<tr>"
 . I 'RKZ D WDAT(DT)
 .
 . W "<td>"
 .  D W($$^%W1DICT(QKIND))
 . W "</td>"
 .
 . W "<td>"
 .  W "<table dir="""_$$^%W1DIR_""">",!
 .   F J=1:1:3 D
 .   .D SHCOL(0)
 .   .W "<tr>",!
 .   . W "<td>"
 .   .  D W($$DAYTIME(J))
 .   . W "</td>"
 .   .W "</tr>",!
 .  W "</table>",!
 . W "</td>"
 . S K=0
 . S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .  . S K=K+1
 .  . W "<td>"
 .  .  W "<table dir="""_$$^%W1DIR_""">",!
 .  .   F J=1:1:3 D
 .  .    .D SHCOL(K)
 .  .    .W "<tr>",!
 .  .    . W "<td>"
 .  .    .  D W($J($$SUM(QKIND,N,DT,J),0,0))
 .  .    . W "</td>"
 .  .    .W "</tr>",!
 .  .  W "</table>",!
 .  . W "</td>",!
 .  S K=K+1
 .  W "<td>"
 .   W "<table dir="""_$$^%W1DIR_""">",!
 .    F J=1:1:3 D
 .     .D SHCOL(K)
 .     .W "<tr>",!
 .     . W "<td>"
 .     .  D W($J($$SUM(QKIND,"TOT",DT,J),0,0))
 .     . W "</td>"
 .     .W "</tr>",!
 .   W "</table>",!
 .  W "</td>",!
 .W "</tr>",!
 ;
 F AKIND="AVMSD","AVDLP","AVMSL" D
 .S SH0=SH0+4,COL=0
 .S SH=SH0
 .W "<tr>"
 . I 'RKZ D WDAT(DT)
 .
 . W "<td>"
 .  D W($$^%W1DICT(AKIND))
 . W "</td>"
 .
 . W "<td>"
 .  W "<table dir="""_$$^%W1DIR_""">",!
 .   F J=1:1:3 D
 .   .D SHCOL(0)
 .   .W "<tr>",!
 .   . W "<td>"
 .   .  D W($$DAYTIME(J))
 .   . W "</td>"
 .   .W "</tr>",!
 .  W "</table>",!
 . W "</td>"
 .  S K=0
 .  S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .  . S K=K+1
 .  . W "<td>"
 .  .  W "<table dir="""_$$^%W1DIR_""">",!
 .  .   F J=1:1:3 D
 .  .    .D SHCOL(K)
 .  .    .W "<tr>",!
 .  .    . W "<td>"
 .  .    .  S SUM=$$SUM(AKIND,N,DT,J) S:SUM="" SUM="&nbsp;"
 .  .    .  D W(SUM)
 .  .    . W "</td>"
 .  .    .W "</tr>",!
 .  .  W "</table>",!
 .  . W "</td>"
 .
 .  S K=K+1
 .  W "<td>"
 .   W "<table dir="""_$$^%W1DIR_""">",!
 .    F J=1:1:3 D
 .     .D SHCOL(K)
 .     .W "<tr>",!
 .     . W "<td>"
 .     .  S SUM=$$SUM(AKIND,"TOT",DT,J)
 .     .  D W(SUM)
 .     . W "</td>"
 .     .W "</tr>",!
 .   W "</table>",!
 .  W "</td>"
 . W "</tr>",!
 ;
 D ^W4MRKEX("MRK2WEB")
 ;
 Q
 ;
 ;
PROFITKIND(KIND) ;
 Q $$^%W1DICT(KIND_"PROFIT")
 ;
DAYTIME(J) ;
 I J=1 Q $$^%W1DICT("MORNING")
 I J=2 Q $$^%W1DICT("EVENING")
 I J=3 Q $$^%W1DICT("DAY")
 Q "&nbsp;"
 ;
SUM(PKIND,N,DT,J) ;
 N A
 S A=$G(@$$^W4MAIN("VRM")@(DT,N,PKIND,J))
 I DT="RKZ" S A=$G(@$$^W4MAIN("VRM")@(N,PKIND,J))
 Q A
 ;
MMRKZ(MRKZ)
 D MMRKZ^W4MRKG($G(MRKZ))
 Q
 ;
FRMRKZ(MEDT,ADDT,RKZ) ;
 D FRMRKZ^W4MRKG(MEDT,ADDT,RKZ)
 Q
 N DT,MRKZ
 N VRM S VRM=$$^W4MAIN("VRM") K @VRM
 N DOCH S DOCH=$$GLREP
 ;;M @VRM=@DOCH
 I '$G(RKZ) S VRM=$$BG^W4MAIN("VRM")_"DT)"
 ;
 F DT=MEDT:1:ADDT D
 .I '$$IFDAY(DT) Q
 .S MRKZ="" F  S MRKZ=$O(@DOCH@(DT,MRKZ)) Q:MRKZ=""  I MRKZ D
 ..S VD="" F  S VD=$O(@DOCH@(DT,MRKZ,VD)) Q:VD=""  I VD'="SUMALL" D
 ...S @VRM@(MRKZ,VD,1)=$G(@VRM@(MRKZ,VD,1))+$G(@DOCH@(DT,MRKZ,VD,1))
 ...S @VRM@(MRKZ,VD,2)=$G(@VRM@(MRKZ,VD,2))+$G(@DOCH@(DT,MRKZ,VD,2))
 ...S @VRM@(MRKZ,VD,3)=$G(@VRM@(MRKZ,VD,1))+$G(@VRM@(MRKZ,VD,2))
 ...S @VRM@("TOT",VD,1)=$G(@VRM@("TOT",VD,1))+$G(@DOCH@(DT,MRKZ,VD,1))
 ...S @VRM@("TOT",VD,2)=$G(@VRM@("TOT",VD,2))+$G(@DOCH@(DT,MRKZ,VD,2))
 ...S @VRM@("TOT",VD,3)=$G(@VRM@("TOT",VD,1))+$G(@VRM@("TOT",VD,2))
 ..
 ..D SETVRM(MRKZ)
 .
 D SETVRM("TOT")
 Q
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
 .;
 .S @VRM@("TOT","SUMALL",1)=$G(@VRM@("TOT","SUMALL",1))+$G(@VRM@(MRKZ,"SUMALL",1))
 .S @VRM@("TOT","SUMALL",2)=$G(@VRM@("TOT","SUMALL",2))+$G(@VRM@(MRKZ,"SUMALL",2))
 .S @VRM@("TOT","SUMALL",3)=$G(@VRM@("TOT","SUMALL",1))+$G(@VRM@("TOT","SUMALL",2))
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
 S @VRM@(MRKZ,"AVMSL",1)="&nbsp;"
 S @VRM@(MRKZ,"AVMSL",2)="&nbsp;"
 S @VRM@(MRKZ,"AVMSL",3)="&nbsp;"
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
 S @VRM@(MRKZ,"AVDLP",1)="&nbsp;"
 S @VRM@(MRKZ,"AVDLP",2)="&nbsp;"
 S @VRM@(MRKZ,"AVDLP",3)="&nbsp;"
 I DLP1 D
 .S @VRM@(MRKZ,"AVDLP",1)=$J($G(@VRM@(MRKZ,"SUMDLP",1))/DLP1,2,2)
 I DLP2 D
 .S @VRM@(MRKZ,"AVDLP",2)=$J($G(@VRM@(MRKZ,"SUMDLP",2))/DLP2,2,2)
 I DLP3 D
 .S @VRM@(MRKZ,"AVDLP",3)=$J($G(@VRM@(MRKZ,"SUMDLP",3))/DLP3,2,2)
 Q
 ;
INIT ;
 D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))
 Q
 ;
W(TXT) ;
 D W^W4MRKG(TXT)
 Q
 ;
 W TXT,!
 S COL=$G(COL)+1
 N TXT1 S TXT1=$$RPL^%L1FRM(TXT,"&nbsp;"," ")
 S TXT1=$$U2H^%L1FRM(TXT1)
 S @VRMEX@(SH,COL)=TXT1
 Q
 ;
SHCOL(IND) ;
 S SH=SH0+J-1
 S COL='RKZ+IND+1
 Q
 ;
DIVEXC(COD) ;
 D DIVEXC^W4MRKG(COD)
 Q
 ;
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
GLREP(STAM) ;
 Q "^MRK2WEB"
 ;
PROT(MEDAT,ADDAT) ;
 D PROT^W4MRKG(MEDAT,ADDAT)
 Q
 ;
 N N,DT,MEDT,ADDT
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 S VRMPROT=$$^W4MAIN("VRMPROT")
 K @VRMPROT
 F DT=MEDT:1:ADDT D
 .I '$$IFDAY(DT) Q
 .S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 ..I '$D(@GLREP@(DT,N)) D
 ...S @VRMPROT@(DT,N)=""
 ;
 I $D(@VRMPROT) D
 .W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 .  W "<span><b>"
 .   W $$^%W1DICT("NODATAPROTOCOL")_" "_$$^%W1DICT("MEDAT")_" "_MEDAT_" "_$$^%W1DICT("ADDAT")_" "_ADDAT
 .  W "</span>"
 .  W "<br><br>",!
 .  W "<table dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""3"" align=""center"">",!
 .   W "<th>"_$$^%W1DICT("DATE")_"</th>",!
 .   S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .   .W "<th>"_N_" "_$$H2U^%L1FRM(MMRKZ(N))_"</th>",!
 .   S DT="" F  S DT=$O(@VRMPROT@(DT)) Q:DT=""  D
 .   .W "<tr>"
 .   . D WDAT(DT)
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
IFDAY(DT) ;
 Q $$IFDAY^W4MRKG(DT)
 ;
WDAT(DT) ;
 D WDAT^W4MRKG(DT)
 Q
