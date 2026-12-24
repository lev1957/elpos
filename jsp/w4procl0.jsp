
<%@ include file="w4proclfnd.jsp" %>

 function ClickOpenInvoices()
 {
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

 function OnClickShow()
 {
  //alert("ShowKind="+ShowKind())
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
 }

 function ShowInvoices(vd)
 {
  if ( typeof vd == 'undefined' ) vd=''
  //alert("vd="+vd)
  var SHOWKIND=ShowKind()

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
  hrf=HrefWithoutPrmS(hrf,"&OPNINV")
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

  if ( vd !== "ITK" && vd !== "IHZ" )
  {
   hrf=hrf+"&OPNINV="+GetVl("openinv")

   var invc=0
   if (GetVl("autoinvc") == '1' ) invc=invc+1
   if (GetVl("arminvc") == '1' ) invc=invc+2
   if (GetVl("iteminvc") == '1' ) invc=invc+4
   if (GetVl("debetinvc") == '1' ) invc=invc+8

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
  hrf=hrf+"&COLMAX="+GetVl("colmax")
  hrf=hrf+"&MEDAT="+MEDAT
  hrf=hrf+"&ADDAT="+ADDAT
  hrf=hrf+"&NOMDOC="+NOMDOC
  hrf=hrf+"&CONTENT="+CONTENT
  hrf=hrf+"&GROUP="+GetVl("group")
  <m:if expr='$$GETP^%W1PRM("PRKUP")?1N' >
  hrf=hrf+"&ALLDOCS="+GetVl("alldocs")
  </m:if>
  //alert("hrf="+hrf)
  self.location.replace(hrf)
 }

 function PrintInvoices(BACK)
 {
  if ( typeof BACK == 'UNDEFINED' ) BACK='HRFHB'
  var hrf=HrefWithoutFirst(self)
  PutHrf(BACK_"-S",hrf)
  self.location.replace(hrf+"&PRINT=1")
 }

 function ShowPayment(nom,view)
 {
  if ( typeof view=='undefined' ) view='0'

  SaveScrollY(self,"Y")
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&OPNPY")
  hrf=hrf+"&OPNPY="+GetVl("openpy")
  PutHrf("HRFHBPY",hrf)
  PutHrf("HRFPY",hrf)

  var to="w4sppy.jsp?JB="+GetJB()+"&NOM="+nom
  if ( view == '1' ) { to=to+"&VIEWONLY=1" }

  self.location.replace(to)
 }

 function ShowCustReport()
 {
  var cust=GetVl("custcd")
  if (!TestCode(cust,"TST")) {ShowPage("");return false; }

  PutHrf("REFBACK",HrefWithoutFirst(self))

  self.location.replace("w4dlkpask.jsp?JB="+GetJB()+"&FIRST=1&MELKH="+cust+"&ADLKH="+cust)
 }

 function ShowCustCard()
 {
  var cust=GetVl("custcd")
  //if (!TestCode(cust,"TST")) {ShowPage("");return false; }

  PutHrf("HRFHB",HrefWithoutFirst(self))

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

  PutHrf("HRFHB",HrefWithoutFirst(self))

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

function ShowArmInvoice(Nom,Cust,win,debet,show)
{
 if ( typeof win == 'undefined' ) win=self
 if ( win == '' ) win=self
 if ( typeof debet == 'undefined' ) debet=""
 if ( debet == '' ) debet=""
 if ( typeof show == 'undefined' ) show="1"


 if (+Nom < 0 )
 {
  Nom=-Nom
  debet="1"
 }
 Nom=Nom+""

 SaveScrollY(self,"SCRY")

 if ( typeof win !== "string" )
 {
  PutHrf("HRFHB",HrefWithoutFirst(win))
 }

 var prm="w4procl.ShowArmInvoice;"+Nom+";"+Cust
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

 ShowIfr(win,to)
}

function ShowIfr(idifr,to)
{
 CallIfr(to,idifr,self,10,"96%","90%")
 return

 var fr=document.getElementById(idifr)

 fr.src=to+"&WIN=IFR"
 var wd=InnerWidth(self)
 var hg=InnerHeight(self) 

 fr.style.left=0.01*wd
 fr.style.width=0.96*wd
 fr.style.height=0.9*hg
 fr.style.top=0.05*hg+document.body.scrollTop
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ShowItemsInvoice(Nom,Cust,win,deb,show)
{
 if ( typeof win == 'undefined' ) win=self
 if ( win == '' ) win=self
 if ( typeof deb == 'undefined' ) deb=""
 if ( deb == '' ) deb=""
 if ( typeof show == 'undefined' ) show="1"

 SaveScrollY(self,"SCRY")

 if ( typeof win !== "string" )
 {
  var hrf=HrefWithoutFirst(win)
  PutHrf("HRFHB",hrf)
  //alert("JB="+GetJB()+" hrf="+hrf)
 }
 
 
 if ( Nom <0 )
 {
  Nom = -Nom
  deb="2" 
 }

 var prm="w4procl.ShowItemsInvoice;"+Nom+";"+Cust
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S PRM=+PRM_";"_$P(PRM,";",2) D PUT^%W1PRM("LHBCUR",PRM) W 1' varName="PRM" varValue="prm" /> 

 var to="w4docvw.jsp?JB="+GetJB()+"&DOC=HBW&NUMBER="+Nom+"&LKH="+Cust+"&SHOW="+show

 if ( deb == "2" ) { to=Href2DebItemInvoice(Nom,Cust) }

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
   PutHrf("HRF",HrefWithoutFirst(win))
  }

  if ( Nom.indexOf("DOC-")>-1 )
  {
   PutHrf("HRFHB",HrefWithoutFirst(self))
  }

  SaveScrollY(self,"SCRY")
 }

 var prm="w4procl.ShowOrder;"+Nom
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("LHBCUR",PRM) W 1' varName="PRM" varValue="prm" /> 

 if ( Nom.indexOf("DOC-")>-1 )
 {
  var nom=ParseTxt(Nom,"-",2,2)
  to="w4docvw.jsp?JB="+GetJB()+"&NUMBER="+nom+"&VD=TM&SHOW="+show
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

 if ( !isNaN(Nom) )
 {
  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom+"&VIEW=1&FIRST=1"
 }

 if ( typeof win !== "string" )
 {
  win.location.replace(to)
  return
 }

 ShowIfr(win,to)
}

function ShowInvoice(Nom,Cust,win)
{
 if ( typeof win == 'undefined' ) win=self
 if ( typeof win !== "string" )
 {
  PutHrf("HRFHB",HrefWithoutFirst(win))
  SaveScrollY(self,"SCRY")
 }

 var prm="w4procl.ShowInvoice;"+Nom+";"+Cust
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
  SaveScrollY(self,"SCRY")
 }
 var prm="w4procl.ShowReceipt;"+Nom+";"+Cust
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("LHBCUR",PRM) W 1' varName="PRM" varValue="prm" /> 
 var to="w4lcbcr.jsp?JB="+GetJB()+"&NOM="+Nom+"&LKH="+Cust+"&SHOW="+Show+"&FIRST=1"
 
 if ( typeof win !== "string" )
 {
  win.location.replace(to)
  return
 }

 ShowIfr(win,to)
}

function ShowSrvCard(Nom)
{
 PutHrf("HRFSRV",HrefWithoutFirst(self))
 SaveScrollY(self,"SCRY")
 var prm="w4procl.ShowSrvCard;"+Nom
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("LHBCUR",PRM) W 1' varName="PRM" varValue="prm" /> 

 var to="w4lsrvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&FIRST=1"
 self.location.replace(to)
}

function ShowSupplInvoice(Suppl,Nom,win,vd,view,par)
{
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
  SaveScrollY(self,"SCRY")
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

function Copy2NewInvoice()
{
 self.window.scrollTo(0,2000)
 GetId("Copy").style.visibility="hidden"
 GetId("tblcopy").style.visibility="visible"
}

function DoCopy(nom)
{
 //alert("nom="+nom)
 var cdvl="<m:out expr='$G(%ARG("LKH"))' />"
 var dat=GetVl("DAT")
 var copysum=GetVl("copysum")

 var prm="w4hsbyvw.DoCopy;"
 var a=<m:serverExec expr='N A S A=$$GETP^%W1PRM("HRFHB") D:A'="" PUT^%W1PRM("HRFHBY",A) W 1' varName='PRM' varValue='prm' />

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
   self.location.replace(to)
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

