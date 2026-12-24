WMCCLSTB ; [ 08.02.15 10:14 ] [ 07.02.15 15:32 ] [
 N (JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 W "<br>"
 W "<span style=""font-size:"_$$^W3FSZ(18)_""">",!
  W $$^%W1DICT("CLOSEMYCHECKWAITERCALLS")
 W "</span>",!
 W "<br><br>",!
 W "<table cellspacing=""0"" id=""Tbl"" "
  W " cellpadding=""10px"" "
  W "style=""width:40%;font-size:"_$$^W3FSZ(18)_""" border=""1"" "
 W ">",!
  W "<tr style=""height:60px"">"
   W "<th width=""30%"">"
    W $$^%W1DICT("SHULHAN")
   W "</th>",!
   W "<th>"
    W $$^%W1DICT("WAITER")
   W "</th>"
  W "</tr>",!
  N A
  S N="" F  S N=$O(@$$WTR^WMCGL@(N)) Q:N=""  D
  .S A=$G(^(N))
  .W "<tr "_$$^W4TOUCH_"=""ClickTbl('"_N_"',this)"" "
  .W " style=""height:60px"
  .I $D(@$$WTR^WMCGL@(N,"CUR")) W ";background-color:yellow"
  .W """ "
  .W ">",!
  . W "<td align=""center"" >"
  .  W N
  . W "</td>"
  . W "<td>"
  .  W $S(A="":"&nbsp;",1:$$H2U^%L1FRM($$^W4NAME(A)))
  . W "</td>"
  .W "</tr>",!
  ;
  W "</table>",!
  W "<br>",!
  D SBMBCK
  W "</div>",!
  Q
  ;
CLRCUR ;
 N N S N="" F  S N=$O(@$$WTR^WMCGL@(N)) Q:N=""  K ^(N,"CUR")
 Q
 ;
SETWTR(PRM)
 N NMB,WTR
 S NMB=$P(PRM,";") I 'NMB Q "0;TABLENUMBERNOTDEFINED"
 S WTR=$P(PRM,";",2) I 'WTR Q "0;WAITERNUMBERNOTDEFINED"
 D CLRCUR
 S @$$WTR^WMCGL@(NMB)=WTR
 S @$$WTR^WMCGL@(NMB,"CUR")=1
 Q 1
 ;
SUBMIT(STAM) ;
 N A,N,IND
 S N="" F  S N=$O(@$$WTR^WMCGL@(N)) Q:N=""  D
 .S A=$G(^(N)) Q:'A
 .S IND=+$H_$TR($J($P($H,",",2),5)," ",0)
 .S @$$WTRA^WMCGL@(IND,N)=A
 .K @$$WTR^WMCGL@(N)
 Q 1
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
