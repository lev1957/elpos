W4MRKM ; [ 29.05.13 14:58 ] [ 26.05.13 17:07 ] [ 23.04.11 09:42 ]
 N (JB,%ARG,%REM)
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$G(%ARG("ADDAT"))
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 I 'MEDT,'ADDT Q
 ;
 S SP="&nbsp;&nbsp;"
 S RKZ=$G(%ARG("RKZ"))
 D FRMRKZ(MEDT,ADDT,RKZ)
 ;
 D MMRKZ
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<span><b>"_$$^%W1DICT("MEDAT")_" "_MEDAT_" "_$$^%W1DICT("ADDAT")_" "_ADDAT
  I RKZ W " ( "_$$^%W1DICT("CONCENTRATEDPERDATE")_" )"
  W "</b></span>",!
  W "<br><br>",!
  W "<table dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""0"" >",!
   W "<tr>"
    I 'RKZ D
    .W "<th>"
    . W $$^%W1DICT("DATE")
    .W "</th>"
    W "<th>"
    W "</th>"
    W "<th>"
    W "</th>"
    S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
    .S MRKZ1=MMRKZ(N)
    .W "<th>"
    . W SP_N_" "_$$H2U^%L1FRM(MRKZ1)_SP,!
    .W "</th>",!
    W "<th>"
     W SP_$$^%W1DICT("TOTAL")_SP
    W "</th>",!
   W "</tr>"
   ;
  I 'RKZ F DT=MEDT:1:ADDT D
  .D LINE(DT)
 ;
  I RKZ D
  .D LINE("RKZ")
  W "</table>",!
 W "</div>",!
 Q
 ;
LINE(DT) ;
 F PKIND="SUMMSD","SUMDLP","SUMMSL","SUMALL" D
 .W "<tr>"
 . I 'RKZ D
 .. W "<td>"
 ..  W $$^%L1DC(DT,1)
 .. W "</td>"
 .
 . W "<td>"
 .  W $$PROFITKIND(PKIND)
 . W "</td>"
 .
 . W "<td>"
 .  W "<table dir="""_$$^%W1DIR_""">",!
 .   F J=1:1:3 D
 .   .W "<tr>",!
 .   . W "<td>"
 .   .  W $$DAYTIME(J)
 .   . W "</td>"
 .   .W "</tr>",!
 .  W "</table>",!
 . W "</td>"
 .  S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .  . W "<td>"
 .  .  W "<table dir="""_$$^%W1DIR_""">",!
 .  .   F J=1:1:3 D
 .  .    .W "<tr>",!
 .  .    . W "<td>"
 .  .    .  W $J($$SUM(PKIND,N,DT,J),2,2)
 .  .    . W "</td>"
 .  .    .W "</tr>",!
 .  .  W "</table>",!
 .  . W "</td>",!
 .  .
 .  W "<td>"
 .   W "<table dir="""_$$^%W1DIR_""">",!
 .    F J=1:1:3 D
 .     .W "<tr>",!
 .     . W "<td>"
 .     .  W $J($$SUM(PKIND,"TOT",DT,J),2,2)
 .     . W "</td>"
 .     .W "</tr>",!
 .   W "</table>",!
 .  W "</td>",!
 ;
 F QKIND="SSOAD","KAMDLP","KAMMSL" D
 .W "<tr>"
 . I 'RKZ D
 .. W "<td>"
 ..  W $$^%L1DC(DT,1)
 .. W "</td>"
 .
 . W "<td>"
 .  W $$^%W1DICT(QKIND)
 . W "</td>"
 .
 . W "<td>"
 .  W "<table dir="""_$$^%W1DIR_""">",!
 .   F J=1:1:3 D
 .   .W "<tr>",!
 .   . W "<td>"
 .   .  W $$DAYTIME(J)
 .   . W "</td>"
 .   .W "</tr>",!
 .  W "</table>",!
 . W "</td>"
 .
 . S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .  . W "<td>"
 .  .  W "<table dir="""_$$^%W1DIR_""">",!
 .  .   F J=1:1:3 D
 .  .    .W "<tr>",!
 .  .    . W "<td>"
 .  .    .  W $J($$SUM(QKIND,N,DT,J),0,0)
 .  .    . W "</td>"
 .  .    .W "</tr>",!
 .  .  W "</table>",!
 .  . W "</td>",!
 .
 .  W "<td>"
 .   W "<table dir="""_$$^%W1DIR_""">",!
 .    F J=1:1:3 D
 .     .W "<tr>",!
 .     . W "<td>"
 .     .  W $J($$SUM(QKIND,"TOT",DT,J),0,0)
 .     . W "</td>"
 .     .W "</tr>",!
 .   W "</table>",!
 .  W "</td>",!
 .W "</tr>",!
 ;
 F AKIND="AVMSD","AVDLP","AVMSL" D
 .W "<tr>"
 . I 'RKZ D
 .. W "<td>"
 ..  W $$^%L1DC(DT,1)
 .. W "</td>"
 .
 . W "<td>"
 .  W $$^%W1DICT(AKIND)
 . W "</td>"
 .
 . W "<td>"
 .  W "<table dir="""_$$^%W1DIR_""">",!
 .   F J=1:1:3 D
 .   .W "<tr>",!
 .   . W "<td>"
 .   .  W $$DAYTIME(J)
 .   . W "</td>"
 .   .W "</tr>",!
 .  W "</table>",!
 . W "</td>"
 .
 .  S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .  . W "<td>"
 .  .  W "<table dir="""_$$^%W1DIR_""">",!
 .  .   F J=1:1:3 D
 .  .    .W "<tr>",!
 .  .    . W "<td>"
 .  .    .  S SUM=$$SUM(AKIND,N,DT,J) S:SUM="" SUM="&nbsp;"
 .  .    .  W SUM
 .  .    . W "</td>"
 .  .    .W "</tr>",!
 .  .  W "</table>",!
 .  . W "</td>"
 .  .
 .  W "<td>"
 .   W "<table dir="""_$$^%W1DIR_""">",!
 .    F J=1:1:3 D
 .     .W "<tr>",!
 .     . W "<td>"
 .     .  S SUM=$$SUM(AKIND,"TOT",DT,J)
 .     .  W SUM
 .     . W "</td>"
 .     .W "</tr>",!
 .   W "</table>",!
 .  W "</td>"
 . W "</tr>",!
 ;
 Q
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
MMRKZ ;
 K MMRKZ
 N N S N="" F  S N=$O(@$$^W4GL("MRKZ")@(N)) Q:N=""  D
 .S MMRKZ(N)=$G(^(N))
 Q
 ;
FRMRKZ(MEDT,ADDT,RKZ) ;
 N DT,MRKZ
 N VRM S VRM=$$^W4MAIN("VRM") K @VRM
 N DOCH S DOCH=$$^W4GL("MRK2WEB")
 ;;M @VRM=@DOCH
 I '$G(RKZ) S VRM=$$BG^W4MAIN("VRM")_"DT)"
 ;
 F DT=MEDT:1:ADDT D
 .;;D ^W4CRDOCH(DT)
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
