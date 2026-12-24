W4ORDVBT ; [ 23.08.26 14:41 ] [ 24.06.25 14:12 ] [ 16.12.24 11:06 ] 
 N (JB,%ARG,%REM)
 I '$D(JB) S JB=+$G(%ARG("JB"))
 S ORD=$G(%ARG("ORD")) Q:'ORD
 S PR800=$$GET^%W1PRM("PR800")
 ;
 H .2
 D NOSELECT^%W1JS
 W "<div align="""_$S($$^%W1DIR="LTR":"right",1:"left")_""">",!
 ;
 W "<table dir="""_$$^%W1DIR_""" "
 W " style=""position:absolute;top:0;left:0;width:100%;height:98%;border-top:1px groove "_$$BRDCLR^W4BGBODY_""""
 W " class=""hdord"" "
 W " id=""TblBot"""
 W ">",!
 ;
 W "<tr "
 W " >",!
 ;
 W "<td>",!
  W "<table width=""100%"" height=""100%"" class=""hdord"" >",!
   W "<tr>",!
   ;
   W "<td>"
   N AHUZ S AHUZ=+$$HNHAH^W4HZMST(ORD)
   I $J($$TOTHN^W4HZORD(ORD)*AHUZ*.01,0,0)'=$J($$HNH^W4HZMST(ORD),0,0) D
   .S AHUZ=""
   W $$^%W1DICT("DISC",$S(AHUZ:AHUZ_"%",1:" "))_" : "
   I 'AHUZ D
   .W "<span style=""font-size:"_$$^W3FSZ(7)_""">[ "
   . W $$^%W1DICT("PRESSONFIELDFORDETAILS")_" ]"
   .W "</span>"
   W "<br />",!
   W "<input type=""text"" name=""discont"" id=""iddiscont"" size=7 "
    W "dir=""LTR"" class=""botinp"" readonly=""readonly"" "
    W " "_$$^W4TOUCH_"=""ShowDisc()"" "
    W " style=""color:red"" value="""_$J($$HNHALL^W4HZMST(ORD),2,2)_"""/>",!
    I $$^W4CLOSE(ORD),$$HNHALL^W4HZMST(ORD) D
    .W "&nbsp;<img src=""w3ask2.png"" "_$$^W4TOUCH_"=""ShowDisc()"" />"
   W "</td>",!
   ;
   I $G(@$$^W4PRM@("SHOWDSIT")) D
   .W "<td>"
   .W $$^%W1DICT("DISCITTOT"),"<br>"
   .W "<input type=""text"" name=""discit"" id=""iddiscit"" size=7 "
   . W "dir=""LTR"" class=""botinp"" readonly=""readonly"" "
   . W " style=""color:red"" value="""_$J($$DISCIT^W4HZMST(ORD),2,2)_"""/>",!
   .W "</td>"
   ;
   I $G(@$$^W4PRM@("SHOWQNIT")) D
   .W "<td>"
   .W $$^%W1DICT("QNITEMS"),"<br>"
   .W "<input type=""text"" name=""qnit"" id=""idqnit"" size=7 "
   . W "dir=""LTR"" class=""botinp"" readonly=""readonly"" "
   . N TOTQN S TOTQN=$$TOTQN^W4HZMST(ORD) I TOTQN["." S TOTQN=$J(TOTQN,2,2)
   . W " style=""color:red"" value="""_TOTQN_"""/>",!
   .W "</td>"
   ; 
   W "<td>"
   N DMSAH S DMSAH=$J($$DMSAH^W4HZMST(ORD),2,2)
   I $J($$TOTORD^W4ORDVW(ORD)*DMSAH*.01,1,1)'=$J($$DMSH^W4HZMST(ORD),1,1) D
   .S DMSAH=" "
   I 'DMSAH S DMSAH=" "
   ;
   I DMSAH,DMSAH'["%" S DMSAH=DMSAH_"%"
   W $$^%W1DICT("DLVPAYPER",DMSAH)_" :<br />",!
   W "<input type=""text"" name=""dlvpay"" id=""iddlvpay"" "
    W "readonly=""readonly"" size=7 dir=""LTR"" class=""botinp"" "
    W "value="""_$J($$DMSH^W4HZMST(ORD),2,2)_"""/>",!
   W "</td>",!
   ;
   W "<td align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >"
    W $$^%W1DICT("TOPAYMENT")_" :<br />"
   W "<input type=""text"" name=""sum"" id=""idsum"" readonly=""readonly"" "
    W "size=""7"" dir=""LTR"" class=""botinp"" "
    D
    .N TSHL,TSHL1 S TSHL=$$TSHL^W4HZMST(ORD)
    .D ^W4OPNORD(ORD)
    .I '$$^W4CLOSE(ORD) D
    ..S TSHL1=$$TOTORD^W4HZMST(ORD)
    ..I +TSHL'=+TSHL1 S TSHL=TSHL1 D PUT^W4HZMST(ORD,"TSHL",$J(TSHL1,2,2))
    .W "value="""_$J(TSHL,2,2)_""" />",!
   W "</td>",!
   ;
   N SHUL1 S SHUL1=$$SSHUL^W4HZMST(ORD)+$$ODEF^W4HZMST(ORD)
   S ITRA=$$ITRA^W4HZMST(ORD)
   S CODTS=$$CODTS^W4HZMST(ORD)
   ;
   W "<td align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >"
    W $$^%W1DICT("PAID")_" : "
    I '(SHUL1+$$SHULA^W4HZMST(ORD)),ITRA,CODTS D
    .W "<span style=""font-size:"_$$^W3FSZ(10)_""" >"
    .W " [ "_$$^%W1DICT($$PAYMKIND(CODTS))_" ] </span>"
    W "<br>" 
    W "<input type=""text"" name=""shul"" id=""idshul"" readonly=""readonly"" "
     W "size=""7"" dir=""LTR"" class=""botinp"" value="""_$J(SHUL1,2,2)_""" />",!
   W "</td>",!
   ;
   W "<td align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >"
    W $$^%W1DICT("CREDIT")_" :<br />"
   W "<input type=""text"" name=""shula"" id=""idshula"" "
    W "readonly=""readonly"" size=""7"" dir=""LTR"" class=""botinp"" "
    W "value="""_$J($$SHULA^W4HZMST(ORD),2,2)_""" />",!
   W "</td>",!
   ;
   I $$TIP^W4HZMST(ORD) D
   .W "<td align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >"
   . W $$^%W1DICT("TIP")_" :<br />"
   .W "<input type=""text"" name=""tip"" id=""idtip"" readonly=""readonly"" "
   . W "size=""7"" dir=""LTR"" class=""botinp"" "
   . W "value="""_$J($$TIP^W4HZMST(ORD),2,2)_""" />",!
   .W "</td>",!
   ;
   I $$ODEF^W4HZMST(ORD) D
   .W "<td align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >"
   . W $$^%W1DICT("ODEF")_" :<br />"
   .W "<input type=""text"" name=""odef"" id=""idodef"" readonly=""readonly"" "
   . W "size=""7"" dir=""LTR"" class=""botinp"" "
   . W "value="""_$J($$ODEF^W4HZMST(ORD),2,2)_""" />",!
   .W "</td>",!
   ;
   I $$ITRARL^W4HZMST(ORD) D
   .W "<td align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >"
   . W $$^%W1DICT("ITRA")_" :<br />"
   .W "<input type=""text"" name=""itra"" id=""iditra"" readonly=""readonly"" "
   . W "size=""7"" dir=""LTR"" class=""botinp"" "
   . ;;W "value="""_$J($$ITRARL^W4HZMST(ORD),2,2)_""" />",!
   . W "value="""_$J($$ITRA^W4HZMST(ORD),2,2)_""" />",! ; -- 16/12/24 ( WAS ITRARL)
   .W "</td>",!
  W "</tr></table>",!
  ;
 W "</td>"
 W "</tr></table>",!
 ;
 W "</div>",!
 Q
 ;
PAYMKIND(VT) ; 
 Q $$PAYMKIND^W4PAYBT(VT)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
