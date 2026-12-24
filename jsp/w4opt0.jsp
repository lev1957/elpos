
<html>
<!--  ----------- w4opt.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4OPT" D ^%W1ARG,^W4CSS D INIT^W4OPT' /> 

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4showend.jsp" %>
<%@ include file="w3calc.jsp" %>
<%@ include file="wbproc.jsp" %>
<%@ include file="wmproc.jsp" %>

function SendMsg()
 {
   MsgI("MESSAGESENDED")
 }

function SearchOrder()
{
 PutHrf("HREFLS-S",HrefWithoutFirst(self))
 parent.location.replace("w4fnd.jsp?JB="+GetJB()+"&VP=FNDORD&VZ=ORDNMB&FIRST=1")
}

function OpenDraw()
{
 if (Dis()) return
 //alert("PaperFeed")

 setCookie("PSW"+GetJB(),"OD",1)
 <m:if expr='$G(@$$^W4PRM@("SISPTM"))'>
 ShowPsw('SISPTM')
 return
 </m:if>

 OpenDraw1()
}

function OpenDraw1()
{
 if (Dis()) return
 var prm="w4opt.OpenDraw1"
 var a=<m:serverExec expr='D OPENDRAW^W4OPT W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
}

function PaperFeed()
{
 if (Dis()) return
 //alert("PaperFeed")
 var prm="w4opt.PaperFeed"
 var a=<m:serverExec expr='D FEED^W4OPT W 1' varName='PRM' varValue='prm' />
}

function PaperCut()
{
 if (Dis()) return
 //alert("PaperFeed")
 var prm="w4opt.PaperCut"
 var a=<m:serverExec expr='D CUT^W4OPT W 1' varName='PRM' varValue='prm' />
}


function CloseDay()
{
 if (Dis()) return
 var hrfm=self.location.href 
 PutHrf('HRFM',hrfm)
 PutHrf('HRFBACK-S',GoHome4())
 self.location.replace("w4clsd.jsp?JB="+GetJB()+"&FIRST=1")
}

function Back2Table(opt)
{
 var prm="w4opt.Back"
 a=GetHrf("HRFBACK") 
 //var a=<m:serverExec expr='W $$GET^%W1PRM("HRFBACK") D KILL^%W1PRM("HRFBACK")' varName='PRM' varValue='prm' />
 //a=unescape(a)
 self.location.replace(a)
}

function DiscountPercent()
{
 if (Dis()) return
 if (TableIsBusy() ) return
 setCookie("PSW"+GetJB(),"DISC",1)
 ShowPsw("H")
}

function DiscPercentPerItem()
{
 if (Dis()) return
 if (TableIsBusy() ) return

 var codpsw="PSW"+GetJB()
 var codpswvl=getCookie(codpsw)
 //alert("codpswvl="+codpswvl)
 if ( codpswvl !== null && codpswvl !== undefined )
 {
  if ( codpswvl == "DISCIT" || codpswvl == "DISC" || codpswvl == "ITEMZERO" ) 
  {
     ShowDiscount('1')
     return
  }
 }

 setCookie(codpsw,"DISCIT",1)
 ShowPsw("H")
}

function TableIsBusy()
 {
   var nmb='<m:out expr='$$NMB^W4HZMST($$GET^%W1PRM("HZM"))' />'
   //alert("TableIsBusy: nmb="+nmb)
   var prm="w4opt.TableIsBusy;"+nmb
   var a=<m:serverExec expr='N NMB S NMB=$$^W4PRMSRV(PRM) W $$BUSY^W4KLFL(NMB)' varName='PRM' varValue='prm' />
   //alert("TableIsBusy: a="+a)
   if ( a !== '0' )
    {
      MsgI("TABLEISBUSY",a)
      return true;
    }
   prm="w4opt.TableIsBusy1;"+nmb
   a=<m:serverExec expr='N NMB S NMB=$$^W4PRMSRV(PRM) D SET^W4KLFL(NMB) W $$^W4HZFR(NMB)' varName='PRM' varValue='prm' />
   //alert("a="+a)
   return false;
 }

function ItemsSystem()
{
 if (Dis()) return
 if (TableIsBusy() ) return

 <m:if expr='$$MGR^W4OPT!($$MGR^W4KOTMLZ&($$PSWDRG^W4OPT("ITEMSSYSTEM>")<3))' >
  ToItemsSystem()
  return
 </m:if>

 setCookie("PSW"+GetJB(),"ITEMS",1)
 ShowPsw()
}

function CustomersSystem()
{
 if (Dis()) return

 <m:if expr='$$MGR^W4OPT!($$MGR^W4KOTMLZ&($$PSWDRG^W4OPT("CUSTOMERSSYSTEM>")<3))' >
  ToCustomersSystem()
  return
 </m:if>

 setCookie("PSW"+GetJB(),"CUSTOMS",1)
 var lvl='<m:out expr='$$PSWDRG^W4OPT("CUSTOMERSSYSTEM>")' />'

 ShowPsw(lvl)
}

function ToCustomersSystem()
{
 PutHrf("HRFB-S",HrefWithoutFirst(parent))
 self.location.replace("w4cust.jsp?JB="+GetJB()+"&FIRST=1")
}

function SystemParameters()
{
 if (Dis()) return
 PutHrf("HRFSRV",HrefWithoutFirst(parent))
 parent.location.replace("w4sysprm.jsp?JB="+GetJB()+"&FIRST=1")
}

function HoweverPainting()
{
 if (Dis()) return
 PutHrf("HRFSRV",HrefWithoutFirst(parent))
 parent.location.replace("w4crulam.jsp?JB="+GetJB()+"&FIRST=1")
}

function CustomTable()
{
 if (Dis()) return
 if (TableIsBusy() ) return

 <m:if expr='$$MGR^W4OPT' >
  ToCustCard()
  return
 </m:if>

 setCookie("PSW"+GetJB(),"CUST",1)
 ShowPsw()
}

function ItemCard()
{
 if (Dis()) return
 if (TableIsBusy() ) return

 <m:if expr='$$MGR^W4OPT' >
  ToItemCard()
  return
 </m:if>

 setCookie("PSW"+GetJB(),"ITEM",1)
 ShowPsw()
}

function ToItemCard()
{
  win=self
  if ( parent !== self ) win=parent
  PutHrf("HRFB-S",HrefWithoutFirst(win))
  win.location.replace("w4cardit.jsp?JB="+GetJB()+"&FIRST=1")
}

function Tables()
{
 if (Dis()) return
 if (TableIsBusy() ) return
 <m:if expr='$$MGR^W4OPT' >
  ToTables()
  return
 </m:if>

 setCookie("PSW"+GetJB(),"TABL",1)
 ShowPsw()
}

function ShowPsw(lvl)
{
 if ( typeof lvl == 'undefined' ) lvl='2'

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("w4chkpsw.to="+to)
 fr.style.left="40%"
 fr.style.width="<m:out expr='$$^W4KF(280)'/>px"
 if ( Small() ) fr.style.width="550px"
 fr.style.height="<m:out expr='$$^W4KF(450)' />px"
 if ( Small() ) fr.style.height="550px"
 fr.style.top="<m:out expr='$$^W4KF(60)' />px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
 //alert(1)
}

function ToItemsSystem()
{
  PutHrf("HRFB2M",HrefWithoutFirst(self))

  <m:if expr='($$^%W1LNG="H")=0'>
  self.location.replace("w3prted.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&NOPICTURES=1&CSR=1")
  return
  </m:if>

  self.location.replace("w4mitems.jsp?JB="+GetJB()+"&FIRST=1")
  return
}

function ToCustCard()
{
  win=self 
  if ( parent !== self ) win=parent
  PutHrf("HRFB-S",HrefWithoutFirst(win))
  win.location.replace("w4custtb.jsp?JB="+GetJB()+"&FIRST=1")
}

function ToTables()
{
  PutHrf("HRFB2M",HrefWithoutFirst(self))
  self.location.replace("w4tables.jsp?JB="+GetJB()+"&FIRST=1")
}

function ZReportCopy()
{
 var hrfm=self.location.href 
 PutHrf("HRFM",hrfm)
 self.location.replace("w4copyz.jsp?JB="+GetJB()+"&FIRST=1")
}

function PswOk()
{
  var a=getCookie("PSW"+GetJB())
  //alert("PswOk:a="+a)

  //setCookie("PSW"+GetJB(),"",0)

  if (a == "OD" )
   {
     OpenDraw1();
     return;
   }

  if ( a== "DISC" )
   {
    ShowDiscount('')
    return
   }

  if ( a== "DISCIT" )
   {
    ShowDiscount('1')
    return
   }

  if ( a== "ITEMZERO" )
   {
    ItemZeroDetails()
    return
   }

  if ( a== "CHNDLV" )
   {
    ChangeDlv()
    return
   }

  if ( a== "CHNDLVP" )
   {
    ChangeDlv('%')
    return
   }

  if ( a== "ITEMS" )
   {
    ToItemsSystem()
    return
   }

  if ( a== "CUST" )
   {
    ToCustCard()
    return
   }

  if ( a== "ITEM" )
   {
    ToItemCard()
    return
   }

  if ( a== "CUSTOMS" )
   {
    ToCustomersSystem()
    return
   }

  if ( a== "WORKERS" )
   {
    ToWorkersClockSystem()
    return
   }

  if ( a== "TABL" )
   {
    ToTables()
    return
   }

  if ( a== "ZREPORT" )
   {
    ZReportCopy()
    return
   }

  if ( a== "ERASETBL" )
   {
    EraseTable()
    return
   }

  if ( a== "ERASEDLV" )
   {
    EraseTable('1')
    return
   }

}

function Fire()
{
  if (Dis()) return

  <m:if expr='$$NOSHOWFIRE^W4OPT' >
   var prm="w4opt.Fire"
   var a=<m:serverExec expr='D SEND2FIRE^W4OPT(1) W 1' varName='PRM' varValue='prm' />
   MsgI("FIREPRINTED")
   Sleep(1)
   parent.ord.location.reload()
   parent.bot.Back2Menu("POP")
   return 
  </m:if>

  var dop=""
  <m:if expr='$G(%ARG("SOPT"))="POPVW"' >
  dop="&ORDVW=1"
  </m:if>

  ShowPrinters('&FIRE=1'+dop)
}

function NoFire()
{
  if (Dis()) return

  var prm="w4opt.NoFire"

  <m:if expr='$$NOSHOWFIRE^W4OPT' >
    <m:if expr='($G(%ARG("SOPT"))="POPVW")=0' >
     var a=<m:serverExec expr='D SEND2FIRE^W4OPT(0) W 1' varName='PRM' varValue='prm' />
     MsgI("FIRECANCELED")
     Sleep(1)
     parent.ord.location.reload()
     parent.bot.Back2Menu("POP")
     return
    </m:if>

    <m:if expr='$G(%ARG("SOPT"))="POPVW"' >
     var prm="w4opt.NoFire"
     var a=<m:serverExec expr='D SENDFIREVW^W4OPT(0) W 1' varName='PRM' varValue='prm' />
     MsgI("FIRECANCELED")
     Sleep(1)
     parent.ord.location.reload()
     return
    </m:if>
   </m:if>

  var a=<m:serverExec expr='D PUT^%W1PRM("NOFIRE",1) W 1' varName='PRM' varValue='prm' />
  var dop=""
  <m:if expr='$G(%ARG("SOPT"))="POPVW"' >
  dop="&ORDVW=1"
  </m:if>
  ShowPrinters('&FIRE=1'+dop)
}

function ShowDiscount(it)
{
 PutHrf("HRFOPT",self.location.href)

 //alert("ShowDiscount. it="+it)
 if ( typeof it == 'undefined' ) it=''

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4discount.jsp?JB="+GetJB()+"&VZ=ASK&FIRST=1"
 if ( it == '1' )
  { to=to+"&ITEM=1" }
 
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="<m:out expr='$$^W4KF(210)' >px"
 fr.style.width="<m:out expr='$$^W4KF(300)' />px"
 if ( Small() ) fr.style.width="550px"

 fr.style.height="85%"
 if ( Small() ) fr.style.height="700px"

 fr.style.top="<m:out expr='$$^W4KF(30)'/>px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
 //alert("ShowDisc")
}

function ShowPrinters(dop)
{
 if ( typeof dop == 'undefined' ) dop=""
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 //var to="w4fire.jsp?JB="+GetJB()+"&FIRST=1"
 var to="w4choiceprn.jsp?JB="+GetJB()+dop+"&FIRST=1"+dop
 fr.src=to
 //alert("src="+fr.src)
 var wd=50
 var frord=parent.ord
 if ( frord== null || frord == undefined ) wd=wd-10
 fr.style.left=((100-wd)/2)+"%"
 fr.style.width=wd+"%"
 if ( Small() ) fr.style.width="550px"
 fr.style.height="90%"
 if ( Small() ) fr.style.height="700px"
 fr.style.top="5%"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
 //alert("ShowDisc")
}

function EraseTbl(dlv)
{
 var et="ERASETBL"
 if ( typeof dlv !== null && typeof dlv !== undefined )
 {
  if ( dlv == '1' ) et="ERASEDLV"
 }
 setCookie("PSW" +GetJB(),et,1)
 
 <m:if expr='$$MGR^W4KOTMLZ'>
  PswOk()
  return
 </m:if>

 ShowPsw(2)
}

function EraseTable(dlv,dop)
{
 if (Dis()) return
 if ( typeof dlv == 'undefined' ) dlv="" 
 if ( typeof dop == 'undefined' ) dop="" 
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to
 if ( dop !== "" ) hd=dop 
 if ( dlv == '1' )
 {
  var hd="ERSDLV"
  to="w4kb.jsp?JB="+GetJB()+"&HEAD="+hd+"&MAXL=11"
 }
 else
 { 
  var hd="ERSTBL"
  to="w4kb.jsp?JB="+GetJB()+"&HEAD="+hd+"&MAXL=3"
 }

 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="40%"
 fr.style.width="<m:out expr='$$^W4KF(320)' />px"
 if ( Small() ) fr.style.width="550px"
 fr.style.height="<m:out expr='$$^W4KF(510)' />px"
 if ( Small() ) fr.style.height="700px"
 fr.style.top="<m:out expr='$$^W4KF(100)' />px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function AskTrans()
{
 var fr=document.getElementById("ifrmenu")
 PrmIfr(fr,<m:out expr='$$^W4KF(200)' />,<m:out expr='$$^W4KF(300)' />)
 fr.src="w4yesno.jsp?JB="+GetJB()+"&YES=parent.Send2Shva()&NO=parent.ifrHide(\'MUST\',\'ifrmenu\')"
}

function Send2Shva()
{
 if (Dis()) return
 PutHrf("HRFS",HrefWithoutFirst(self))
 self.location.replace("w4crtrn.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&FIRST=1")
}

function ShvaReports()
{
 PutHrf("HRFS",HrefWithoutFirst(self))
 self.location.replace("w4shv.jsp?JB="+GetJB()+"&FIRST=1")
}

function CloseMyCheckWaiterCalls()
{
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFMC",hrf)
  var to="w4mcclstb.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
}

function DelMyCheckOrder()
{
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFMC",hrf)
  var to="w4mcclo.jsp?JB="+GetJB()+"&DEL=1&FIRST=1"
  self.location.replace(to)
}

function CloseMyCheckOrder()
{
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFMC",hrf)
  var to="w4mcclo.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
}

function OptClick(opt)
{
 var ifr=GetId("ifr")
 
 if (ifr !== undefined && ifr !== null )
  { if (ifr.style.visibility == 'visible' ) return ;}

}

function PresentWatch()
{
 if (Dis()) return
 PutHrf("HRFB-S",HrefWithoutFirst(self))
 self.location.replace("w4clk.jsp?JB="+GetJB()+"&VP=CLK&VZ=WORKERNUMBER&FIRST=1")
}


function DeletePrintFile()
{
 if (Dis()) return
 var prm="w4opt.DeletePrintFile"
 var a=<m:serverExec expr='D DELPRNFL^W4SERV W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
}

function LoadPrintProgramms()
{
 if (Dis()) return
 var prm="w4opt.LoadPrintProgramms"
 var a=<m:serverExec expr='D LOADPRNPRG^W4SERV W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
}

function CheckPrinters()
{
 if (Dis()) return
 var prm="w4opt.CheckPrinters"
 var a=<m:serverExec expr='D CHECKPRN^W4SERV W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
}

function DelChkPrn()
{
  ShowPrinters('&DELCHKPRN=1')
}

function TipMz()
{
 if (Dis()) return
 PutHrf("HRFO",HrefWithoutFirst(self))
 self.location.replace("w4tipmz.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1")
}

function SearchItemByName()
{
 if (Dis()) return
 PutHrf("HRFO",HrefWithoutFirst(self))
 self.location.replace("w4abc.jsp?JB="+GetJB()+"&SHID=SRCH&TXT=~~<TOFINDTYPEBEGNAME&FIRST=1")
}

function SearchItemByCode()
{
 if (Dis()) return
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4kb.jsp?JB=<m:out expr='$G(JB)' />&HEAD=SEARCHITEMBYCODE&MAXL=8"
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="<m:out expr='$$^W4KF(210)' />px"
 fr.style.width="<m:out expr='$$^W4KF(320)' />px"
 if ( Small() ) fr.style.width="550px"
 fr.style.height="<m:out expr='$$^W4KF(420)' />px"
 if ( Small() ) fr.style.height="700px"
 fr.style.top="<m:out expr='$$^W4KF(60)' />px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ItemZero()
{
 if (Dis()) return
 if (TableIsBusy() ) return

 var codpsw="PSW"+GetJB()
 var codpswvl=getCookie(codpsw)
 //alert("codpswvl="+codpswvl)
 if ( codpswvl !== null && codpswvl !== undefined )
 {
  if ( codpswvl == "ITEMZERO" ) 
  {
     ItemZeroDetails()
     return
  }
 }

 <m:if expr='$$NOPSWZERO^W4PRM' >
     ItemZeroDetails()
     return
 </m:if>

 setCookie("PSW"+GetJB(),"ITEMZERO",1)
 ShowPsw('ZERO')
}

function ItemZeroDetails()
{
 if (Dis()) return
 PutHrf("HRFO",HrefWithoutFirst(self))
 var prm="w4opt.ItemZeroDetails"

 self.location.replace("w4abc.jsp?JB="+GetJB()+"&SHID=ZERO&TXT=~~<m:out expr='$$TV^%W1DICT($$^%W1LNG,"ZERONAME")' />&FIRST=1")
}

function ItemsRemainderTable()
{
 if (Dis()) return
 ShowRemaind()
}

function ChangeDlv(prm)
{
 if (Dis()) return
 if ( typeof prm == 'undefined' ) prm='' 
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4kb.jsp?JB=<m:out expr='$G(JB)' />&HEAD=CHNDLV"
 if ( prm =='%' ) to=to+"P"
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="40%"
 fr.style.width="<m:out expr='$$^W4KF(300)' />px"
 if ( Small() ) fr.style.width="550px"
 fr.style.height="<m:out expr='$$^W4KF(480)' />px"
 if ( Small() ) fr.style.height="700px"
 fr.style.top="<m:out expr='$$^W4KF(60)' />px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Calculator()
{
 if (Dis()) return
 //BOCalc()

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4kb.jsp?JB=<m:out expr='$G(JB)' />&CALC=1&MAXL=12"
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="33%"
 fr.style.width="<m:out expr='$$^W4KF(300)' />px"
 if ( Small() ) fr.style.width="550px"
 fr.style.height="<m:out expr='$$^W4KF(520)'/>px"
 if ( Small() ) fr.style.height="700px"
 fr.style.top="60px"
 if ( Tablet() )
 { 
  fr.style.top="15px"
 }

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ShowCSRFilm()
{
 var hrfm=self.location.href 
 PutHrf("HRFM",hrfm)
 self.location.replace("w4serkup.jsp?JB="+GetJB()+"&FIRST=1")
}

function ShowCSRFilmVw()
{
 var hrfm=parent.location.href 
 PutHrf("HRFM",hrfm)
 parent.location.replace("w4serkup.jsp?JB="+GetJB()+"&FIRST=1")
}

function CopyZReport()
{
 if (Dis()) return
 if (TableIsBusy() ) return

 <m:if expr='$$MGR^W4OPT' >
  ZReportCopy()
  return
 </m:if>

 setCookie("PSW"+GetJB(),"ZREPORT",1)
 ShowPsw()
}

function ValioCardMenu()
{
 if (Dis()) return
 PutHrf("HRFWV",HrefWithoutFirst(parent))
 parent.location.replace("w4opt.jsp?JB="+GetJB()+"&SOPT=WVPOP&FIRST=1")
}

function InitCardVC()
{
 PutHrf("HRFWVPOP",HrefWithoutFirst(self))
 var to="w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ=ACT&HD=INITCARD&FIRST=1"
 self.location.replace(to)
}

function CancelInitCardVC()
{
 PutHrf("HRFWVPOP",HrefWithoutFirst(self))
 var to="w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ=DEACT&HD=CANCELINITCARD&FIRST=1"
 self.location.replace(to)
}

function GetDetailsCardVC()
{
 PutHrf("HRFWVPOP",HrefWithoutFirst(self))
 var to="w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ=DETAILS&HD=GETDETAILSCARD&FIRST=1"
 self.location.replace(to)
}

function LoadBudget2CardVC()
{
 PutHrf("HRFWVPOP",HrefWithoutFirst(self))
 var to="w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ=LOADC&HD=LOADBUDGET2CARD&FIRST=1"
 self.location.replace(to)
}

function VCSite()
{
 PutHrf("HRFWVPOP",HrefWithoutFirst(self))
 var to="http://www.valuecard.co.il/terminal/CustomerRedirector.asp?TerminalId=<m:out expr='$G(@$$^WVG@("POSID"))' />"
 //var to="http://www.valuecard.co.il?JB="+GetJB()
 CallIfr(to,"ifr",self,10,"90%","90%")
}

function DeleteLoading()
{
 PutHrf("HRFWVPOP",HrefWithoutFirst(self))
 var to="w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ=DELLOAD&HD=DELETELOADING&FIRST=1"
 self.location.replace(to)
}

function ExitVC()
{
 var prm="w4opt.ExitVC"
 var a=<m:serverExec expr='D RESTHZM^W4OPT W 1' varName='PRM' varValue='prm' />
 
 BackHref("HRFWV")
}

function BusinessLogicMenu()
{
 if (Dis()) return
 PutHrf("HRFWB",HrefWithoutFirst(parent))
 parent.location.replace("w4opt.jsp?JB="+GetJB()+"&SOPT=WBPOP&FIRST=1")
}

function BLInitCard()
{
 var prm="w4opt.BLInitCard"
 var a=<m:serverExec expr='D ^WBINIT D SET^WBPARAM("ACT",1) W 1' varName='PRM' varValue='prm' />

 <m:if expr='$$MULTY^WBCLUB&($G(%ARG("CLUB"))="")' >
 WbClub("parent.BLInitCard1(par)" )
 return
 </m:if>

 BLInitCard1()
}

function BLInitCard1(vl)
{
 if ( typeof vl == 'undefined' ) vl=""
 //alert("BLInitCard1.vl="+vl) 
 var prm=vl
 var a=<m:serverExec expr='D SET^WBPARAM("CLUB",PRM) W 1' varName='PRM' varValue='prm' />
 //alert("BLInitCard1.a="+a) 
 var to="w4prmdef.jsp?JB="+GetJB()
 to=to+"&SCRN=WBADVSRC&OUTPROC=self.WbShowList()&HD=INITCARD&VIRTKB=1&FIRST=1"
 //alert("to="+to)
 WbShowIfr(to)
}

function BLCancelCard()
{
 var prm="w4opt.BLInitCard"
 var a=<m:serverExec expr='D ^WBINIT D SET^WBPARAM("DEACT",1) W 1' varName='PRM' varValue='prm' />
 var to="wbcard.jsp?JB="+GetJB()+"&HD=CANCELLINGCARD&FIRST=1"
 WbShowIfr(to)
 
}

function BLCustomStatus()
{
 var prm="w4opt.BLCustomStatus"
 var a=<m:serverExec expr='D ^WBINIT D SET^WBPARAM("STAT",1) W 1' varName='PRM' varValue='prm' />
 var to="wbcard.jsp?JB="+GetJB()+"&HD=CUSTOMSTATUS&FIRST=1"
 WbShowIfr(to)
}

function BLGetCustomDetails()
{
 var prm="w4opt.BLGetCustomDetails"
 var a=<m:serverExec expr='D ^WBINIT D SET^WBPARAM("CUSTDET",1) W 1' varName='PRM' varValue='prm' />
 var to="wbcard.jsp?JB="+GetJB()+"&HD=CUSTOMERDETAILS&FIRST=1"
 WbShowIfr(to)
}

function BLUpdateCustomDetails()
{
 var prm="w4opt.BLUpdateCustomDetails"
 var a=<m:serverExec expr='D ^WBINIT D SET^WBPARAM("CUSTUPD",1) W 1' varName='PRM' varValue='prm' />
 var to="wbcard.jsp?JB="+GetJB()+"&HD=CUSTOMUPDATE&FIRST=1"
 WbShowIfr(to)
}

function BLCreateNewCustom()
{
 var prm="w4opt.BLCreateNewCustom"
 var a=<m:serverExec expr='D ^WBINIT D SET^WBPARAM("CUSTNEW",1) W 1' varName='PRM' varValue='prm' />
 var to="wbcard.jsp?JB="+GetJB()+"&HD=CUSTOMCREATE&FIRST=1"
 WbShowIfr(to)
}

function BLGetCardBalance()
{
 var prm="w4opt.BLGetCardBalance"
 var a=<m:serverExec expr='D ^WBINIT D SET^WBPARAM("ITRA",1) W 1' varName='PRM' varValue='prm' />
 var to="wbcard.jsp?JB="+GetJB()+"&HD=CUSTOMBALANCE&FIRST=1"

 WbShowIfr(to)
}

function BLLoadBudget2Card()
{
 PutHrf("HRFWBPOP",HrefWithoutFirst(self))
 var prm="w4opt.BLLoadBudget2Card"
 var a=<m:serverExec expr='D ^WBINIT D SET^WBPARAM("LOADC",1) W 1' varName='PRM' varValue='prm' />
 var to="wbcard.jsp?JB="+GetJB()+"&HD=LOADBUDGET2CARD&FIRST=1"
 WbShowIfr(to)
}

function BLDeleteLoading()
{
 PutHrf("HRFWBPOP",HrefWithoutFirst(self))
 var prm="w4opt.BLDeleteLoafing"
 var a=<m:serverExec expr='D ^WBINIT D SET^WBPARAM("DELLOAD",1) W 1' varName='PRM' varValue='prm' />

 var to="wbcard.jsp?JB="+GetJB()+"&HD=DELETELOADING&FIRST=1"

 WbShowIfr(to)
}

function BLExit()
{
 var prm="w4opt.BLExit"
 var a=<m:serverExec expr='D RESTHZM^W4OPT W 1' varName='PRM' varValue='prm' />
 
 BackHref("HRFWB")
}

function MPMenu()
{
 if (Dis()) return
 PutHrf("HRFWM",HrefWithoutFirst(parent))
 parent.location.replace("w4opt.jsp?JB="+GetJB()+"&SOPT=WMPOP&FIRST=1")
}

function MPInitCard()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFMP",hrf)
 var prm="w4opt.MPInitCard"
 var a=<m:serverExec expr='D ^WMINIT D SET^WMPARAM("INITCARD",1) W 1' varName='PRM' varValue='prm' />
 var to="wmcard.jsp?JB="+GetJB()+"&HD=INITCARD&FIRST=1"
 WmShowIfr(to)
}

function MPBalance()
{
 var prm="w4opt.MPInitCard"
 var a=<m:serverExec expr='D ^WMINIT D SET^WMPARAM("BALANCE",1) W 1' varName='PRM' varValue='prm' />
 var to="wmcard.jsp?JB="+GetJB()+"&HD=WHATBALANCE&FIRST=1"
 WmShowIfr(to)
}

function MPStatus()
{
 var prm="w4opt.MPInitCard"
 var a=<m:serverExec expr='D ^WMINIT D SET^WMPARAM("STATUS",1) W 1' varName='PRM' varValue='prm' />
 var to="wmcard.jsp?JB="+GetJB()+"&HD=GETCARDDETAILS&FIRST=1"
 WmShowIfr(to)
}

function MPLoadBudget2Card()
{
 PutHrf("HRFMP",HrefWithoutFirst(self))
 var prm="w4opt.MPLoadBudget2Card"
 var a=<m:serverExec expr='D ^WMINIT D SET^WMPARAM("LOADC",1) W 1' varName='PRM' varValue='prm' />
 var to="wmcard.jsp?JB="+GetJB()+"&HD=LOADBUDGET2CARD&FIRST=1"
 WmShowIfr(to)
}

function MPDeleteLoading()
{
 PutHrf("HRFMP",HrefWithoutFirst(self))
 var prm="w4opt.MPDeleteLoafing"
 var a=<m:serverExec expr='D ^WMINIT D SET^WMPARAM("DELLOAD",1) W 1' varName='PRM' varValue='prm' />

 var to="wmcard.jsp?JB="+GetJB()+"&HD=DELETELOADING&FIRST=1"

 WmShowIfr(to)
}

function MPInitDay()
{
 PutHrf("HRFMP",HrefWithoutFirst(self))
 var prm="w4opt.MPInitDay"
 var a=<m:serverExec expr='D ^WMINIT W $$^WMINDAY' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a !== '0' )
 { 
   WmMsg(a)
   return
 } 

 MsgI("DONE")
}

function MPReports()
{
 PutHrf("HRFMP",HrefWithoutFirst(self))
 var to="wmrep.jsp?JB="+GetJB()+"&FIRST=1"
 self.location.replace(to)
}

function MPExit()
{
 var prm="w4opt.MPExit"
 var a=<m:serverExec expr='D RESTHZM^W4OPT W 1' varName='PRM' varValue='prm' />
 
 BackHref("HRFWM")
}

function GiftCoupon()
{
  <m:if expr='$$GCOUPIT^W4PRM&$D(@$$^W4TMPORD@(1))'>
   MsgI("ORDERHASOTHERITEMS")
   return 
  </m:if>

  PutHrf("HRFOPT",self.location.href)
  var to="w4gcoup.jsp?JB="+GetJB()+"&VP=<m:out expr='$$VP^W4GCOUP' />&VZ=PAY&FIRST=1"
  <m:if expr='($G(%ARG("SOPT"))="POP")=0'>
   CallIfr(to,"ifrmsg",self,100,"50%","70%")
   return
  </m:if>

  self.location.replace(to)
}

function AdvancePayment()
{
  PutHrf("HRFOPT",self.location.href)
  var to="w4advpay.jsp?JB="+GetJB()+"&VP=ADVPAY&VZ=PAY&FIRST=1"
  CallIfr(to,"ifrmsg",self,"10%","60%","80%")
}

function CustomBalance()
{
 PutHrf("HRFOPT",self.location.href)
 var to="w4lkitra.jsp?JB="+GetJB()+"&VP=ITRA&VZ=ITRA&FIRST=1"
 var wd="55%"

 <m:if expr='$G(%ARG("SOPT"))="POPSH"'>
  wd="35%"
 </m:if>

 if ( Tablet() )
 {
  Top="1%"
  Hg="98%"
 }

 CallIfr(to,"ifrmsg",self,Top,wd,Hg)
}

function PlaceOrder()
{
 <m:if expr='$$MGR^W4KOTMLZ'>
  var hrfm=self.location.href 
  PutHrf("HRFM",hrfm)
  self.location.replace("w4ordplc.jsp?JB="+GetJB()+"&FIRST=1")
  return
 </m:if>

 PutHrf("HRFOPT",self.location.href)
 var prm="w4opt.PlacOrder"
 var VIEW="&VIEW=1"
 <m:if expr='$$MGR^W4KOTMLZ'>
  VIEW=""
 </m:if>

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("DT",$$^W4DZ) D GET^W4ORDPLC W 1' varName='PRM' varValue='prm' />
 to="w4sp.jsp?JB="+GetJB()+"&SCR=W4ORDPLC&GLOB=TMPPLC&WIN=ifr&FIRST=1"+VIEW
 CallIfr(to,"ifr",self,10,"96%","90%","2%","5%")
}

function ChangePrintersConfiguration()
{
 to="w4chncnf.jsp?JB="+GetJB()+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"40%","60%","25%","15%")
}

function PhoneBook()
{
 PutHrf("HRFSPV",HrefWithoutFirst(self))
 self.location.replace("w4spv.jsp?JB="+GetJB()+"&GLOB=TEL&FIRST=1")
}

function OnLoad()
{
 <m:if expr='$$GET^%W1PRM("SHIDH")' >
  DiscPercentPerItem()
  return
 </m:if>
 
 var ItZero=getCookie("ITEMZEROARG"+GetJB())
 if ( ItZero !== null && ItZero !== undefined )
 { 
  setCookie("ITEMZEROARG"+GetJB(),"",0)
  if ( ItZero == '1' )
  { 
   ItemZero()
   return
  } 
 }
 
}

function Dis()
{
 var ifr=GetId("ifr")
 
 if (ifr !== undefined && ifr !== null )
  { if (ifr.style.visibility == 'visible' ) return true }

 var ifr=GetId("ifrmsg")
 
 if (ifr !== undefined && ifr !== null )
  { if (ifr.style.visibility == 'visible' ) return true }

 return false
}

function PresentWorkersReport()
{
 var prm="w4opt.PresentWorkersReport"
 var a=<m:serverExec expr='D KILL^%W1PRM("CURSORT") W 1' varName='PRM' varValue='prm' />
 PutHrf("REPBACK",HrefWithoutFirst(self))
 self.location.replace("w4repscrto.jsp?JB="+GetJB()+"&FIRST=1&REPN=W4LEVSPR")
}

function WorkersClockSystem()
{
 if (Dis()) return

 <m:if expr='$$MGR^W4OPT!($$MGR^W4KOTMLZ&($$PSWDRG^W4OPT("WORKERSYSTEM>")<3))' >
  ToWorkersClockSystem()
  return
 </m:if>

 setCookie("PSW"+GetJB(),"WORKERS",1)

 var lvl='<m:out expr='$$PSWDRG^W4OPT("WORKERSYSTEM>")' />'
 ShowPsw(lvl)
}

function ToWorkersClockSystem()
{
 var hrfm=HrefWithoutFirst(self)
 PutHrf("HRFM-S",hrfm)

 self.location.replace("w4shaon.jsp?JB="+GetJB()+"&FIRST=1")
}

function SendOrders()
{
 PutHrf("HREFDLV-S",parent.location.href)
 SaveTmpOrd()
 parent.location.replace("w4dlvord.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&DISPATH=1")
}

function TAWOrders()
{
 PutHrf("HREFDLV-S",parent.location.href)
 SaveTmpOrd()
 parent.location.replace("w4dlvord.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&DISPATH=1&TAW=1")
}

function CloseTable()
{
 EraseTable('0','CLSTBL')
}

function ChangeDlvPay()
{
 if (Dis()) return
 if (TableIsBusy() ) return
 setCookie("PSW"+GetJB(),"CHNDLV",1)
 ShowPsw()
}

function ChangeDlvPrcPay()
{
 if (Dis()) return
 if (TableIsBusy() ) return
 setCookie("PSW"+GetJB(),"CHNDLVP",1)
 ShowPsw()
}

function SlHfkMzm()
{
 PutHrf("HRB",HrefWithoutFirst(self))
 var to="w4slhfk.jsp?JB="+GetJB()+"&FIRST=1"
 self.location.replace(to)
}

function OnUnload()
{
 setCookie("PSW"+GetJB(),"",0)
}

</script>

</head>

<body id="BodyId" class="bodybg" onLoad="OnLoad()" onUnload="OnUnload()" > >

<%@ include file="w1toltip.jsp" %>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifritra" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmenu" class="ifr"></iframe>

<div style="position:absolute;top:0;left:0;padding:0px;width:100%;height:100%">
 <m:exec expr='D ^W4OPT($G(%ARG("SOPT")))' />
</div>
</m:session>

</body> 
</html>


















































































