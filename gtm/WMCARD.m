WMCARD ;  [ 01.11.15 17:56 ] [ 09.10.15 10:49 ] [ 16.09.15 10:00 ]
 N (JB,%ARG,%REM)
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S (MPCARD,MPNAME1)=""
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" style=""width:98%;height:98%;border:2px solid grey"" >",!
  ;
  I $L($G(%ARG("HD"))) D
  .D ^%L1WEBHD(%ARG("HD"))
  ;
  W "<table style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"" width=""60%"" cellpadding=""20px"" align=""center"" >",!
   ;
   D CARD
   ;
  W "<tr>"
    W "<td>"
    D ^W4BTN("SUBMIT","Sbm()","green")
    W "</td>",!
    ;;W "<td>&nbsp;</td>"
    N PROC S PROC="WmClose()"
    I $$^WMPARAM("ORD") S PROC="Back()"
    W "<td>"
    D ^W4BTN("BACK",PROC,"red")
    W "</td>"
   W "</tr>",!
  W "</table>",!
 W "</div>",!
 Q
 ;
 ;
CARD ;
 W "<tr>"
  W "<td colspan=""3"">"
   W "<span style=""color:brown"">"_$$^%W1DICT("MOVECARD")_"</span>"
   W "<br>"
   W "<input type=""text"" size=""50"" id=""card"" "
   W " onClick=""Sel(this)"" "
   W " onKeyPress=""OnKeyPress(event)"" "
   W " style=""font-size:"_$$^W3FSZ(12)_""">"
   W "<br><br>"
   S %ARG("NODOT")=1
   D ^W4NUMKB("card",50)
  W "</td>"
 W "</tr>"
 ;
 W "<tr>"
  W "<td colspan=""3"">"
   W "<span style=""color:brown"">"_$$^%W1DICT("PINCODE")_"</span>"
   W "<br>"
   W "<input type=""text"" size=""4"" id=""pincd"" "
   W " onClick=""Sel(this)"" "
   W " onKeyPress=""OnKeyPress(event)"" "
   W " style=""font-size:"_$$^W3FSZ(12)_""">"
   W "<br><br>"
   S %ARG("NODOT")=1
   D ^W4NUMKB("pincd",4)
  W "</td>"
 W "</tr>"
 Q
 ;
SUM ;
 W "<tr>"
   W "<td colspan=""3"">"
    W "<span style=""color:brown"">"_$$^%W1DICT("TYPESUM")_"</span>"
   W "<br>"
   W "<input type=""text"" size=""8"" id=""sum"" "
   W " onClick=""this.select()"" "
   W " style=""font-size:"_$$^W3FSZ(14)_""">"
   W "<br><br>"
   D ^W4NUMKB("sum",8)
  W "</td>",!
 W "</tr>",!
 Q
 ;
 ;
SBM(M1STR) ;
 N (JB,%ARG,%REM,M1STR)
 ;
 S MPCARD=$P(M1STR,";")
 S PINCD=$P(M1STR,";",2)
 ;S ARM=0
 ;S SEC=$P($H,",",2)#60
 ;I SEC-START>1 S ARM=1
 ;I START<60,SEC>0 S ARM=1
 ;
 S ARM=+PINCD
 D PUT^%W3DEB("WMCARD-SBM","M1STR=M1STR")
 ;
 D SET^WMPARAM("MPCARD",MPCARD)
 D SET^WMPARAM("MPARM",ARM)
 ;
 I $$^WMPARAM("BALANCE") D  G:$$ERR(RES) ER G END
 .S RES=$$^WMGETINF
 .
 I $$^WMPARAM("STATUS") D  G:$$ERR(RES) ER G END
 .S RES=$$^WMGETDET
 .
 ;;I $$^WMPARAM("INITCARD") S M1LKH=""
 I $$^WMPARAM("INITCARD") D CLEAR^WMANS("WMCARD") G END
 ;
 S RES=$$SNDCRD^WMGETDET(MPCARD,ARM)
 I $$ERR(RES) G ER
 ;
 I $$^WMPARAM("ORD") D ^WMCLRINV($$GETP^%W1PRM("HZM"),$$^W4TMPORD)
 ;
 D CLEAR^WMANS("WMCARD")
 ;
 I $$^WMPARAM("ORD") D
 .S @$$^W4TMPORD@("MP","CARD")=MPCARD
 .S @$$^W4TMPORD@("MP","NAME")=MPNAME
 .S @$$^W4TMPORD@("NEW")=$H
 ;
 I $$^WMPARAM("ORD")="PAY" D
 .D SET^WMANS("MP","CARDNUMBER",MPCARD)
 ;
END ;
 Q 0
 ;
 ;
ER ;
 D SET^WMPARAM("MPCARD","")
 D SET^WMPARAM("MPARM","")
 I RES'["\" Q RES_"\"_$$^WMGM(RES,$G(ERR))
 Q RES
 ;
 ;
ANS(COD,RKV)
 Q $$^WMANS(COD,RKV)
 ;
MSG(MSG) ;
 Q $$CLWEB^%L1FRM(MSG)
 ;
INIT ;
 D ^W3CSS
 D ^W4CSS
 D KILL^%W1PRM("KBRKVTO")
 Q
 ;
CLRMPCARD ;
 D SET^WMPARAM("MPCARD","")
 D SET^WMPARAM("MPARM","")
 Q
 ;
ERR(RES)
 I $P($G(RES),"\")=0 Q 0
 Q 1
