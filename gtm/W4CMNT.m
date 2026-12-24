W4CMNT(TXT) ; [ 12.11.24 18:38 ] [ 25.07.22 11:43 ] [ 19.03.22 10:54 ] 
 N (JB,TXT,%ARG,%REM)
 Q:'$G(JB)
 I $G(%ARG("ADDCHN")) D ^W4ADDCHN Q
 ;
 Q:$G(TXT)=""
 D PUT^%W3DEB("W4CMNT","TXT=TXT")
 S TXT=$$CNWEB^%L1FRM(TXT)
 S LV=$P(TXT,"~",1) Q:LV=""
 S CD=$P(TXT,"~",2) Q:CD=""
 S HD=$P(TXT,"~",3)
 I CD,HD="" S HD=$$SHEM^W4P(CD)
 ;
 I $G(%ARG("FIRST")) D
 .K @$$^W4MAIN("TMPEZH")
 .I $D(@$$^W4GL("P1EZH")@(CD))>9 D  Q
 ..N N S N="" F  S N=$O(@$$^W4GL("P1EZH")@(CD,N)) Q:N=""  D
 ...N NP S NP=$G(^(N)) D SETHR(N,NP)
 .N SUG S SUG=$$SUG^W4P(CD) Q:'SUG
 .N N S N="" F  S N=$O(@$$^W4GL("P1EZHK")@(SUG,N)) Q:N=""  D
 ..N NP S NP=$G(^(N)) D SETHR(N,NP)
 ;
 D KB
 Q
 ;
 ;
SETHR(N,NP) ;
 D TMPEZH
 I 'NP S NP=$O(@TMPEZH@(9999),-1)+1
 I $D(@TMPEZH@(NP)) D
 .N NP1 S NP1=NP
 .F  S NP1=NP1+1 Q:'$D(@TMPEZH@(NP1))
 .S NP=NP1
 S @TMPEZH@(NP)=N
 Q
 ;
KB ;
 D NOSELECT^%W1JS
 D TMPEZH
 W "<div class=""rkvhd"" align=""center"">"_$$H2U^%L1FRM($G(HD))_"</div>"
 ;
 N TOP1,TOP2 S TOP1=40,HG=420,WD=300,LEFT="40px"
 I $$SMALL^W4SMALL S HG=650,WD=460,LEFT="20px",TOP1=60
 I $$^W4TABLET=2 S HG=800,WD=660,LEFT="130px",TOP1=100
 I $$GRITVW^W4PRM S LEFT="27%"
 I $$CMNTMUCH S WD="90%",LEFT="5%"
 ;
 W "<div align=""center"" id=""cmtid"" "
  ;;I '$$^W4OPNWND D
  .W "style=""left:"_LEFT_";top:"_TOP1_"px;height:"_HG_"px;width:"_WD_"px;position:absolute;overflow:auto"" "
  W " >",!
  ;
  I '$$CMNTMUCH D TBCMNT1
  I $$CMNTMUCH D TBCMNT2
  ;
  W "</div>",!
  ;
  W "<br>",!
  ;
  D DIVBUT
 Q
 ;
 ;
TBCMNT1 ;
  W "<table class=""tblbut"" cellspacing=""5px"" cellpadding="""_$S($$^W4TABLET=2:10,1:5)_"px"" "
   W " width="""_$$WDTB_""" "
   W " border=""0"" dir="""_$$^%W1DIR_""" align=""center"">",!
   S N="" F  S N=$O(@TMPEZH@(N)) Q:N=""  D
   .N CDC S CDC=$G(^(N)) Q:'CDC  Q:'$L($$CMNTXT(CDC))
   .N HG S HG=50 I $$SMALL^W4SMALL!($$^W4TABLET=2),'$$^W4SIMUL S HG=100
   .W "<tr height="""_HG_"px"">",!
   .D CMNT(CDC)
   .W "</tr>",!
  W "</table>",!
 Q
 ;
 ;
TBCMNT2 ;
  N I S I=0
  W "<table class=""tblbut"" cellspacing=""5px"" cellpadding="""_$S($$^W4TABLET=2:10,1:5)_"px"" "
   W " width=""96%"" "
   W " border=""0"" dir="""_$$^%W1DIR_""" align=""center"">",!
   S N="" F  S N=$O(@TMPEZH@(N)) Q:N=""  D
   .N CDC S CDC=$G(^(N)) Q:'CDC  Q:'$L($$CMNTXT(CDC))
   .S I=I+1
   .N HG S HG=40
   .I I#3=1 W "<tr height="""_HG_"px"">",!
   .;;N HG S HG=40
   .N WDTD S WDTD="33%"
   .D CMNT(CDC)
   .I (I#3)=0 W "</tr>",!
  W "</table>",!
 Q
 ;
 ;
CMNT(N) ; -- INPUT: N - COMMENT CODE, CD - ITEM CODE , LV - ITEM LEVEL
 ;                  %ARG("SHID") - "LV"_LV_<NOM ST>
 W "<td class=""cmnt"" align=""center"" "
 I $G(SPAN) W " colspan="""_SPAN_""""
 I $G(WDTD) W " width="""_WDTD_""" "
 W " onMouseDown=""this.style.backgroundColor='gray'"""
 N SHID S SHID=$G(%ARG("SHID"))
 N PRM S PRM=N_";"_SHID_";"_LV_";"_CD
 N PROC S PROC="ClickCmnt('"_PRM_"')"""
 S UR=+$$UR^W4MENU
 ;
 I UR=2!(UR=4)!(SHID["LV") D
 .N NTXT S NTXT=$$TXTNEXT^W4HZORD(SHID)
 .I $$CDC^W3HZMST(NTXT) S PROC="WhatToDo('"_PRM_"')"
 ;
 I UR=3!(UR=5),SHID'["LV" D
 .N TMPTFUR D TMPTFUR^W4HZTSF(UR)
 .N OKI S OKI=$$FINDTMPPRT(+UR,CD)
 .I OKI,$D(@TMPTFUR@(OKI,"CMNT")) S PROC="WhatToDo('"_PRM_"')"
 ;
 W " "_$$^W4TOUCH_"=""this.style.backgroundColor='#eaeaea';"_PROC_""" "
 W ">"
 W $$H2U^%L1FRM($$CMNTXT(N))
 W "</td>"
 Q
 ;
CMNTMUCH(STAM)
 I $$SMALL^W4SMALL Q 0
 I $$^W4TABLET Q 0
 ;
 N N,I S I=0
 S N="" F  S N=$O(@TMPEZH@(N)) Q:N=""  D
 .N CDC S CDC=$G(^(N)) Q:'CDC  Q:'$L($$CMNTXT(CDC))
 .S I=I+1
 I I>6 Q 1
 Q 0
 ;
SBM(CDCMNT) ;
 D PUT^%W3DEB("W4CMNT-SBM","CDCMNT=CDCMNT")
 N OK S OK=0
 N SHID S SHID=$P(CDCMNT,";",2)
 N LV S LV=$P(CDCMNT,";",3)
 N PRT S PRT=$P(CDCMNT,";",4)
 S CDCMNT=$P(CDCMNT,";")
 N UR
 D RESTUR^W4SCASK ; *** 09/03/2014
 S UR=+$$UR^W4MENU
 ;
 D KILLTMPCI^W4MENU(UR)
 D SETUR^W4MENU(UR)
 ;
 Q $$SETCMNT("CDCMNT",CDCMNT_";;0;"_PRT,CDCMNT,SHID,LV,PRT)
 ;
 ;
SETCMNT(IND,CONT,CDCMNT,SHID,LV,PRT) ;
 N W4AIN,CMNT S W4AIN=$$^W4AIN
 D PUT^%W3DEB("W4CMNT-SETCMNT","IND=IND & CONT=CONT & W4AIN=W4AIN & SHID=SHID & LV=LV & PRT=PRT & W4AIN=W4AIN")
 N TMPORD D TMPORD^W4HZORD
 I $$^W6 D KILL^%W1PRM("CMNTW6")
 ;
 N LI S LI=0
 ;
 N UR S UR=$$UR^W4MENU
 D PUT^%W3DEB("W4CMNT-SETCMNT","UR=UR")
 ;
 I SHID'["LV"!(LV>0&(+UR=3!(+UR=5))) D  I OK Q OK ; -- 31/12/17 UR>2
 .I $L(PRT),LV=0,$$TSF^W4HZPRTN(PRT)<1,W4AIN D  Q
 ..D PUT^%W1PRM(IND,CONT)
 ..N STPAR S STPAR=$$CNWEB^%L1FRM($$GETP^%W1PRM("STPAR4"))
 ..D PUT^%W3DEB("W4CMNT-SETCMNT","STPAR=STPAR")
 ..D NEWST^W4HZTSF(STPAR,1)
 ..D SBR^W4HZTSF(STPAR,1)
 ..S OK=1
 .
 .I $L(PRT),LV=0,$$^W4EZAT(PRT),'W4AIN D  Q
 ..I IND="CDCMNT" D
 ...S CMNT=$$SPA^%L1FRM($$CMNTXT(CDCMNT))
 ...D PUT^%W1PRM("COMMENT0","1~"_PRT_"-C"_CDCMNT_"~"_$$CLR(CMNT))
 ..I IND="CMNT" D
 ...S CMNT=CONT
 ...D PUT^%W1PRM("COMMENT0","1~"_PRT_"-C0~"_$$CLR(CMNT))
 ..S OK=2
 .
 .I $L(PRT),LV=0,$$TSF^W4HZPRTN(PRT)'<1 D  Q
 ..D PUT^%W1PRM(IND,CONT)
 ..S OK=2
 .
 .I $L(PRT),PRT'["C",LV>0 D  ; '$$TSF^W4HZPRTN(PRT) OR ADD-S NOT MUST
 ..N UR S UR=$$UR^W4MENU
 ..N TMPTFUR D TMPTFUR^W4HZTSF(UR)
 ..N OKI S OKI=$$FINDTMPPRT(UR,PRT)
 ..D PUT^%W3DEB("W4CMNT-SETCMNT","OKI=OKI & UR=UR")
 ..Q:'OKI
 ..N CMNTX
 ..
 ..I IND="CDCMNT" D  ; -- COMMENT'S COD FROM COMMENTS TABLE
 ...S CMNTX=$$SPA^%L1FRM($$CMNTXT(CDCMNT)) Q:CMNTX=""
 ...S @TMPTFUR@(OKI,"CMNT")=PRT_"-C"_CDCMNT_"~"_$$CLR(CMNTX)
 ..
 ..I IND="CMNT" D
 ...S CMNT=CONT
 ...I '$$NOCMNT(CMNT) S @TMPTFUR@(OKI,"CMNT")=PRT_"-C0~"_$$CLR(CMNT) Q
 ...I $$NOCMNT(CMNT) K @TMPTFUR@(OKI,"CMNT")
 ..
 ..;;S RES=$$SETGR^W4HZTSF(SHID)
 ..S OK=3
 ;
 ;
 I SHID["LV" D  I LI="" Q -2.1  ; --- EDIT SIMPLE LINE
 .S LI=$$FINDSH^W4HZORD(SHID) Q:LI=""
 .I $$^W6,$L($G(CONT)) D PUT^%W1PRM("CMNTW6",$$INVH^%L1FRM(CONT)) Q
 .I $P($G(@TMPORD@(LI+1)),"~",2)'["-C",CDCMNT'="NO" D
 ..D ADD^%L1GSEQ(TMPORD,LI+1,"",1)
 ;
 I SHID["LV",$$^W6,$L($G(CONT)),LI Q 1  ; *** 07/06/21
 ;
 I '$G(LI),W4AIN Q 1
 ;
 I '$G(LI) S LI=$O(@TMPORD@(99999),-1)
 ;
 N A S A=$G(@TMPORD@(+LI))
 N CD,CMNT S CD=$P(A,"~",2)
 ;
 N LI1 S LI1=LI+1
 I $$CDC(CD) S LI1=LI
 ;
 D PUT^%W3DEB("W4CMNT-SETCMNT","CD=CD & LI1=LI1")
 ;
 I '$$ISNUM^%L1FRM(CD),'$$CDC(CD) Q -2.2
 ;
 I CDCMNT="NO" D  Q 1
 .I $$CDSTC^W3HZMST(JB,LI1) D
 ..D ^W4DELST(TMPORD,LI1)
 ;
 S CMNT=CONT
 ;
 I IND="CDCMNT" S CMNT=$$SPA^%L1FRM($$CMNTXT(CDCMNT))
 I IND="CMNT" S CMNT=$$SPA^%L1FRM(CONT)
 ;
 I $L($G(CMNT)),'$$CDC(CD) D
 .S @TMPORD@(LI1)="1~"_CD_"-C"_CDCMNT_"~"_$$CLR(CMNT)
 ;
 I $L($G(CMNT)),$$CDC(CD) D
 .S @TMPORD@(LI1)="1~"_+CD_"-C0~"_$$CLR(CMNT)_" "_$P($G(@TMPORD@(LI1)),"~",3)
 ;
 N TARA S TARA=$$TARA(CMNT)*.001
 I TARA D
 .N LV S LV=$P($G(@TMPORD@(LI)),"~",1)
 .N QN S QN=$P($G(@TMPORD@(LI)),"~",5)
 .I LV!'QN Q
 .I QN["[" D  Q
 ..N QN0 S QN0=$P($P(QN,"[",2),"]")
 ..S QN0=$$SPA^%L1FRM(QN0)
 ..N QNT S QNT=$P(QN0,"-",2),QN0=$P(QN0,"-")
 ..S QN=(QN0-TARA)_" ["_QN0_"-"_TARA_"]"
 ..S $P(@TMPORD@(LI),"~",5)=QN
 .
 .S QN=(QN-TARA)_" ["_QN_"-"_TARA_"]"
 .S $P(@TMPORD@(LI),"~",5)=QN
 Q 1
 ;
 ;
CDC(CD)
 Q CD["-C"
 ;
CMNTXT(CDCMNT) ;
 Q $G(@$$^W4GL("P1CODH")@(CDCMNT))
 ;
TMPEZH ;
 S TMPEZH=$$^W4MAIN("TMPEZH")
 Q
 ;
NOCMNT(CMNT)
 I CMNT="NO"!(CMNT="") Q 1
 Q 0
 ;
CLR(CMNT) ;
 Q $$RPL^%L1FRM(CMNT,"[]","")
 ;
FINDTMPPRT(UR,PRT) ;
 N TMPTFUR D TMPTFUR^W4HZTSF(UR)
 N I,OKI S OKI=0
 F I=1:1 Q:'$D(@TMPTFUR@(I))  I $P($P($G(^(I)),"~"),"-")=PRT S OKI=I Q
 Q OKI
 ;
DIVBUT ;
 W "<div align=""center"" "
  ;;I '$$^W4OPNWND W "style=""position:absolute;left:"_LEFT_";top:"_(TOP1+HG+10)_"px;width:"_WD_"px"" "
 W ">",!
  W "<table width=""80%"" align=""center"" "
   I $$^W4TABLET=2 W "cellpadding=""10px"" "
  W ">"
    I $$SMALL^W4SMALL G SMALLDIVBUT
    W "<tr>"
     W "<td align=""center"">"
     W " <input type=""button"" style=""font-size:"_$$^W3FSZ(14)_";color:red;width:100%"" class=""btn"" value="""_$$^%W1DICT("CANCEL")_""" "_$$^W4TOUCH_"=""Back()"" />"
     W "</td>"
     W "<td align=""center"">"
     W " <input type=""button"" style=""font-size:"_$$^W3FSZ(14)_";color:green;width:100%"" class=""btn"" value="""_$$^%W1DICT("NEWTXT")_""" "_$$^W4TOUCH_"=""NewTxt()"" />"
     W "</td>"
     W "<td align=""center"">"
     W " <input type=""button"" style=""font-size:"_$$^W3FSZ(14)_";color:red;width:100%"" class=""btn"" value="""_$$^%W1DICT("NOCOMMENT")_""" "_$$^W4TOUCH_"=""ClickCmnt('NO;"_$G(%ARG("SHID"))_";"_LV_";"_CD_"')"" />"
     W "</td>"
    W "</tr>",!
   W "</table>",!
 W "</div>",!
 Q
 ;
SMALLDIVBUT ;
  W "<tr>"
  W "<td align=""center"">"
  W " <input type=""button"" style=""font-size:"_$$^W3FSZ(14)_";color:green;width:100%"" value="""_$$^%W1DICT("NEWTXT")_""" "_$$^W4TOUCH_"=""NewTxt()"" />"
  W "</td>"
  W "</tr>",!
  W "<tr><td>&nbsp;</td></tr>",!
  W "<tr>"
  W "<td align=""center"">"
  W " <input type=""button"" style=""font-size:"_$$^W3FSZ(14)_";color:red;width:100%"" value="""_$$^%W1DICT("ERASETXT")_""" "_$$^W4TOUCH_"=""ClickCmnt('NO;"_$G(%ARG("SHID"))_";"_LV_";"_CD_"')"" />"
  W "</td>"
  W "</tr>",!
  W "<tr><td>&nbsp;</td></tr>",!
  W "<tr>"
  W "<td align=""center"">"
  W " <input type=""button"" style=""font-size:"_$$^W3FSZ(14)_";color:red;width:100%"" value="""_$$^%W1DICT("BACK")_""" "_$$^W4TOUCH_"=""Back()"" />"
  W "</td>"
  W "</tr>",!
  W "</table>",!
 W "</div>",!
 Q
 ;
WDTB(STAM) ; 
 Q "60%"
 ;
 I $$^W4OPNWND Q "60%"
 Q "100%"
 ;
CMNMUCH(TX) ; 
 N I S I=0
 N CD S CD=$P(TX,"~",2) I CD="" Q 0
 I $D(@$$^W4GL("P1EZH")@(CD))>9 D  Q I
 .N N S N="" F  S N=$O(@$$^W4GL("P1EZH")@(CD,N)) Q:N=""  D
 ..S I=I+1
 ;
 N SUG S SUG=$$SUG^W4P(CD) Q:'SUG
 N N S N="" F  S N=$O(@$$^W4GL("P1EZHK")@(SUG,N)) Q:N=""  D
 .S I=I+1
 Q I
 ;
TARA(CMNT) ;
 I CMNT["dxh zegt" Q $$NUMBER(CMNT)
 I CMNT["dfix` zzgtd" Q $$NUMBER(CMNT)
 Q ""
 ; 
NUMBER(CMNT) ; 
 N NMB S NMB=""
 N J,PRNMB S J=0,PRNMB=0
CYCN S J=J+1
 I $E(CMNT,J)?1N S PRNMB=1,NMB=NMB_$E(CMNT,J)
 I $E(CMNT,J)'?1N,PRNMB Q NMB
 I J>$L(CMNT) Q NMB 
 G CYCN 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
