WMCCLO(DEL) ; [ 22.03.15 09:43 ] [ 17.02.15 17:32 ] [ 16.02.15 11:57 ]
 N (JB,%ARG,%REM,DEL)
 D PUT^%W3DEB("WMCCLORD","DEL=DEL")
 D KILL^%W1PRM("DELMYCH")
 I $G(DEL) D ^%W1PRM("DELMYCH",1)
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 W "<br>"
 W "<span style=""font-size:"_$$^W3FSZ(18)_""">",!
  S HD=$$^%W1DICT("CLOSEMYCHECKORDERS")
  I $G(DEL) S HD=$$^%W1DICT("DELETEMYCHECKORDERS")
  W HD,!
 W "</span>",!
 W "<br><br>",!
 ;
 W "<table cellspacing=""0"" id=""Tbl"" "
  W " cellpadding=""10px"" "
  W "style=""width:80%;font-size:"_$$^W3FSZ(18)_""" border=""1"" "
 W ">",!
  W "<tr style=""height:60px"">"
   W "<th>"
    W $$^%W1DICT("MYCHNUMBER")
   W "</th>",!
   W "<th>"
    W $$^%W1DICT("MYCHNAME")
   W "</th>",!
   W "<th>"
    W $$^%W1DICT("ORDER")
   W "</th>"
   W "<th>"
    W $$^%W1DICT("SHULHAN")
   W "</th>",!
   W "<th>"
    W $$^%W1DICT("WAITER")
   W "</th>"
   W "<th>"
    W $$^%W1DICT("TOPAY")
   W "</th>"
   W "<th>"
    W $$^%W1DICT("PAID")
   W "</th>"
   W "<th>"
    W $$^%W1DICT("ITRA")
   W "</th>"
   W "<th>"
    W $$^%W1DICT("SIGN")
   W "</th>"
  W "</tr>",!
  N A
  ;
  S TMP=$$TMP
  K @TMP
  M @TMP=@$$CL2HZ^WMCGL
  ;
  S N="" F  S N=$O(@TMP@(N)) Q:N=""  D
  .S A=$G(^(N))
  .S ORD=$P(A,"\")
  .S NM=$P(A,"\",2)
  .W "<tr"" "
  .W " style=""height:60px"
  .W """ "
  .W ">",!
  . W "<td align=""center"" >"
  .  W N
  . W "</td>"
  .
  . W "<td>"
  .  D
  .  .I NM="" W "&nbsp;" Q
  .  .W $$H2U^%L1FRM(NM),!
  . W "</td>"
  .
  . W "<td "_$$^W4TOUCH_"=""ShowOrd('"_ORD_"')"" style=""cursor:pointer"" >"
  .  W ORD,!
  . W "</td>"
  .
  . W "<td>",!
  .  W $$NMB^W4HZMST(ORD),!
  . W "</td>"
  .
  . W "<td>",!
  .  W $$H2U^%L1FRM($$^W4NAME($$MKBL^W4HZMST(ORD))),!
  . W "</td>"
  .
  . W "<td>",!
  .  W $J($$TSHL^W4HZMST(ORD),2,2),!
  . W "</td>"
  .
  . W "<td>",!
  .  W $J($$SSHUL^W4HZMST(ORD)+$$SHULA^W4HZMST(ORD),2,2),!
  . W "</td>"
  .
  . W "<td>",!
  .  W $J($$ITRA^W4HZMST(ORD),2,2),!
  . W "</td>"
  .
  . W "<td align=""center"">",!
  . W "  <label for=""chk"_N_""" "
  . W "   style=""width:100%;height:100%"" "
  . W "  </label>",!
  .  D CHKBOX(N)
  . W "</td>"
  .
  .W "</tr>",!
  W "</table>",!
  W "<br>",!
  D SBMBCK
  W "</div>",!
  Q
  ;
 ;
SET(CLN)
 I $G(CLN)="" Q "0;CLIENTNUMBERNOTDEFINED"
 I $G(@$$TMP@(CLN,"CLOSED")) K ^("CLOSED") Q -1
 S @$$TMP@(CLN,"CLOSED")=1
 Q 1
 ;
 ;
CLOSE(STAM) ;
 N A,N,IND,OK S OK=1
 S N="" F  S N=$O(@$$TMP@(N)) Q:N=""  S A=$G(^(N)) I $G(^(N,"CLOSED")) D
 .N A S A=$G(@$$TMP@(N))
 .N HZM S HZM=$P(A,"\")
 .I HZM="" S OK="0;ORDERNUMBERNOTDEFINED" Q
 .N FUNC S FUNC="close"
 .I $$GETP^%W1PRM("DELMYCH") D
 ..S FUNC="cancel" ;;D DELORD^WMCHFUNC(HZM,JB)
 ..N N1 S N1="" F  S N1=$O(@$$^W4ORD@(HZM,N1)) Q:N1=""  I N1 D
 ...N A1 S A1=$G(^(N1))
 ...N CD S CD=$P(A1,"\")
 ...I CD=$$MYCHECK^W4PRM D
 ....N CLN S CLN=$$SPA^%L1FRM($P(A1,"\",8))
 ....I CLN["[" S CLN=$$SPA^%L1FRM($P(CLN,"["))
 ....I CLN=N D
 .....S $P(A1,"\",1,3)="0\\""wi'v iin"" cew lehia"
 .....S @$$^W4ORD@(HZM,N1)=A1
 .....I $G(@$$^W4ORD@(HZM,"MYCH","CLIENT"))=CLN D
 ......K ^("CLIENT")
 ......S @$$^W4ORD@(HZM,"MYCH","CLIENTDEL",CLN)=$ZD($H,"DD.MM.YY  24:60")
 .
 .D MNGTBL^WMCHFUNC(HZM,FUNC,N)
 .D CLSCL(N)
 ;
 K @$$TMP
 Q OK
 ;
CLSCL(N) ;
 N IND S IND=$$^W4DZ
 S @$$CL2HZA^WMCGL@(IND,N)=@$$CL2HZ^WMCGL@(N)
 K @$$CL2HZ^WMCGL@(N)
 Q
 ;
SBMBCK ; ;
 W " <table dir="""_$$^%W1DIR_""" >",!
 W "  <tr>"
 W "   <td>"
        W "<input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""" "
        W ""_$$^W4TOUCH_"=""Submit()"" style=""color:green;width:120px"" "
 W "   </td>"
 W "   <td width=""120px"">&nbsp;</td>",!
 W "   <td>"
        W "<input type=""button"" value="""_$$^%W1DICT("BACK")_""" "
        W ""_$$^W4TOUCH_"=""Back()"" style=""color:red;width:120px"" "
 W "   </td>"
 W "  </tr>",!
 W " </table>",!
 Q
 ;
TMP(STAM) ;
 Q $$^W4MAIN("TMP")
 ;
CHKBOX(N) ;
 W "    <input type=""checkbox"" name=""chk"" id=""chk"_N_""" "
 I $$CHK(N) D
 .W " checked=""checked"" "
 W " onClick=""ClickTbl('"_N_"')"" "
 W ">",!
 ;
 W "    <label for=""chk"_N_""" id=""lb"_N_""" name=""lb"" "
 W "     class=""bgbtn"" "
 W "     style=""cursor:pointer"">"
 D
 .I $$CHK(N) W $$SHOWV^W3CSM Q
 .W $$SHOWO^W3CSM
 W "    </label>",!
 Q
 ;
CHK(N) ;
 I $G(@$$TMP@(N,"CLOSED")) Q 1
 Q 0
