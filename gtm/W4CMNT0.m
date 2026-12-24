W4CMNT(TXT) ; [ 08.03.14 10:57 ] [ 07.03.14 20:03 ] [ 26.11.13 13:07 ]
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
 W "<div align=""center"" id=""cmtid"" >",!
 W "<table width=""100%"" dir="""_$$^%W1DIR_""">",!
  W "<tr><td align=""center"" class=""rkvhd"" >"_$$H2U^%L1FRM($G(HD))_"</td></tr>"
  ;
  S FIRST=$$LAST^W4MENUBT($$UR^W4MENUBT)
  W "<tr>"
   W "<td align=""center"">"
    W "<table border=""1"" width=""100%"" dir="""_$$^%W1DIR_""">",!
    S N=FIRST F I=1:1:5 S N=$O(@TMPEZH@(N)) Q:N=""  D
    .N CDC S CDC=$G(^(N)) Q:'CDC
    .D SETLAST^W4MENUBT($$UR^W4MENUBT,N)
    .N HG S HG=50 I $$^W4SMALL,'$$^W4SIMUL S HG=110
    .W "<tr height="""_HG_"px"">",!
    .D CMNT(CDC)
    .W "</tr>",!
    W "</table>",!
   W "</td>"
  W "</tr>",!
 I N="" D SETLAST^W4MENUBT($$UR^W4MENUBT,"END")
 ;
  ;;W "<tr><td>&nbsp;</td></tr>",!
  W "<tr>"
   W "<td><table width=""100%""><tr>"
    W "<td align=""center"" width=""33%"">"
    W "<input type=""button"" style=""font-size:"_$$^W3FSZ(18)_";color:black;width:100%"" value="""_$$^%W1DICT("DOWN")_""" onMouseUp=""PageDown()"" />"
    W "</td>"
    W "<td align=""center"">"
    W "<input type=""button"" style=""font-size:"_$$^W3FSZ(18)_";color:red;width:100%"" value="""_$$^%W1DICT("BACK")_""" onMouseUp=""Back()"" />"
    W "</td>"
    W "<td align=""center"">"
    W "<input type=""button"" style=""font-size:"_$$^W3FSZ(18)_";color:black;width:100%"" value="""_$$^%W1DICT("UP")_""" onMouseUp=""PageUp()"" />"
    W "</td>"
   W "</tr></table></td>"
  W "</tr>",!
  ;
  ;
  W "<tr>"
   W "<td><table width=""100%""><tr>"
    W "<td align=""center"" width=""50%"">"
    W "<input type=""button"" style=""font-size:"_$$^W3FSZ(18)_";color:green;width:100%"" value="""_$$^%W1DICT("NEWTXT")_""" onMouseUp=""NewTxt()"" />"
    W "</td>"
    W "<td align=""center"">"
    W "<input type=""button"" style=""font-size:"_$$^W3FSZ(18)_";color:red;width:100%"" value="""_$$^%W1DICT("ERASETXT")_""" onMouseUp=""ClickCmnt('NO;"_$G(%ARG("SHID"))_";"_LV_";"_CD_"')"" />"
    W "</td>"
   W "</tr></table></td>"
  W "</tr>",!
  ;
 W "</table>",!
 W "</div>",!
 Q
 ;
CMNT(N) ; -- INPUT: N - COMMENT CODE, CD - ITEM CODE , LV - ITEM LEVEL
 ;                  %ARG("SHID") - "LV"_LV_<NOM ST>
 W "<td class=""cmnt"""
 I $G(SPAN) W " colspan="""_SPAN_""""
 W " onMouseDown=""this.style.backgroundColor='gray'"""
 N SHID S SHID=$G(%ARG("SHID"))
 N PRM S PRM=N_";"_SHID_";"_LV_";"_CD
 N PROC S PROC="ClickCmnt('"_PRM_"')"""
 N NTXT S NTXT=$$TXTNEXT^W4HZORD(SHID)
 I $$CDC^W3HZMST(NTXT) S PROC="WhatToDo('"_PRM_"')"
 W " onMouseUp=""this.style.backgroundColor='#eaeaea';"_PROC_""" "
 W ">"
 W $$H2U^%L1FRM($$CMNTXT(N))
 W "</td>"
 Q
 ;
SBM(CDCMNT) ;
 D PUT^%W3DEB("W4CMNT-SBM","CDCMNT=CDCMNT")
 N OK S OK=0
 N SHID S SHID=$P(CDCMNT,";",2)
 N LV S LV=$P(CDCMNT,";",3)
 N PRT S PRT=$P(CDCMNT,";",4)
 S CDCMNT=$P(CDCMNT,";")
 ;
 D KILLTMPCI^W4MENUBT(+$$UR^W4MENUBT)
 D SETUR^W4MENUBT(+$$UR^W4MENUBT)
 ;
 Q $$SETCMNT("CDCMNT",CDCMNT_";;0;"_PRT,CDCMNT,SHID,LV,PRT)
 ;
 ;
SETCMNT(IND,CONT,CDCMNT,SHID,LV,PRT) ;
 N W4AIN,CMNT S W4AIN=$$^W4AIN
 D PUT^%W3DEB("W4CMNT-SETCMNT","IND=IND & CONT=CONT & SHID=SHID & LV=LV & PRT=PRT & W4AIN=W4AIN")
 N TMPORD D TMPORD^W4HZORD
 N LI S LI=0
 ;
 I SHID'["LV"!(LV>0) D  I OK Q OK ; -- NOT EDIT
 .I $L(PRT),LV=0,$$TSF^W4HZPRTN(PRT)<1,W4AIN D  Q
 ..D PUT^%W1PRM(IND,CONT)
 ..N STPAR S STPAR=$$CNWEB^%L1FRM($$GETP^%W1PRM("STPAR4"))
 ..D NEWST^W4HZTSF(STPAR,1)
 ..D SBR^W4HZTSF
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
 ..N UR S UR=$$UR^W4MENUBT
 ..N TMPTFUR D TMPTFUR^W4HZTSF(UR)
 ..N I,OKI S OKI=0
 ..F I=1:1 Q:'$D(@TMPTFUR@(I))  I $P($G(^(I)),"~")=PRT S OKI=I Q
 ..Q:'OKI
 ..N CMNTX
 ..I IND="CDCMNT" D
 ...S CMNTX=$$SPA^%L1FRM($$CMNTXT(CDCMNT)) Q:CMNTX=""
 ...S @TMPTFUR@(OKI,"CMNT")=PRT_"-C"_CDCMNT_"~"_$$CLR(CMNTX)
 ..I IND="CMNT" D
 ...S CMNT=CONT
 ...I '$$NOCMNT(CMNT) S @TMPTFUR@(OKI,"CMNT")=PRT_"-C0~"_$$CLR(CMNT) Q
 ...I $$NOCMNT(CMNT) K @TMPTFUR@(OKI,"CMNT")
 ..S OK=3
 ;
 ;
 I SHID["LV" D  I LI="" Q -2.1  ; --- EDIT SIMPLE LINE
 .S LI=$$FINDSH^W4HZORD(SHID) Q:LI=""
 .I $P($G(@TMPORD@(LI+1)),"~",2)'["-C",CDCMNT'="NO" D
 ..D ADD^%L1GSEQ(TMPORD,LI+1,"",1)
 ;
 I '$G(LI),W4AIN Q 1
 ;
 I '$G(LI) S LI=$O(@TMPORD@(99999),-1)
 ;
 N A S A=$G(@TMPORD@(+LI))
 N CD,CMNT S CD=$P(A,"~",2)
 I CD'?1N.N.".".N Q -2.2
 ;
 I CDCMNT="NO" D  Q 1
 .I $P($G(@TMPORD@(LI+1)),"~",2)["-C" D
 ..D ^W4DELST(TMPORD,LI+1)
 ;
 S CMNT=CONT
 I IND="CDCMNT" S CMNT=$$SPA^%L1FRM($$CMNTXT(CDCMNT))
 I IND="CMNT" S CMNT=$$SPA^%L1FRM(CONT)
 I $L($G(CMNT)) D
 .S @TMPORD@(LI+1)="1~"_CD_"-C"_CDCMNT_"~"_$$CLR(CMNT)
 Q 1
 ;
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
