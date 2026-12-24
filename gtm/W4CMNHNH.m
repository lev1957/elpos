W4CMNHNH ; [ 12.12.21 19:02 ] [ 04.08.17 11:51 ] [ 01.03.15 08:59 ] 
 N (JB,%ARG,%REM)
 Q:'$G(JB)
 S HD=$$^%W1DICT("CAUSEDISC")
 D KB
 Q
 ;
KB ;
 D NOSELECT^%W1JS
 W "<div align=""center"" id=""cmtid"" >",!
 W "<table width=""100%"" dir="""_$$^%W1DIR_""">",!
  W "<tr><td align=""center"" class=""rkvhd"" >"_$G(HD)_"</td></tr>"
  ;
  S FIRST=$$LAST^W4MENUBT(1)
  W "<tr>"
   W "<td align=""center"">"
    W "<table border=""1"" width=""100%"" dir="""_$$^%W1DIR_""">",!
    S N=FIRST F I=1:1:9 S N=$O(@$$^W4GL("P1SHNH")@(N)) Q:N=""  D
    .D SETLAST^W4MENUBT(1,N)
    .W "<tr height="""_$$^W4KF(50)_"px"">",!
    .D CMNT(N)
    .W "</tr>",!
    W "</table>",!
   W "</td>"
  W "</tr>",!
  I N="" D SETLAST^W4MENUBT(1,"END")
 ;
  ;
  I '$$NOFREECAUSE^W4PRM D FREETXTBTN
  ;
 W "</table>",!
 W "</div>",!
 Q
 ;
CMNT(N) ;
 W "<td class=""cmnt"""
 I $G(SPAN) W " colspan="""_SPAN_""""
 W " onMouseDown=""this.style.backgroundColor='gray'"""
 W " "_$$^W4TOUCH_"=""this.style.backgroundColor='#eaeaea';ClickCmnt('"_N_"')"""
 W ">"
 W $$H2U^%L1FRM($$CMNTXT(N))
 W "</td>"
 Q
 ;
SBM(CDCMNT) ;
 N HZM S HZM=$$GET^%W1PRM("HZM")
 N OK S OK=0
 N CMNT S CMNT=$$CMNTXT($$CLEAR^%L1FRM(CDCMNT))
 D SETCMHN(HZM,CMNT_"::"_CDCMNT)
 Q 1
 ;
CMNTXT(CDCMNT) ;
 Q $G(@$$^W4GL("P1SHNH")@(CDCMNT))
 ;
SETCMHN(HZM,CMNT)
 N WHO S WHO=$$GET^W4TMPPAY(6,"WHOSUBMIT")
 I $$DOP^W4NAME(WHO)="00000",$$PSWDRG^W4PRM S WHO=$$DOP^W4NAME($$GETP^%W1PRM("MNL"))
 ;;S ^AA("W4CMNHNH","WHO")=WHO
 N CDCMNT
 I CMNT["::" S CDCMNT=$P(CMNT,"::",2),CMNT=$P(CMNT,"::")
 D SETIND^W4HZMST(HZM,"HNH1",$$LASTIND^W4HZMST(HZM,"HNH1"),CMNT,5)
 I $G(CDCMNT) D SETIND^W4HZMST(HZM,"HNH1",$$LASTIND^W4HZMST(HZM,"HNH1"),CDCMNT,6)
 I WHO'="",WHO'="00000" D SETIND^W4HZMST(HZM,"HNH1",$$LASTIND^W4HZMST(HZM,"HNH1"),WHO,3)
 D PUT^W4TMPPAY(6,"WHOSUBMIT","")
 I $$ITRA^W4HZMST(HZM)<.05&($$TSHL^W4HZMST(HZM)>0)!($$ITRA^W4HZMST(HZM)>-.05&($$TSHL^W4HZMST(HZM)<0)) D
 .D ^W4T(HZM,1)
 Q
 ;
FREETXTBTN ;
 W "<tr><td>&nbsp;</td></tr>",!
 W "<tr>"
  W "<td><table width=""100%""><tr>"
   W "<td align=""center"" width=""50%"">"
    W "<input type=""button"" "
    W "style=""font-size:"_$$^W3FSZ(18)_";color:green;width:100%"" "
    W "value="""_$$^%W1DICT("NEWTXT")_""" "_$$^W4TOUCH_"=""NewTxt()"" >"
   W "</td>"
  W "</tr></table></td>"
 W "</tr>",!
 Q
 
 
 
 
 
