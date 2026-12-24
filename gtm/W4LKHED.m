W4LKHED ; [ 28.06.22 09:39 ] [ 21.05.20 23:43 ] [ 27.06.19 17:11 ] 
 N (JB,%ARG,%REM)
 W "<div dir="""_$$^%W1DIR_""">",!
 W "<select id=""rkv"" >",!
  S CHOICE=$$H2U^%L1FRM("--- oekcrl dcy xga --- ")
  W "<option value="""">"_CHOICE_"</option>",!
  F I=1:1 S T=$T(NM+I)  Q:T[" Q  ;"  D
  .S RKV=$P(T,";",2)
  .S NM=$P(T,";",3)
  .W "<option value="""_RKV_""" >"_$$H2U^%L1FRM(NM)_"</option>",!
 W "</select>",! 
 W "</div>",!
 Q  ;
 ;
 ;
TBL ;
 N (JB,%ARG,%REM) ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 D BUT
 ;
 D HEADER
 ;
 W "<br>",!
 S PG=1,RL=38
 D KOT
 ;
 S I=0,K=0,LK=""
 ;
 S MELKH=$TR($$SPA^%L1FRM($G(%ARG("MELKH"))),"-","")
 S ADLKH=$TR($$SPA^%L1FRM($G(%ARG("ADLKH"))),"-","")
 S SLKH1=$$SRCH($G(%ARG("LKH1")),"H")
 S SIR=$$SRCH($G(%ARG("IR")),"H")
 S SSTREET=$$SRCH($G(%ARG("STREET")),"H")
 S SCOMP=$$SRCH($G(%ARG("COMP")),"H")
 S STEL=$$SRCH($G(%ARG("TEL")),"TEL")
 S SPELE=$$SRCH($G(%ARG("PELE")),"TEL")
 S SCITY=$$SRCH($G(%ARG("CITY")),"H")
 S SHOME=$$SRCH($G(%ARG("HOME")))
 S SFLAT=$$SRCH($G(%ARG("FLAT")))
 ;
 S VRM=$$^W4MAIN("VRM")
 S VRM1=$$^W4MAIN("VRM1") K @VRM1
 ;
 S IND="" F  S IND=$O(@VRM@(IND)) Q:IND=""  D
 .S N=$G(^(IND)) I N<1000 Q
 .;;S ^AA(N)=.1
 .I MELKH,$TR(N,"-","")<MELKH Q
 .;;S ^AA(N)=.2
 .I ADLKH,$TR(N,"-","")>ADLKH Q
 .S LKH1=$$LKH^W3L(N)
 .I $G(%ARG("VALID"))=1,'$$MAZAV^W4L(N) Q  ;;S ^AA(N)=.3 Q
 .I $G(%ARG("VALID"))=2,$$MAZAV^W4L(N) Q  ;;S ^AA(N)=.4 Q
 .I $G(%ARG("CREDONLY")),'$$ISCR^W4L(N) Q  ;;S ^AA(N)=.5 Q
 .S OK=1
 .;;S ^AA(N)=1
 .I SLKH1'?." " D  Q:'OK
 ..I LKH1'[SLKH1 S OK=0
 .I $G(%ARG("SUGL")),$$SUGL^W4L(N)'=%ARG("SUGL") Q
 .;;S ^AA(N)=2
 .S IR=$$IR^W3L(N)
 .I SIR'?." " D  Q:'OK
 ..I IR'=SIR S OK=0
 .;;S ^AA(N)=3
 .I $L(STEL) D  Q:'OK
 ..S TELA=$TR($$TELA^W3L(N),"-","")
 ..I TELA=STEL Q
 ..S TELB=$TR($$TELB^W3L(N),"-","")
 ..I TELB=STEL Q
 ..S PELE=$TR($$PELE^W3L(N),"-","")
 ..I PELE'=STEL S OK=0
 .;;S ^AA(N)=4
 .I $L(SPELE) D  Q:'OK
 ..S TELA=$TR($$TELA^W3L(N),"-","")
 ..I TELA=SPELE Q
 ..S TELB=$TR($$TELB^W3L(N),"-","")
 ..I TELB=SPELE Q
 ..S PELE=$TR($$PELE^W3L(N),"-","")
 ..I PELE'=SPELE S OK=0
 .;;S ^AA(N)=5
 .S COMP=$$COMP^W3L(N)
 .I $L(SCOMP) D  Q:'OK
 ..I COMP'=SCOMP S OK=0
 .;;S ^AA(N)=6
 .S CITY=$$IR^W3L(N)
 .I $L(SCITY) D  Q:'OK
 ..I CITY'=SCITY S OK=0
 .;;S ^AA(N)=7
 .S STREET=$$KTV^W3L(N)
 .I $L(SSTREET) D  Q:'OK
 ..I STREET'[SSTREET S OK=0
 .;;S ^AA(N)=8
 .S HOME=$$BAIT^W3L(N)
 .I $L(SHOME) D  Q:'OK
 ..I HOME'=SHOME S OK=0
 .;;S ^AA(N)=9
 .S FLAT=$$DIRA^W3L(N)
 .I $L(SFLAT) D  Q:'OK
 ..I FLAT'=SFLAT S OK=0
 .;;S ^AA(N)=10
 .M @VRM1@(N)=@VRM@(N)
 .D HZGLK(N)
 .
 W "</table>",!
 W "</div>",!
 W "<br />",!
 W "<br />",!
 D BUT 
 Q
 ;
HEADER ;
 D HEADER^W3HZGLK
 Q
 ;
KOT ;
 W "<table id=""TblLkh"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white;color:black;font-size:"_$$^W3FSZ(10)_""" width=""98%"">",!
 W " <tr id=""trth"" style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
    W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)
 W """ >"
   W "  <th>"_$$^%W1DICT("ORDINALNUMBER")_"</th>"
   W "  <th>"_$$^%W1DICT("CUSTOMNUMBER")_"</th>"
   W "  <th width=""25%"">"_$$^%W1DICT("CUSTOMNAME")_"</th>"
   W "  <th >"_$$H2U^%L1FRM($$NMRKV(%ARG("RKV")))_"</th>"
   W "  <th >"_$$^%W1DICT("CHANGED")_"</th>"
 W "</tr>" 
 Q
 ;
SRCH(SRCH,PR)
 S SRCH=$$CNWEB^%L1FRM(SRCH) I $L(SRCH) D
 .S SRCH=$$SPA^%L1FRM(SRCH)
 .I $G(PR)="TEL" S SRCH=$TR(SRCH,"-!\/_ ","")
 .I $G(PR)="H" S SRCH=$$INVH^%L1FRM(SRCH)
 Q SRCH
 ;
 ;
HZGLK(N) ;
 S RKV=$G(%ARG("RKV")) Q:RKV=""
 S I=I+1
 ;
 W "<tr"
 ;
 D
 .I '$$MAZAV^W4L(N) W ";background-color:pink"
 .I +$$MAZAV^W4L(N)=.5 W ";background-color:lightyellow"
 .W """ "
 W ">"
 W " <td style=""background-color:#fafad2"" width=""5%"" "
 W """>"
 W "     "_I
 W " </td>"
 ;
 W " <td id=""lkh"_N_""" "
 W " onClick=""OpenCust('"_N_"')"" "
 W " style=""cursor:pointer"" "
  ;;I N=$$GET^%W1PRM("CURLKH") W "style=""border:2px solid brown"""
 W ">"
  W "     "_N
 W " </td>"
 ;
 W " <td>"
  W "   "_$$H2U^%L1FRM($$LKH^W3L(N))
 W "</td>"
 ;
 W "<td align=""center"">"
  X "S VL=$$"_RKV_"^W4L(N)"
  S TYPE=$$TYPE(RKV)
  S LN=$$LN(RKV)
  S VL=$$H2U^%L1FRM(VL)
  D
  .I TYPE="T"!(TYPE="9") D  Q
  ..W "<input id=""rkv"_N_""" size="""_LN_""" type=""text"" value="""_VL_""" />"
  .
  .I TYPE="B" D  Q
  ..W "<input id=""rkv"_N_""" type=""checkbox"" "_$S(VL:"checked=""checked"" ",1:"")_" />"
  .
  .I TYPE="D" D  Q
  ..D ^%W1DAT("rkv"_N)
  .
  .I $E(TYPE)="G" D  Q
  ..W "<select id=""rkv"_N_""" >"
  ..N GL S GL=$P($P(TYPE,"(",2),")")
  ..N N1 S N1="" F  S N1=$O(@$$^W4GL(GL)@(N1)) Q:N1=""  D
  ...N A S A=$$H2U^%L1FRM($G(^(N1)))
  ...W "<option value="""_N1_""" "
  ...I VL=N1 W " selected=""selected"" "
  ...W ">"_A
  ...W "</option>"
  ..W "</select>"
  .
  .I $E(TYPE)="S" D  Q
  ..W "<select id=""rkv"_N_""" >"
  ..N LB S LB=$P($P(TYPE,"(",2),")")
  ..N J,T F J=1:1 S T=$T(@LB+J) Q:T["Q  ;"  D
  ...N N1,NM
  ...S N1=$P(T,";",2),NM=$P(T,";",3)
  ...S NM=$$H2U^%L1FRM(NM)
  ...W "<option value="""_N1_""" "
  ...I VL=N1 W " selected=""selected"" "
  ...W ">"_NM_"</option>"
  ..W "</select>"
 ;
 W "</td>"
 ;
 W "<td align=""center"" >"
  W "<input type=""checkbox"" id=""chn"_N_""" disabled=""disabled"" />"
 W "</td>"
 ;
 W "</tr>",!
 Q
 ;
BUT ; 
 D ^W4SBMBCK
 Q
 ;
NMRKV(RKV) ;
 N I,T,RKVT,NMT,RKV1
 S RKV1=""
 F I=1:1 S T=$T(NM+I)  Q:T[" Q  ;"  D  Q:RKV1'=""
 .S RKVT=$P(T,";",2)
 .S NMT=$P(T,";",3)
 .I RKVT=RKV S RKV1=NMT
 Q RKV1
 ;
TYPE(RKV) ;
 N I,T,RKVT,TYPE,RKV1
 S RKV1=""
 F I=1:1 S T=$T(NM+I)  Q:T[" Q  ;"  D  Q:RKV1'=""
 .S RKVT=$P(T,";",2)
 .S TYPE=$P(T,";",4)
 .I RKVT=RKV S RKV1=TYPE
 Q RKV1
 ;
LN(RKV) ;
 N I,T,RKVT,LN,RKV1
 S RKV1=""
 F I=1:1 S T=$T(NM+I)  Q:T[" Q  ;"  D  Q:RKV1'=""
 .S RKVT=$P(T,";",2)
 .S LN=$P(T,";",5)
 .I RKVT=RKV S RKV1=LN
 ; 
 I $$^W4TABLET=2,RKV1>25 S RKV1=25
 Q RKV1
 ;
NM ; 
 ;LKH;gewl my;T;30;
 ;HESB;oeayg;T;8;
 ;SUGL;zegewl zveaw;G(SUGL);5;
 ;TZ;n.r .t.g .f.z;9;9;
 ;KTV;zaezk;T;30;
 ;TELB;zia .lh;T;14;
 ;KOMA;dnew;T;6;
 ;DIRA;dxic;T;5;
 ;BAIT;zia;T;5;
 ;CNISA;dqipk;T;5;
 ;CMNT;dxrd;T;50;
 ;CMNTIN;gewl lr dxrds;T;50;
 ;IR;xir;G(P1IR);12;
 ;MIKUD;cewin;9;7;
 ;FAX;qwt;9;14;
 ;CONTACTMAN;xyw yi`;T;20;
 ;SHLUHA;dgely;9;5;
 ;ISCH;wiyl xeyi`;B;1;
 ;ISCR;dtwdl xeyi`;B;1;
 ;GDCR;i`xy` lceb;9;7;
 ;SUGL;gewl beq;9;10;
 ;ASM;daeg `zknq` m`d;B;1;
 ;SHOTEF;qelt szey;9;5;
 ;MAZAV;gewl avn;B;1
 ;PELE;ciip .lh;9;12;
 ;EMAIL;l"`ec zaezk;T;50;
 ;EMAIL1;g"ldpd l"`ec zaezk;T;50;
 ;IFHBMAIL;l"`ecl zipeayg gelyl m`d;B;
 ;COMP;dxag;T;30;
 ;HBNOW;ziciin zipeayg `ivedl m`d;B;
 ;ROLE;ciwtz;T;20;
 ;ORDLIST;zepnfd zniyx  qitcdl dti`;S(LBPRN);
 ;ORDCONT;zepnfd okez qitcdl m`d;S(LBPRN);
 ;BIGTM;dlecb zqtcnl gelyn.z qitcdl m`d;B;
 ;CHKTZ;.f.z wecal m`d;B;
 ;TMBLIMH;mixign `ll gelyn.z qitcdl m`d;B;
 Q  ;
 ;
LBPRN ;
 ;1;xewna wx qitcdl;
 ;2;wzrdae xewna qitcdl;
 ;0;qitcdl `l;
 Q  ;
 ;
INIT0 ;
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRM1")
 ;
 N A,GL,N,IND
 N VRMCITY S VRMCITY=$$^W4MAIN("VRMCITY") K @VRMCITY
 S GL=$$^W4GL("P1IR")
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S IND=$$INVH^%L1FRM(A)
 .S @VRMCITY@(IND)=A
 Q
 ;
 ;
INIT ;
 N GL,N,IND
 N VRM S VRM=$$^W4MAIN("VRM") K @VRM
 S GL=$$^W4GL("LKH")
 S N=999 F  S N=$O(@GL@(N)) Q:N=""  D
 .S IND=N
 .I $G(%ARG("SORT")) S IND=$$ABC(N)
 .S @VRM@(IND)=N
 Q
 ;
ABC(N) ;
 S GL=$$^W4GL("LKH")
 N NM S NM=$$LKH^W4L(N)
 Q $$^W4ABCIND(N,NM)
 ;
SETVL(PRM) ;
 S RKV=$P(PRM,";") I RKV="" Q "NOTRKV"
 S LK=$P(PRM,";",2) I LK="" Q "NOTCUST"
 I '$$DC^W4L(LK) Q "WRONGCUST"
 S VL=$$INVH^%L1FRM($P(PRM,";",3))
 D PUT^W4L(LK,VL,RKV)
 Q 1
 
 
