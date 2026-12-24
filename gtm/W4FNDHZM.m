W4FNDHZM ; [ 20.04.26 15:25 ] [ 10.02.26 10:35 ] [ 15.06.22 13:58 ] 
 N (JB,%ARG,%REM) D ^W4IN
 N TDWIDTH,TDALIGN,TDDIR
 ;
 D CLRCOPY^W4MENU
 ;
 N MSD S MSD=$$GET^%W1PRM("MSD")
 ;
 D ^%W1HD("FINDORDER")
 ;
 D PUT^%W3DEB("W3FNDLK","MSD=MSD")
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>",!
 ;
 W "<span style=""color:red;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
  W $$^%W1DICT("INPUTORDERDETAILSFORSEARCH")
 W "</span>",!
 ;
 W "<br><br>",!
 W "<button "_$$^W4TOUCH_"='FindDlvOrder()' style=""font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("FINDDLVORDER")_"</button>",!
 W "<br><br>",!
 ;
 S WD=80 I $$1024^W4WDSCR S WD=90
 I $$^W4TABLET=2 G TBLPHONE
 ;
 W "<table border=""0"" style=""border:solid;border-style:groove;border-color:#eaeaea;cellpadding:10;background-color:white;color:black"" width="""_WD_"%"" border=0 dir="""_$$^%W1DIR_""" >",!
 D PCLINE
 ;
 ;
 W "<tr>"
  W "<td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("ORDERNUMBER")_"</td>",!
  W "<td>"
   W $$NBSP^%L1FRM(3)
   W "<input id=""order"" type=""text"" maxlength=""9"" size=""9"" >",!
  W "</td>",!
  ;
  D TDR
   W $$^%W1DICT("TABLEORCUSTOMNUMBER")
  W "</td>"
  W "<td "_$$^%W1ALIGN_">"_$$NBSP^%L1FRM(3)
  W " <input type=""text"" id=""NMB"" size=""11"" > "
  W " &nbsp;<img id=""filter"" src=""w3filter.jpg"" "
  W " onClick=""FindCust()"" >",!
  W "</td>" 
 W "</tr>",!
 ;
 W "<tr>"
  D TDR
   W $$^%W1DICT("MEDATE")
  W "</td>"
  W "<td "_$$^%W1ALIGN_" style=""padding-right:10px"">"
   D ^%W1DAT("MEDAT",$G(P1DZ))
  W "</td>"
  D TDR
   W $$^%W1DICT("TODATE")
  W "</td>"
  W "<td style=""padding-right:10px"">"
   ;;S %W1DAT("NODAY")=""
   D ^%W1DAT("ADDAT",$G(P1DZ))
  W "</td>"
 W "</tr>",!
 ;
 W "<tr>",! 
  D TDR
   W $$^%W1DICT("FROMSUM")
  W "</td>"
  D TDL
   W "<input type=""text"" id=""MESUM"" onClick=""this.select()"" size=""7"" value=""-999999"" > "
   W $$NBSP^%L1FRM(2)
  W "</td>"
  D TDR
   W $$^%W1DICT("TOSUM")
  W "</td>"
  D TDL
   W "<input type=""text"" id=""ADSUM"" onClick=""this.select()"" size=""7"" value=""999999"" >"
   W $$NBSP^%L1FRM(4)
  W "</td>"
 W "</tr>",!
 ;
 W "<tr>"
  D TDR
   W $$^%W1DICT("CREDITCARD4")
  W "</td>"
  D TDL
   W "<input type=""text"" id=""NCA"" size=""17"" maxlength=""19"" >"
   W $$NBSP^%L1FRM(3)
  W "</td>"
  W "<td>&nbsp;</td>"
 W "</tr>",! 
  ;
  ;
 D PCLINE
 W "</table>",!
 W "</div>",!
 ;
 W "<br>",!
 W "<div align=""center"">",!
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"" width=""20%"" cellpadding=""10"">",!
 W " <tr style=""height:60px;background-color:white;cursor:pointer"" >",!
  D BTN^W3ORDDET("rbtfind",$$^%W1DICT("SEARCHORDER"),"FindOrd()","background-color:green;color:white;font-size:18")
  D BTN^W3ORDDET("rbtback",$$^%W1DICT("BACK"),"Back()","background-color:red;color:white;font-size:18")
 W " </tr>",!
 W "</table>",!
 ;
 W "</div>",!
 Q
 ;
TELB D TD W "&nbsp;"_$$^%W1DICT("TEL")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("TELB",100,12,"LTR")
 Q
PELE D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"</td>"
 W "<td>&nbsp;" D INP("PELE",100,12,"LTR")
 Q
NAME D TD W "&nbsp;"_$$^%W1DICT("NAME")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("NAME",160,30,$$^%W1DIR)
 Q
COMP D TD W "&nbsp;"_$$^%W1DICT("COMPANYNAME")_"</td>"
 W "<td>&nbsp;" D INP("COMP",160,30,$$^%W1DIR)
 Q
 ;
TD ;
 W "<td "_$S($D(TDWIDTH):" width="""_TDWIDTH_"""",1:"")
 I $D(TDDIR) W " dir="""_TDDIR_""""
 I $D(TDSPAN) W " colspan="""_TDSPAN_""""
 I $D(TDALIGN) W " align="""_TDALIGN_""""
 I '$D(TDALIGN) W " align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""""
 W " >",!
 K TDSPAN,TDWIDTH,TDALIGN,TDDIR
 Q
 ;
INP(RKV,WD,SIZE,DIR) ;
 D
 .W "<input type=""text"" maxlength="""_SIZE_""""
 .W " style=""width:"_WD
 .I $$^%W1DIR="RTL" W ";text-align:right"
 .W """"
 .W " dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""""
 .
 .W $$INPBGCOLOR^W3ORDDET
 .
 .W " />"
 W "</td>",!
 Q
 ;
PCLINE ;
 W "<tr><td colspan=""4"">&nbsp;</td></tr>",!
 Q
 ;
TDR ;
 W "<td "_$$INV^%W1ALIGN_" >"
 Q
 ;
TDL ;
 W "<td style=""direction:ltr;text-align:right"" >"
 Q
 ;
SHOW(N) ; 
 Q 1 
 ;
SETPRM(PRM) ;
 N VP S VP="FNDORD"
 D PRS^%L1FRM(PRM,"NMB;MEDAT;ADDAT;MESUM;ADSUM;NCA",";")
 D KILL^W4TMPANS(VP)
 D PUT^W4TMPANS(VP,"MEDATE",MEDAT)
 D PUT^W4TMPANS(VP,"ADDATE",ADDAT)
 D PUT^W4TMPANS(VP,"CREDITCARDNUMBER",NCA)
 D PUT^W4TMPANS(VP,"HZMLK","")
 D PUT^W4TMPANS(VP,"FROMSUM",MESUM)
 D PUT^W4TMPANS(VP,"UNTILSUM",ADSUM)
 ;
 I NMB D
 .D PUT^W4TMPANS(VP,"FROMTABLE",NMB)
 .D PUT^W4TMPANS(VP,"UNTILTABLE",NMB)
 ;
 I 'NMB D
 .D PUT^W4TMPANS(VP,"FROMTABLE","")
 .D PUT^W4TMPANS(VP,"UNTILTABLE",99999999999)
 ;
 D PUT^W4TMPANS(VP,"KINDOFORDER","")
 D PUT^W4TMPANS(VP,"KINDOFPAYMENT","")
 Q 1
 ;
 ; 
TBLPHONE ; 
 W "<table border=""0"" style=""border:solid;border-style:groove;border-color:#eaeaea;cellpadding:10;background-color:white;color:black"" width="""_WD_"%"" border=0 dir="""_$$^%W1DIR_""" >",!
 D PCLINE
 ;
 W "<tr>"
  W "<td "_$$INV^%W1ALIGN_" width=""50%"" >"_$$^%W1DICT("ORDERNUMBER")_"</td>",!
  W "<td>"
   W $$NBSP^%L1FRM(3)
   W "<input id=""order"" type=""text"" maxlength=""9"" size=""9"" >"
  W "</td>",!
 W "</tr>",!
  ;
 W "<tr>" 
  D TDR
   W $$^%W1DICT("TABLEORCUSTOMNUMBER")
  W "</td>"
  W "<td "_$$^%W1ALIGN_">" W $$NBSP^%L1FRM(2)
  W " <input type=""text"" id=""NMB"" size=""11"" > "
  W " &nbsp;<img id=""filter"" src=""w3filter.jpg"" "
  W " onClick=""FindCust()"" >",!
  W "</td>" 
 W "</tr>",!
 ;
 W "<tr>"   W "&nbsp;"
  D TDR
   W $$^%W1DICT("MEDATE")
  W "</td>"
  W "<td "_$$^%W1ALIGN_" >"
   W $$NBSP^%L1FRM(3)
   D ^%W1DAT("MEDAT",$G(P1DZ))
  W "</td>"
  W "</tr>",! 
  ;
  W "<tr>"
  D TDR
   W $$^%W1DICT("TODATE")
  W "</td>"
  W "<td>"
   ;;S %W1DAT("NODAY")=""
   W $$NBSP^%L1FRM(3)
   D ^%W1DAT("ADDAT",$G(P1DZ))
  W "</td>"
 W "</tr>",!
 ;
 W "<tr>"
  D TDR
   W $$^%W1DICT("FROMSUM")
  W "</td>"
  D TDL
   W $$NBSP^%L1FRM(3)
   W "<input type=""text"" id=""MESUM"" onClick=""this.select()"" size=""7"" value=""-999999"" > "
   W "&nbsp;&nbsp;"
  W "</td>"
  W "</tr>"
  ;
  W "<tr>"
  D TDR
   W $$^%W1DICT("TOSUM")
  W "</td>"
  D TDL
   W "<input type=""text"" id=""ADSUM"" onClick=""this.select()"" size=""7"" value=""999999"" >"
   W $$NBSP^%L1FRM(3)
  W "</td>"
 W "</tr>",!
 ;
 W "<tr>"
  D TDR
   W $$^%W1DICT("CREDITCARD4")
  W "</td>"
  D TDL
   W "<input type=""text"" id=""NCA"" size=""17"" maxlength=""19"" >"
   W $$NBSP^%L1FRM(3)
  W "</td>"
  W "<td>&nbsp;</td>"
 W "</tr>",! 
  ;
  ;
 D PCLINE
 W "</table>",!
 W "</div>",!
 ;
 W "<br><br>",!
 W "<div align=""center"">",!
 W "<table dir="""_$$^%W1DIR_""" border=""1"" width=""20%"" cellpadding=""10"" >",!
 W " <tr style=""height:"_$$^W4KF(60)_"px;background-color:white;cursor:pointer"" >",!
  D BTN^W3ORDDET("rbtfind",$$^%W1DICT("SEARCHORDER"),"FindOrd()","background-color:green;color:white;font-size:"_$$^W3FSZ(16)_"""")
  D BTN^W3ORDDET("rbtback",$$^%W1DICT("BACK"),"Back()","background-color:red;color:white;font-size:"_$$^W3FSZ(16)_"""")
 W " </tr>",!
 W "</table>",!
 ;
 W "</div>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
