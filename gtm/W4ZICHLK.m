W4ZICHLK(HZM) ; [ 16.12.26 14:35 ] [ 15.12.26 14:35 ] [ 04.10.26 16:32 ] 
 N (JB,%ARG,HZM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<span style=""font-size:"_$$^W3FSZ(16)_";color:"_$$^W4GETCLR("PAYFG","brown")_""">",!
   W $$^%W1DICT("REFUNDTABLE4ORDER",HZM)
  W "</span>",! 
  W "<br><br>",!
  ;
  ;
  W "<table id =""TblZic"" border=""1"" width=""80%"" cellpadding=0 cellspacing=0>",!
   W "<tr height="""_$$^W4KF(40)_"px"">",!
     W "<th>"
      W $$^%W1DICT("SUM")
     W "</th>"
     W "<th>"
      W $$^%W1DICT("KINDOFPAYMENT")
     W "</th>"
     W "<th>"
      W $$^%W1DICT("PREVREFUND")
     W "</th>"
     W "<th>"
      W $$^%W1DICT("ITRA2REFUND")
     W "</th>"
     W "<th>"
      W $$^%W1DICT("REFUND")
     W "</th>"
     W "<th>"
      W $$^%W1DICT("MESSAGEERROR")
     W "</th>"
   W "</tr>",!
   ;
   S VT="" F  S VT=$O(@$$^W4ORD@(HZM,"CB",VT)) Q:VT=""  D
   .I VT'="MZ",VT'="V" Q
   .S NOM="" F  S NOM=$O(@$$^W4ORD@(HZM,"CB",VT,NOM)) Q:NOM=""  D
   ..S AN=$G(^(NOM)) 
   ..N SUM,ZICPREV,VTNAME
   ..S (SUM,ZICPREV)=0,VTNAME=""
   ..S TRID=$$GET^W4GTVCH(HZM,NOM,VT,"TRID") Q:'TRID
   ..
   ..I VT="MZ" D
   ... S SUM=$P(AN,"*"),ZICPREV=$P(AN,"*",8),VTNAME="CASH"
   ..I VT="V" D
   ... S SUM=$P(AN,"*",7),ZICPREV=$P(AN,"*",34),VTNAME="CRCARD"
   ..
   ..Q:'SUM
   ..
   ..W "<tr>",!
   .. W "<td>" 
   ..  W $J(SUM,2,2)
   .. W "</td>" 
   ..
   .. W "<td>" 
   ..  W $$^%W1DICT(VTNAME)
   .. W "</td>" 
   ..
   .. W "<td>" 
   ..  W $J(ZICPREV,2,2)
   .. W "</td>" 
   ..
   .. W "<td id=""itra2zic_"_VT_"_"_NOM_""">" 
   ..  W $J(SUM-ZICPREV,2,2)
   .. W "</td>" 
   ..
   .. W "<td align=""center"">" 
   ..  W "<input type=""text"" size=""8"" id=""zic_"_VT_"_"_NOM_""" "
   ..   W " onFocus=""SetFocus(this)"" "
   ..   W " onChange=""ChkZic(this)"" "
   ..   ;;W " onClick=""this.select()"""
   ..  W "style=""font-size:"_$$^W3FSZ(14)_""">",!
   .. W "</td>" 
   ..
   .. W "<td align=""center"" >" 
   ..  W "<input type=""text"" size=""50"" id=""msger_"_VT_"_"_NOM_""" "
   ..  W " readonly=""readonly"" "
   ..  W " style=""background-color:lightgrey"" font-size:"_$$^W3FSZ(14)_""">",!
   .. W "</td>" 
   ..W "</tr>",!
   ;
  W "</table>",!
  ;
  W "<p>&nbsp;</p>",! 
  D ^W4SBMBCK
  ;
  W "<div id=""divbut1"" dir=""LTR"" style=""position:absolute;top:85%;height:60px;left:10%;width:80%"">"
   D ^W4NUMKB("",19)
  W "</div>",!
 W "</div>",!
 Q
 ;
 ;
SBM(PRM) ;
 N (JB,%ARG,PRM)
 K MT
 S ORD=$$GETP^%W1PRM("HZM")
 I 'ORD Q "ORDERNOTDEFINRD"
 ;
 S SIBA1=$$GET^W4TMPANS("ZIC","CAUSEZIC")
 I SIBA1[":" S SIBA1=$P(SIBA1,":",3)
 S MNL=$$GET^W4TMPANS("ZIC","WHOSUBMIT")
 S PRM=$E(PRM,1,$L(PRM)-1)
 ;
 S ^AA("W4ZICHLK-SBM","PRM")=PRM ; ***
 S ^AA("W4ZICHLK-SBM","MNL")=MNL ; ***
 S ^AA("W4ZICHLK-SBM","SIBA1")=SIBA1 ; ***
 ;
 S STRES="",ERR=1
 ;
 F I=1:1:$L(PRM,"^") D
 .S A=$P(PRM,"^",I)
 .S IND=$P(A,"~")
 .S VL=$P(A,"~",2) I 'VL Q
 .S VT=$P(IND,"_",2) I VT="" Q
 .S NOM=$P(IND,"_",3) I 'NOM Q
 .S ST=$G(@$$^W4ORD@(ORD,"CB",VT,NOM))
 .S ER=1
 .
 .S ^AA("W4ZICHLK-SBM","VL"_I)=VL
 .S ^AA("W4ZICHLK-SBM","VT"_I)=VT
 .
 .I VT="MZ" D  Q
 ..S RES=$$^W4MZZIC(ORD,0,VL,SIBA1,MNL,NOM)
 ..S STRES=STRES_RES_"^"
 ..S ^AA("W4ZICHLK-SBM","MZ","RES")=RES ; ***
 ..I 'RES S ER=$P(RES,"~",3),ERR=0 Q
 ..S $P(@$$^W4ORD@(ORD,"CB",VT,NOM),"*",8)=$P($G(@$$^W4ORD@(ORD,"CB",VT,NOM)),"*",8)+VL
 ..I VL<0 S VL=-VL
 ..S MT("MZ",$O(MT("MZ",999),-1)+1)=-VL
 ..D SETZIC(ORD,VT,VL)
 .
 .I VT="V" D  Q
 ..N A S A=$G(@$$^W4ORD@(ORD,"CB",VT,NOM))
 ..N A1 S A1=$P(A,"*",1,2)
 ..S $P(A1,"*",4)=51
 ..S $P(A1,"*",5)=1
 ..I VL<0 S VL=-VL
 ..S $P(A1,"*",6)=-VL
 ..S $P(A1,"*",7)=-VL
 ..S MT("V",$O(MT("V",999),-1)+1)=A1
 ..D SETZIC(ORD,VT,VL)
 ;
 S STRES=$E(STRES,1,$L(STRES)-1)
 Q ERR_"^"_STRES
 ;
 ;
SETZIC(ORD,VT,VL)
 N HD,STZIC,CDZIC,NMZIC
 S CDZIC=$G(@$$^W4PRM@("CDZIC"),3955)
 S NMZIC=$G(@$$^W4PRM@("NMZIC"),"LOCALREFUND")
 S HD=$$NMB^W4HZMST(ORD)_"~"_$$NAME^W4HZMST(ORD)
 K @$$^W4TMPORD
 S @$$^W4TMPORD=HD
 S STZIC="0~"_CDZIC_"~"_NMZIC_"~1~"_-VL
 I $G(MNL) S $P(STZIC,"~",7)=$$^W4NAME(MNL)_" ici lr lhea"
 S $P(STZIC,"~",12)="@@"
 S @$$^W4TMPORD@(1)=STZIC
 ;
 S HZMZIC=$$^W4NEWHZ(JB,-1,1)
 ;
 I HZMZIC<0 S ERR=0,STRES="0~"_HZMZIC_"~ERROR "_HZMZIC Q
 ;
 D
 .M @$$^W4ORD@(HZMZIC,"CB")=MT
 .D ^W4T(HZMZIC)
 .D ^W4PCHB(HZMZIC,1)
 .D SETCLOSE^W4HZMST(HZMZIC)
 .Q
 ;
 I VT="V",$D(MT("V"))>9 D
 .S TRID=$$GET^W4GTVCH(ORD,NOM,VT,"TRID")
 .S RES=$$ZIC2SITE^W4PAYCA(ORD,HZMZIC,"V",NOM,TRID,VL,SIBA1,MNL)
 .S STRES=STRES_RES_"^"
 .
 .I 'RES D  Q
 ..S ER=$P(RES,"~",3),ERR=0
 ..N %ARG S %ARG("DELDEL")=1 D ^W4HZBIT(HZMZIC)
 .
 .S $P(@$$^W4ORD@(ORD,"CB",VT,NOM),"*",34)=$P($G(@$$^W4ORD@(ORD,"CB",VT,NOM)),"*",34)+VL
 ;
 Q:'RES
 ;
 S @$$^W4GL("W4ZIC")@(ORD,HZMZIC)=-VL
 S @$$^W4GL("W4ZICI")@(HZMZIC)=ORD
 ;
 I $J($$SUMZIC^W4PUTHZ(ORD),1,1)=$J($$TSHL^W4HZMST(ORD),1,1) D
 .S @$$^W4GL("P1DEL")@(ORD)=HZMZIC
 .S @$$^W4GL("P1DELI")@(HZMZIC)=ORD
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
