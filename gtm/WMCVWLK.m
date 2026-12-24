WMCVWLK(CLCOD) ; [ 09.02.15 13:51 ] [ 08.02.15 13:59 ] [ 06.02.15 10:35 ]
 N (JB,%ARG,CLCOD) ;
 ;
 S HZM=$$GETP^%W1PRM("HZM") Q:HZM=""
 ;
 S FUNC="open"
 N I,OK S OK=0
 S SH=$O(@$$^W4TMPORD@(99999),-1)
 I SH>1 F I=SH-1:1:1 I $$CDST^W3HZMST(JB,I)=$$MYCHECK^W4PRM S OK=1 Q
 I OK S FUNC="join"
 ;
 D PUT^%W3DEB("WMCVWLK","HZM=HZM&FUNC=FUNC&CLCOD=CLCOD")
 D MNGTBL^WMCHFUNC(HZM,FUNC,CLCOD)
 ;
 N OK
 S OK=$$^WMCINF(HZM,CLCOD)
 I OK,FUNC="open" D
 .S @$$^W4TMPORD@("MYCH","CLIENT")=CLCOD
 ;
 ;;S RES=$$^WMCINF(HZM,CLCOD)
 ;
 D TMP^WMCINF
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" "
 W " style=""width:100%;height:100%"">",!
 ;
 I $D(@TMP)<10 D  G END
 .W "<br><br><br><br><br>",!
 .W "<span style=""color:red;font-family:Arial;font-size:"_$$^W3FSZ(20)_""">"
 . W $$^%W1DICT("NODATA!")
 .W "</span>",!
 .
 .W "<script>",!
 .  ;;W "MsgI(""NODATA!"")",!
 .  W "Sleep(2)",!
 .  W "Back()",!
 .W "</script>",!
 ;
 W " <table id=""vwlkTbl"" >",!
  S N="" F  S N=$O(@TMP@(N)) Q:N=""  I N D
  .S A=$G(^(N))
  .W "<tr>"
  . W "<td>"
  .  W $$H2U^%L1FRM(A)
  . W "</td>",!
  .W "</tr>",!
 W " </table>",!
 ;
 W "<br><br>",!
 ;
 D BUTTONS
 ;
END ;
 W "</div>",!
 Q
 ;
 ;
BUTTONS ;
 I 'OK S CLCOD=""
 W "  <table width=""30%"" "
 W ">",!
  W "<tr>"
   W " <td>",!
    W " <input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""" "
    W " style=""color:green"" "
    W " onClick=""Submit('"_CLCOD_"')"" >",!
   W " </td>",!
   W " <td>",!
    W "<input type=""button"" value="""_$$^%W1DICT("BACK")_""" "
    W " style=""color:red"" "
    W " onClick=""Back()"" >",!
   W "  </td>",!
  W "</tr>",!
 W "</table>",!
 Q
