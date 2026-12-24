W4MRKM ; [ 05.02.19 04:13 ] [ 31.05.17 04:50 ] [ 23.03.14 14:09 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S $ZGBLDIR=$$^W3MAIN ZG "_$ZL_":SVER^%L1X"
 ;
 I $$^W4NETM D
 .S UCI=$$^W4GFUCI Q:UCI=""
 .S $ZGBLDIR=UCI
 ;
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$G(%ARG("ADDAT"))
 S MEDT=$$^%L1DC(MEDAT,3) Q:'MEDT
 S ADDT=$$^%L1DC(ADDAT,3)
 I 'MEDT,'ADDT Q
 ;
 I '$$^W4NETM D ^W4MRKDOH(MEDT,ADDT)
 ;
 S %ARG("NOSIK")=1
 S %ARG("NOMRK")=1
 ;;D ^W4GFILTR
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
 ;;W "<br>",!
 ;
 S SH=0
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  D DIVEXC($$GLOB)
  S SH=SH+1,COL=0 D W("") S COL=1
  W "<span><b>" D W($$^%W1DICT("MEDAT")_" "_MEDAT_" "_$$^%W1DICT("ADDAT")_" "_ADDAT)
  I RKZ D W(" ( "_$$^%W1DICT("CONCENTRATEDPERDATE")_" )")
  W "</b></span>",!
  W "<br><br>" 
  D ^W4GFILTR
  W "<br>",!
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
    . D W($S(N:N_" ",1:"")_$$H2U^%L1FRM(MRKZ1))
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
END I $$^W4NETM S $ZGBLDIR=$$^W3MAIN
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
 .  .    . D TDLTR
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
 .     . D TDLTR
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
 .  .    . S SUM=$$SUM(AKIND,N,DT,J) S:SUM="" SUM="&nbsp;"
 .  .    . D TD(SUM)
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
 .     .  S SUM=$$SUM(AKIND,"TOT",DT,J)
 .     . D TD(SUM)
 .     .  D W(SUM)
 .     . W "</td>"
 .     .W "</tr>",!
 .   W "</table>",!
 .  W "</td>"
 . W "</tr>",!
 ;
 D ^W4MRKEX($$GLOB)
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
 I J=3 Q $$^%W1DICT("TOTAL")
 Q "&nbsp;"
 ;
SUM(PKIND,N,DT,J) ;
 N A
 S A=$G(@$$^W4MAIN("VRM")@(DT,N,PKIND,J))
 ;;I A W A,! H 1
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
SHCOL(IND) ;
 S SH=SH0+J-1
 S COL='RKZ+IND+1
 Q
 ;
DIVEXC(COD) ;
 D DIVEXC^W4MRKG(COD)
 Q
 ;
GLOB(STAM) ;
 I $$^W4NETM Q "MRK2WEB"
 Q "DOCH"
 ;
GLREP(STAM) ;
 Q "^"_$$GLOB
 ;
PROT(MEDAT,ADDAT) ;
 D PROT^W4MRKG(MEDAT,ADDAT)
 Q
 ;
IFDAY(DT) ;
 Q $$IFDAY^W4MRKG(DT)
 ;
WDAT(DT) ;
 D WDAT^W4MRKG(DT)
 Q
 ;
TD(SUM) ;
 I $$NUM(SUM) D TDLTR Q
 W "<td>"
 Q
 ;
TDLTR ;
 W "<td dir=""LTR"" align=""right"">"
 Q
 ;
NUM(SUM) ;
 Q $$NUM^W4MRKG(SUM)
 
 
 
 
 
