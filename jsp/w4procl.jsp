<%@ include file="w4proclfnd.jsp" %>

 var elold = ""

 function ClickOpenInvoices()
 {
  ShowRed()
  var cm=GetId("colmax")
  if ( cm !== null && cm !== undefined )
  { 
   if ( GetVl("openinv")=="1" )
    {
     cm.value=9999
    }
   else
    {
     var prm="w4procl.ClickOpenInvoices" 
     var max=<m:serverExec expr='W $$SHOWLAST^W4LHB' varName='PRM' varValue='prm' />
     cm.value=max
    }
  }

 }

 function ClickNpdtInvoices()
 {
  ShowRed()
  var cm=GetId("colmax")
  if ( cm !== null && cm !== undefined )
  { 
   if ( GetVl("npdt")=="1" )
    {
     cm.value=9999
    }
   else
    {
     var prm="w4procl.ClickNpdtInvoices" 
     var max=<m:serverExec expr='W $$SHOWLAST^W4LHB' varName='PRM' varValue='prm' />
     cm.value=max
    }
  }
 }

 function ClickOpenDeals()
 {
  var cm=GetId("colmax")
  if ( cm !== null && cm !== undefined )
  { 
   if ( GetVl("opendeal")=="1" )
    {
     cm.value=9999
    }
   else
    {
     var prm="w4procl.ClickOpenDeals" 
     var max=<m:serverExec expr='W $$SHOWLAST^W4LHB' varName='PRM' varValue='prm' />
     cm.value=max
    }
  }
 }

 function ShowKind()
 {
  var SHOWKIND=""
  var showkind=document.getElementsByName("showkind")

  for ( i=0 ; i< showkind.length ; i++ )
  {
   if ( showkind[i].checked ) { SHOWKIND=i+1 }
  }
  return SHOWKIND
 }

 function ShowRed()
 {
  var showel=GetId("ShowInvc")
  if ( showel !== null && showel !== undefined ) 
  {
   showel.style.backgroundColor="red"
   showel.style.color="yellow"
  }

  var showel=GetId("Show")
  if ( showel !== null && showel !== undefined ) 
  {
   showel.style.backgroundColor="red"
   showel.style.color="yellow"
  }
 }

 function OnClickShow()
 {
  ShowRed()

  var colmax=9999
  if ( GetVl("openinv")!=="1" )
  {
   colmax="<m:out expr='$$SHOWLAST^W4LHB' />"
  }
  var prm="w4procl.OnClickShow;"+ShowKind()
  prm=prm+";"+colmax
  prm=prm+";<m:out expr='$G(%ARG("CODE"))' />"
  prm=prm+";;;;<m:out expr='$G(%ARG("OPNINV"))' />"
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SHOWPRM^W4LHB(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  
  //GetId("tblprmtr").innerHTML=a
  GetId("tdprm").innerHTML=a
  if ( ShowKind() == 1 ) 
  {
    ShowInvoices()
    return
  }

  if ( ShowKind() == 2 ) GetId("MEDATIDdd").focus()
  if ( ShowKind() == 3 ) GetId("nomdoc").focus()
  if ( ShowKind() == 4 ) GetId("content").focus()
  if ( ShowKind() == 5 ) GetId("MESUM").focus()
 }

 function ShowInvoices(vd)
 {
  if ( typeof vd == 'undefined' ) vd=''
  //alert("ShowInvoices.vd="+vd)
  var SHOWKIND=ShowKind()

  <m:exec expr='I $G(%ARG("SORTSPK"))&($G(%ARG("SHOWKIND"))>1) S %ARG("COLMAX")=9999' />

  if ( SHOWKIND == 2 ) // date range
  {
   if ( Dat("MEDAT") == ".." ) { MsgA("DATENOTVALID") ; FocSelID("MEDATIDdd") ; return; }
   if ( Dat("ADDAT") == ".." ) { MsgA("DATENOTVALID") ; FocSelID("ADDATIDdd") ; return; }

   if ( !DatVld("MEDAT") ) { MsgA("DATENOTVALID") ; return; }
   if ( !DatVld("ADDAT") ) { MsgA("DATENOTVALID") ; return; }
  }

  var MEDAT=Dat("MEDAT")
  var ADDAT=Dat("ADDAT")

  var NOMDOC=GetVl("nomdoc")
  var CONTENT=ClrVl("content")

  if ( SHOWKIND == 3 ) // DOC NUMBER
  {
   if ( isNaN(NOMDOC) ) { MsgA("DATAINVALID") ; FocSelID("nomdoc") ; return; }
   if ( NOMDOC =="") { MsgA("DATAINVALID") ; FocSelID("nomdoc") ; return; }
  }

  SaveScrollY(self,"Y")
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&SPK")
  hrf=HrefWithoutPrmS(hrf,"&GROUP")
  hrf=HrefWithoutPrmS(hrf,"&DAT")
  hrf=HrefWithoutPrmS(hrf,"&OPNINV")
  hrf=HrefWithoutPrmS(hrf,"&NPDT")
  hrf=HrefWithoutPrmS(hrf,"&OPNDEAL")
  hrf=HrefWithoutPrmS(hrf,"&INVC")
  hrf=HrefWithoutPrmS(hrf,"&ORDKND")
  hrf=HrefWithoutPrmS(hrf,"&MEDAT")
  hrf=HrefWithoutPrmS(hrf,"&ADDAT")
  hrf=HrefWithoutPrmS(hrf,"&NOMDOC")
  hrf=HrefWithoutPrmS(hrf,"&SHOWKIND")
  hrf=HrefWithoutPrmS(hrf,"&COLMAX")
  hrf=HrefWithoutPrmS(hrf,"&CONTENT")
  hrf=HrefWithoutPrmS(hrf,"&GROUP")
  hrf=HrefWithoutPrmS(hrf,"&ALLDOCS")
  hrf=HrefWithoutPrmS(hrf,"&MESUM")
  hrf=HrefWithoutPrmS(hrf,"&ADSUM")
  hrf=HrefWithoutPrmS(hrf,"&SORTSPK")
  hrf=HrefWithoutPrmS(hrf,"&NOINVC")

  if ( vd !== "ITK" && vd !== "IHZ" )
  {
   if ( +GetVl("npdt") !== 1 )
   {
    hrf=hrf+"&OPNINV="+GetVl("openinv")
   }
   hrf=hrf+"&NPDT="+GetVl("npdt")

   if ( GetId("opendeal") !== null && GetId("opendeal") !== undefined )
   {
    hrf=hrf+"&OPNDEAL="+GetVl("opendeal")
   }

   var invc=0
   if (GetVl("autoinvc") == '1' ) invc=invc+1
   if (GetVl("arminvc") == '1' ) invc=invc+2
   if (GetVl("iteminvc") == '1' ) invc=invc+4
   if (GetVl("debetinvc") == '1' ) invc=invc+8
   if (GetVl("dealinvc") == '1' ) invc=invc+16

   hrf=hrf+"&INVC="+invc
  }

  if ( vd == "IHZ" )
  {
   var ordknd=0
   if (GetVl("openord") == '1' ) ordknd=ordknd+1
   if (GetVl("closedord") == '1' ) ordknd=ordknd+2
   if (GetVl("delord") == '1' ) ordknd=ordknd+4

   hrf=hrf+"&ORDKND="+ordknd
  }

  hrf=hrf+"&SHOWKIND="+SHOWKIND
  hrf=hrf+"&MEDAT="+MEDAT
  hrf=hrf+"&ADDAT="+ADDAT
  hrf=hrf+"&MESUM="+GetVl("MESUM")
  hrf=hrf+"&ADSUM="+GetVl("ADSUM")
  hrf=hrf+"&NOMDOC="+NOMDOC
  hrf=hrf+"&CONTENT="+CONTENT
  hrf=hrf+"&GROUP="+GetVl("group")

  var sortspk=GetId("sortspk")
  var noinvc=GetId("noinvc")

  var colmaxel=GetId("colmax")
  
  if ( sortspk !== null && sortspk !== undefined )
  {
   hrf=hrf+"&SORTSPK="+GetVl("sortspk")
  }

  if ( noinvc !== null && noinvc !== undefined )
  {
   hrf=hrf+"&NOINVC="+GetVl("noinvc")
  }

  hrf=hrf+"&COLMAX="+GetVl("colmax")

  <m:if expr='$$GETP^%W1PRM("PRKUP")?1N' >
   hrf=hrf+"&ALLDOCS="+GetVl("alldocs")
  </m:if>

  //alert("hrf="+hrf)

  self.location.replace(hrf)
 }

 function PrintInvoices(BACK)
 {
  if ( typeof BACK == 'undefined' ) BACK='HRFHB'
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&PRINT")
  PutHrf(BACK+"-S",hrf)
  self.location.replace(hrf+"&PRINT=1")
 }

 function ShowPayment(nom,view,winprm)
 {
  if ( typeof view=='undefined' ) view='0'
  if ( typeof winprm=='undefined' ) winprm=self

  var to="w4sppy.jsp?JB="+GetJB()+"&NOM="+nom
  if ( view == '1' ) { to=to+"&VIEWONLY=1" }

  if ( typeof winprm == 'string' )
  {
    ShowIfr(winprm,to)
    return
  }

  SaveScrollY(self,"Y")
  var hrf=HrefWithoutFirst(winprm)
  hrf=HrefWithoutPrmS(hrf,"&OPNPY")
  hrf=hrf+"&OPNPY="+GetVl("openpy")

  PutHrf("HRFHBPY",hrf)
  PutHrf("HRFPY",hrf)

  self.location.replace(to)
 }

 function ShowCustReport()
 {
  var cust=GetVl("custcd")
  if (!TestCode(cust,"TST")) {ShowPage("");return false; }

  PutHrf("REFBACK-S",HrefWithoutFirst(self))

  self.location.replace("w4dlkpask.jsp?JB="+GetJB()+"&FIRST=1&MELKH="+cust+"&ADLKH="+cust)
 }

 function ShowCustCard()
 {
  var cust=GetVl("custcd")
  //if (!TestCode(cust,"TST")) {ShowPage("");return false; }

  PutHrf("HRFB-S",HrefWithoutFirst(self))

  self.location.replace("w4custtb.jsp?JB="+GetJB()+"&CODE="+cust+"&FIRST=1")
 }

 function AdvCustSearch()
 {
  PutHrf("HRFLK",HrefWithoutFirst(self))

  //self.location.replace("w3hzglkh.jsp?JB="+GetJB()+"&FIRST=1&ADVSEARCH=1")
  self.location.replace("w3fndlk.jsp?JB="+GetJB()+"&ADVSEARCH=1&FIRST=1")
 }

 function ShowSupplCard()
 {
  var spk=GetVl("supplcd")
  //if (!TestCode(spk,"TST")) {ShowPage("");return false; }

  PutHrf("HRFHB-S",HrefWithoutFirst(self))

  self.location.replace("w4spktb.jsp?JB="+GetJB()+"&CODE="+spk+"&FIRST=1")
 }

function Href2DebItemInvoice(Nom,Cust)
{
 var to="w4docvw.jsp?JB="+GetJB()+"&DOC=HBW&NUMBER="+Nom+"Z&LKH="+Cust+"&SHOW=1"
 return to
}

function Href2ItemDlv(Nom,Cust)
{
 var to="w4docvw.jsp?JB="+GetJB()+"&DOC=HBW&NUMBER="+Nom+"T&LKH="+Cust+"&SHOW=1"
 return to
}

function ShowArmInvoice(Nom,Cust,win,debet,show,el)
{
 if ( typeof win == 'undefined' ) win=self
 if ( win == '' ) win=self
 if ( typeof debet == 'undefined' ) debet=""
 if ( debet == '' ) debet=""
 if ( typeof show == 'undefined' ) show="1"
 if ( typeof el == 'undefined' || el == null ) el=""

 if ( el == "")
 {
   el = event.target;
 }

 if (el !== null && el !== undefined )
 {
  if (w1procgoldel !== null && w1procgoldel !== undefined ) w1procgoldel.style.border="white solid 0px"
  el.style.border="brown solid 1px"
  w1procgoldel=el
 }

 var Nom1=Nom
 if ( Nom.indexOf("<") > -1 ) 
 {
   Nom1=ParseTxt(Nom,"<",2,2)
   Nom=ParseTxt(Nom,"<",1,1)
 }
 
 if (+Nom < 0 )
 {
  Nom=-Nom
  debet="1"
 }
 Nom=Nom+""

 var win1
 if ( typeof win == "string" ) win1= self
 else {
  SaveScrollY(win,"SCRY")
  win1 =win 
  PutHrf("HRFHB-S",HrefWithoutFirst(win1))
 }

 var prm="w4procl.ShowArmInvoice;"+Nom1+";"+Cust
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("LHBCUR",PRM) W 1' varName="PRM" varValue="prm" /> 

 var to
 if ( Nom.indexOf("HMK")< 0 )
  {
   to="w4hsbyvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&LKH="+Cust+"&SHOW="+show
   if ( debet == '' ) to=to+"&VD=H"
  }

 if ( Nom.indexOf("HMK") > -1 )
  {
   to="w4hmkvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&LKH="+Cust+"&SHOW="+show
  }

 if ( debet == '1' ) to=to+"&VD=HBZ"

 if ( debet == '2' )
 { 
  to=Href2DebItemInvoice(Nom,Cust)
 }

 //alert("to="+to)

 if ( typeof (win) !== "string" )
 {
  win.location.replace(to)
  return
 }

 if ( elold == null || elold == undefined ) elold=""
 if ( elold !== "" ) elold.style.border=""

 if ( elold == "" )
 {
  var tdold=GetId("curtd")
  if ( tdold !== null && tdold !== undefined )
  { tdold.style.border == "" }
 }

 if ( el !== null && el !== undefined && el !=="" )
 {
  el.style.border="brown solid 2px"
  elold=el
 }
 //alert("ShowInvoices.to="+to)
 ShowIfr(win,to)
}

function ShowIfr(idifr,to)
{
 //alert("to="+to)
 var top=30 //GetScrollY(self)+30
 //alert("top="+top)
 CallIfr(to,idifr,self,10,"96%","94%","2%",top)
}

function ShowItemsInvoice(Nom,Cust,win,deb,show,par)
{
 if ( typeof win == 'undefined' ) win=self
 if ( win == '' ) win=self
 if ( typeof deb == 'undefined' ) deb=""
 if ( deb == '' ) deb=""
 if ( typeof show == 'undefined' ) show="1"
 if ( typeof par == 'undefined' ) par=""

 //alert("win="+win)

 var win1
 if ( typeof win == "string" ) win1= self 
 else {
   SaveScrollY(win,"SCRY")
   win1 =win
   PutHrf("HRFHB-S",HrefWithoutFirst(win1))
 }

 if ( Nom <0 )
 {
  Nom = -Nom
  deb="2" 
 }

 var prm="w4procl.ShowItemsInvoice;"+Nom+";"+Cust
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S PRM=+PRM_";"_$P(PRM,";",2) D PUT^%W1PRM("LHBCUR",PRM) W 1' varName="PRM" varValue="prm" /> 

 var to="w4docvw.jsp?JB="+GetJB()+"&DOC=HBW&NUMBER="+Nom+"&LKH="+Cust+"&PAR="+par+"&SHOW="+show
 if ( deb == "2" ) { to=Href2DebItemInvoice(Nom,Cust) }
 //alert("to="+to)

 if ( typeof win !== "string" )
 {
  win.location.replace(to)
  return
 }

 ShowIfr(win,to)
}

function ShowItemReport(par,medat,addat)
{
 var to="w4partn.jsp?JB="+GetJB()+"&PAR="+par+"&MEDAT="+medat+"&ADDAT="+addat
 //alert("to="+to)
 ShowIfr("ifr",to)
}

function ShowPrcOfr(Nom,Cust,win)
{
 if ( typeof win == 'undefined' ) win=self
 if ( typeof win !== "string" )
 {
  PutHrf("HRFBC",HrefWithoutFirst(win))
  SaveScrollY(self,"SCRY")
 }

 var prm="w4procl.ShowPrcOfr;"+Nom+";"+Cust
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("LHBCUR",PRM) W 1' varName="PRM" varValue="prm" /> 

 var to="w4hzmhcvw.jsp?JB="+GetJB()+"&NOM="+Nom
 ;
 if ( typeof win !== "string" )
 {
  win.location.replace(to)
  return
 }

 ShowIfr(win,to)
}

function ShowOrder(Nom,win,show)
{
 if ( typeof win == 'undefined' ) win=self
 if ( win == '' ) win=self

 if ( typeof show == 'undefined' ) show=""

 if ( typeof win !== "string" )
 {
  if ( !isNaN(Nom) )
  {
   PutHrf("HRF-S",HrefWithoutFirst(win))
  }

  if ( Nom.indexOf("DOC-")>-1 )
  {
   PutHrf("HRFHB-S",HrefWithoutFirst(self))
  }

  SaveScrollY(win,"SCRY")
 }

 var prm="w4procl.ShowOrder;"+Nom
 //alert("w4procl.ShowOrder.prm="+prm)

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("LHBCUR",PRM) W 1' varName="PRM" varValue="prm" /> 

 if ( Nom.indexOf("DOC-")>-1 )
 {
  var nom=ParseTxt(Nom,"-",2,2)
  to="w4docvw.jsp?JB="+GetJB()+"&NUMBER="+nom+"&VD=TM&SHOW="+show
 }

 if ( Nom.indexOf("TMZ-")>-1 )
 {
  var nom=ParseTxt(Nom,"-",2,2)
  to="w4docvw.jsp?JB="+GetJB()+"&NUMBER="+nom+"&VD=TMZ&SHOW="+show
 }

 if ( Nom.substr(0,1) == "W" )
 {
  var number=Nom.substr(1)
  var prm="w4procl.ShowOrder;"+number
  //alert("prm="+prm)
  var nom=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$G(@$$^W4GL("W4DOC")@(PRM,"HMK")) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  nom=Trim(nom)
  to="w4hmkvw.jsp?JB="+GetJB()+"&NOM="+nom+"&SHOW=1&FIRST=1"
  //alert("to="+to)
 }

 if ( !isNaN(ParseTxt(Nom,"-",1,1)) ) Nom=ParseTxt(Nom,"-",1,1)

 if ( !isNaN(Nom) )
 {
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRF",hrf)
  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom+"&VIEW=1&FIRST=1"
 }
 //alert("to="+to)
 if ( typeof win !== "string" )
 {
  win.location.replace(to)
  return
 }

 ShowIfr(win,to)
}

function ShowInvoice(Nom,Cust,win,el)
{
 if ( typeof win == 'undefined' ) win=self

 var win1
 if ( typeof win == "string" ) win1= self
 else { win1 =win
       SaveScrollY(win,"SCRY")
       PutHrf("HRFHB-S",HrefWithoutFirst(win1))
 }

 if ( typeof el == 'undefined' || el == null ) el=""

 if ( el == "")
 {
   el = event.target;
 }

 if ( elold !== null && elold !== undefined && elold !== "" ) elold.style.border=""

 if ( el !== null && el !== undefined && el !=="" )
 {
  el.style.border="brown solid 2px"
  elold=el
 }

 var prm="w4procl.ShowInvoice;"+Nom+";"+Cust
 //alert("ShowInvoice.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("LHBCUR",PRM) W 1' varName="PRM" varValue="prm" /> 

 var to="w4lhbvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&LKH="+Cust
 if ( typeof win !== "string" )
 {
  win.location.replace(to)
  return
 }

 ShowIfr(win,to)
}

function ShowReceipt(Nom,Cust,win,Show)
{
 if (isNaN(Nom)) return 
 if ( Nom<1 ) return
 if ( typeof win== 'undefined' ) { win=self } 
 if ( win == "" ) { win = self }
 if ( typeof Cust== 'undefined' ) { Cust="" } 
 var hrf=self.location.href
 if ( typeof Show== 'undefined' )
 {
   Show=1
   if (hrf.indexOf("w4lhb.jsp") > -1) Show=.5
 }
 //alert("Nom="+Nom+" Cust="+Cust )

 if ( typeof win !== "string" )
 {
  PutHrf("HRFCB",HrefWithoutFirst(win))
  SaveScrollY(win,"SCRY")
 }
 var prm="w4procl.ShowReceipt;"+Nom+";"+Cust
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("LHBCUR",PRM) W 1' varName="PRM" varValue="prm" /> 
 var to="w4lcbcr.jsp?JB="+GetJB()+"&NOM="+Nom+"&LKH="+Cust+"&SHOW="+Show+"&FIRST=1"
 
 var el=GetId("td"+Nom)

 if ( el !== null && el !== undefined ) CurrentBorder(el)

 if ( typeof win !== "string" )
 {
  win.location.replace(to)
  return
 }

 ShowIfr(win,to)
}

function ShowSrvCard(Nom)
{
 PutHrf("HRFSRV-S",HrefWithoutFirst(self))
 SaveScrollY(self,"SCRY")
 var prm="w4procl.ShowSrvCard;"+Nom
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("LHBCUR",PRM) W 1' varName="PRM" varValue="prm" /> 

 var to="w4lsrvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&FIRST=1"
 self.location.replace(to)
}

function ShowSupplOrd(spk,ord,winprm)
{
 if ( typeof winprm == 'undefined' ) winprm=self
 var to="w4docvw.jsp?JB="+GetJB()+"&SPK="+spk+"&NUMBER="+ord+"IHZ&VD=HBW&VIEWONLY=1&FIRST=1"
 if ( winprm == 'IFR' ) 
 { 
  //alert("ShowSupplOrd.to="+to)
  CallIfr(to,"ifr",self,10,"90%","90%")
  return
 }

 setCookie("SSO"+GetJB(),1,1)

 var hrf=HrefWithoutFirst(winprm)
 PutHrf("HRFIHB-S",hrf)

 self.location.replace(to)

}

function ShowSupplInvoice(Suppl,Nom,win,vd,view,par)
{
 var elid="td"+ClearNum(Nom)+"_"+Suppl+"_"+vd
 //alert("elid="+elid)
 setCookie("SPKINVC"+GetJB(),elid,1)

 if ( Nom.indexOf("ITM")>-1 ) vd="ITM"
 if ( Nom.indexOf("ITZ")>-1 ) vd="ITZ"

 if ( typeof win == 'undefined' ) win=self
 if ( win == '' ) win=self
 if ( typeof vd == 'undefined' ) vd='IHB'
 if ( typeof view == 'undefined' ) view='0'
 if ( typeof par == 'undefined' ) par=''
 
 if (vd == "" )
 {
  vd="IHB"
 }
 
 if ( +Nom<0 )
 {
  vd="IHBZ"
  Nom=-Nom
 }
 
 if ( !isNaN(Nom) && vd == "IHB" ) Nom=Nom+"IHB"
 if ( !isNaN(Nom) && vd == "IHBZ" ) Nom=Nom+"[-]"
 if ( !isNaN(Nom) && vd == "ITM" ) Nom=Nom+"ITM"
 if ( !isNaN(Nom) && vd == "ITZ" ) Nom=Nom+"ITZ"
 if ( !isNaN(Nom) && vd == "IHZ" ) Nom=Nom+"IHZ"

 if ( typeof win !== "string" )
 {
  PutHrf("HRFIHB-S",HrefWithoutFirst(win))
  SaveScrollY(win,"SCRY")
 }

 var prm="w4procl.ShowInvoice;"+Nom+";"+Suppl+";"+vd
 //alert("prm="+prm)
 var nodet=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("LHBCUR",PRM) N SPK,NOM S NOM=+$P(PRM,";"),SPK=$P(PRM,";",2),VD=$P(PRM,";",3) W $$NODET^W4SPHBY(SPK,VD,NOM)' varName="PRM" varValue="prm" /> 
 //alert("nodet="+nodet)

 var to="w4sphby.jsp?JB="+GetJB()+"&VD="+vd+"&NOM="+Nom+"&SPK="+Suppl

 if ( nodet == '0' )
 { 
  //if ( !isNaN(Nom) ) Nom=Nom+"IHB"
  to="w4docvw.jsp?JB="+GetJB()+"&VD=HBW&NUMBER="+Nom+"&SPK="+Suppl+"&PAR="+par
 }

 if ( vd=='ITK' )
 {
  to="w4tkdocidk.jsp?JB="+GetJB()+"&NUMBER="+Nom+"&PAR="+par+"&SHOW=1"
 }

 if ( view=='1' ) to=to+"&VIEWONLY=1" 

 if ( typeof win !== "string" )
 {
  win.location.replace(to)
  return
 }

 ShowIfr(win,to)
}


function CustDetails(cdvl,idname)
{
   var prm
   if ( typeof idname == 'undefined' ) { idname="custnm" }

   prm=cdvl+"~"+W4LKH()
   prm=prm+"~"+ClrVl(idname)
   prm=prm+"~"+ClrVl("TELB")+"~"+ClrVl("PELE")
   prm=prm+"~"+ClrVl("FAX")+"~"+ClrVl("EMAIL")
   prm=prm+"~"+ClrVl("CITY")+"~"+ClrVl("STREET")
   prm=prm+"~"+ClrVl("HOME")+"~"+ClrVl("FLAT")
   prm=prm+"~"+ClrVl("ZIP")+"~"+ClrVl("TZ")

   return prm
}

function ClearHrf()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&CODE")
 hrf=HrefWithoutPrmS(hrf,"&LKH")
 self.location.replace(hrf)
}

function Copy2NewInvoice(nom,pr)
{
 var prm="Copy2NewInvoice"
 var a=<m:serverExec expr='D KILL^%W1PRM("HI2HB") W 1' varName='PRM' varValue='prm' />

 //alert("Copy2NewInvoice.nom="+nom)

 if ( typeof pr == 'undefined' ) pr=""

 if ( pr == 'HI2HB' )
 {
  prm="Copy2NewInvoice;"+nom
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("HI2HB",PRM) W 1' varName='PRM' varValue='prm' />
 }

 self.window.scrollTo(0,2000)
 var copyel=GetId("Copy")
 var cphi2hbel=GetId("CPHI2HB")
 var tblcopyel=GetId("tblcopy")

 if ( copyel !== null && copyel !== undefined )
 {
  copyel.style.visibility="hidden"
 }

 if ( cphi2hbel !== null && cphi2hbel !== undefined )
 {
  cphi2hbel.style.visibility="hidden"
  var deliska=GetId("deliska")
  if ( deliska !== null && deliska !== undefined )
  {
   deliska.style.visibility="hidden"
  }
 }

 if ( tblcopyel !== null && tblcopyel !== undefined )
 { 
  tblcopyel.style.visibility="visible"
 }
}

function DoCopy(nom)
{
 //alert("DoCopy.nom="+nom)
 var cdvl="<m:out expr='$G(%ARG("LKH"))' />"
 var dat=GetVl("DAT")
 var copysum=GetVl("copysum")

 var prm="w4hsbyvw.DoCopy;"

  var a=<m:serverExec expr='N A S A=$$GET^%W1PRM("HRFHB") I (A["UNDEF")=0 D PUT^%W1PRM("HRFHBY",A) W 1' varName="PRM" varValue="prm" />
   
  <m:if expr='($G(%ARG("DOC"))="HBW")=0' >
   var to="w4hsbyad.jsp?JB="+GetJB()+"&LKH="+cdvl+"&DAT="+dat+"&W4LKH="+W4LKH()+"&NOM="+nom+"&COPYSUM="+copysum+"&FIRST=1"
  </m:if>

  <m:if expr='$G(%ARG("DOC"))="HBW"' > // mefuretet
   prm="w4hsbyvw.DoCopy-2;"+nom+";"+dat
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D COPY^W4DOCVW(PRM) W 1' varName="PRM" varValue="prm" />
   prm="w4hsbyvw.DoCopy-3;"+nom
   var prmam=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$PRMAM^W4DOC(PRM)' varName="PRM" varValue="prm" />
   var to="w4doc.jsp?JB="+GetJB()+"&LKH="+cdvl+"&DAT="+dat+"&DOC=HBW&PRMAM="+prmam
   <m:if expr='$TR($G(%ARG("NUMBER")),"1234567890","")="T"' > 
    to=to+"&VD=TM"
   </m:if>
  </m:if>

  //alert("to="+to)
  //self.location.replace(to)
  parent.location.replace(to)
 }

function LkhR(lkh)
{
 var prm="w4procl.LkhR;"+lkh
 var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$$MAINCUST^W4L(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( a== "<PUSTO>" ) a=""
 return a
}

function NoClosedDay()
{
  var prm="w4procl.NoClosedDay"
  var nosg=<m:serverExec expr='W $$NOSG^W4LKH' varName='PRM' varValue='prm' />
  nosg=Trim(nosg)
  //alert("nosg="+nosg)
  if ( +nosg == 1 )
  {
   MsgA('CLOSEDAY','<m:out expr='$ZD($$^W4DZ,"DD.MM.YY")' />')
   return true
  }
  var sg=<m:serverExec expr='S @$$^W4GL("P1DZ")=+$H W 1' varName='PRM' varValue='prm' />
 return false
} 

function CSRFilm()
{
 var hrfm=self.location.href 
 PutHrf("HRFM",hrfm)
 self.location.replace("w4serkup.jsp?JB="+GetJB()+"&FIRST=1")
}

function OpenDraw()
{
 var prm="w4procl.OpenDraw"
 var a=<m:serverExec expr='D OPENDRAW^W4OPT W 1' varName='PRM' varValue='prm' />
 MsgA("DONE")
}


function PrintHmk(Nom)
{
 //alert("PrintHmk.Nom="+Nom)
 var csrprn=getCookie("CBCSR"+GetJB())
 setCookie("CBCSR"+GetJB(),"",0)

 if ( csrprn == null || csrprn == undefined )
 { csrprn='<m:out expr='$$DOCCSR^W4LKHCSR' />' }
 
 if ( csrprn == '1' )
 {
  var prm="w4lcbcr.PrintHmk;"+Nom+";HMK" 
  //alert("PrintHmk: prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4PCHMK(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("PrintHmk: a="+a)
  if ( a !== "OK" )
  {
   MsgA(a)
  }

  <m:if expr='+$$HMK^W4LHB=1' >
   BackHref("HRFHBY")
   return 
  </m:if>

  BackHref("HRFHB")
  return
 }

 var to="w4hmkvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&PRINT=1"
 self.location.replace(to)
}

function DivBut(vl)
{
  var divbut=GetId("divbut")
  if ( divbut !== null && divbut !== undefined )
  {
   divbut.style.visibility=vl
  }
}

function SendInvoice2Mail(Prm)
{
 var lk=ParseTxt(Prm,";",1,1)
 var nom=ParseTxt(Prm,";",2,2)
 var vd=ParseTxt(Prm,";",3,3)
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&PRINT")
 hrf=hrf+"&MKRYD=1"
 hrf=escape(hrf)
 var prm="SendInvoice2Mail;"+lk+";"+nom+";"+vd+";"+hrf
 //alert("SendInvoice2Mail.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A,ZSY S A=$$^W4SNDINV(PRM) S ZSY=$ZSY W ZSY' varName='PRM' varValue='prm' />
 a=Trim(a)
 return a
}

function w4lhbKeyPress(ev)
{
 var keydn=getCookie('KEYDNCD'+GetJB())

 if ( keydn !==null && keydn !== undefined )
 {
  if ( keydn == '1' ) { setCookie('KEYDNCD'+GetJB(),'',0) ; return }
 }
 setCookie('KEYDNCD'+GetJB(),'',0)
 //alert("evc="+ev.keyCode)
 if ( ev.keyCode==13 || ev.which == 13 )
 { 
   var newkey=GetId("new")
   if ( newkey !== undefined && newkey !== null )
   {
    //alert("w4lhbkeyPress.Click")
    newkey.click()
   }
 }
}



