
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

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4showend.jsp" %>
<%@ include file="w3calc.jsp" %>
<%@ include file="wbproc.jsp" %>
<%@ include file="wmproc.jsp" %>
<%@ include file="w4opt1.jsp" %>

function SendMsg()
 {
   MsgI("MESSAGESENDED")
 }

function SearchOrder()
{
 PutHrf("HREFLS-S",HrefWithoutFirst(self))
 parent.location.replace("w4fnd.jsp?JB="+GetJB()+"&VP=FNDORD&VZ=ORDNMB&FIRST=1")
}

function CloseDay()
{
 if (Dis()) return
 var hrfm=self.location.href 
 PutHrf('HRFM-S',hrfm)
 PutHrf('HRFBACK-S',GoHome4())
 self.location.replace("w4clsd.jsp?JB="+GetJB()+"&FIRST=1")
}

function Back2Table(opt)
{
 //alert("back2table")
 var prm="w4opt.Back"
 <m:if expr='$G(%ARG("SOPT"))="POPBO"'>
  var to="w5bo.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&LNG=<m:out expr='$$BOLNG^W4MAIN' />"
  //alert("to="+to)
  self.location.replace(to)
  return
 </m:if>

 if (BackHref("HRFBACK") ) return

 var to="w4main.jsp?MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&NEW=1"
 parent.location.replace(to)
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

function Discount()
{
 if (Dis()) return
 setCookie("PSW"+GetJB(),"DISCNIS",1)
 ShowPsw()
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

function ItemsTable()
{
 if (Dis()) return
 if (TableIsBusy() ) return

 <m:if expr='$$MGR^W4OPT!($$MGR^W4KOTMLZ&($$PSWDRG^W4OPT("ITEMSSYSTEM>")<3))' >
  ToItemsTable()
  return
 </m:if>

 setCookie("PSW"+GetJB(),"ITTBL",1)
 ShowPsw()
}

function ToItemsTable()
{
 PutHrf("HRFB2M-S",HrefWithoutFirst(self))
 var nopic='<m:out expr='+$G(@$$^W4PRM@("PICIT"))=0' />'
 var to="w3prted.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&NOPICTURES="+nopic+"&CSR=1"
 self.location.replace(to)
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
 PutHrf("HRFB-S",HrefWithoutFirst(self))
 self.location.replace("w4cust.jsp?JB="+GetJB()+"&FIRST=1")
}

function SystemParameters()
{
 if (Dis()) return
 PutHrf("HRFSRV-S",HrefWithoutFirst(parent))
 parent.location.replace("w4sysprm.jsp?JB="+GetJB()+"&FIRST=1")
}

function QueriesAndReports()
{
 var hrf=self.location.href
 PutHrf("HRFBACK-S",hrf)
 self.location.replace("w4reports.jsp?JB="+GetJB()+"&FIRST=1")
}

function HoweverPainting()
{
 if (Dis()) return
 PutHrf("HRFSRV-S",HrefWithoutFirst(parent))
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

function CatalogUpdate()
{
 var prm="CatalogUpdate"
 var a=<m:serverExec expr='K @$$^W4PARCAT D CRTMPTF^W4HZTFR D:$$SUPER^W3PRM ^W4TMPWRD(JB) D:$$NEWMLY^W4PRM ^W4IDKMLP W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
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
  var to= "w4cardit.jsp?JB="+GetJB()+"&FIRST=1"
  <m:if expr='$$SUPER^W3PRM'> 
   to="w4mlprt.jsp?JB="+GetJB()+"&FIRST=1"
  </m:if>

  win.location.replace(to)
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

function ToItemsSystem()
{
  PutHrf("HRFB2M-S",HrefWithoutFirst(self))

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
  PutHrf("HRFB2M-S",HrefWithoutFirst(self))
  self.location.replace("w4tables.jsp?JB="+GetJB()+"&FIRST=1")
}

function WorkerCard()
{
 PutHrf("HRFSPV-S",HrefWithoutFirst(self))
 self.location.replace("w4spv.jsp?JB="+GetJB()+"&SCR=W4LEVPR&GLOB=NAME&NODEL=1&FIRST=1&FREE=1")
}

function ZReportCopy()
{
 var hrfm=self.location.href 
 PutHrf("HRFM-S",hrfm)
 self.location.replace("w4copyz.jsp?JB="+GetJB()+"&FIRST=1")
}

function PswOk()
{
  ifrHide('MUST')

  var a=getCookie("PSW"+GetJB())
  //alert("PswOk:a="+a)

  //setCookie("PSW"+GetJB(),"",0)

  if (a == "OD" || a == "SISPTM" )
   {
     OpenDraw1();
     ParentReload();
     return;
   }

  if ( a== "DISC" || a == "DISCNIS" )
   {
    ShowDiscount(a)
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

  if ( a== "ITTBL" )
   {
    ToItemsTable()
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

  if ( a== "RCNFG" )
   {
     RcnfgSmartCash1()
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
   OrdReload()
   parent.bot.Back2Menu("POP")
   return 
  </m:if>

  var dop=""
  <m:if expr='$G(%ARG("SOPT"))="POPVW"' >
  dop="&ORDVW=1"
  </m:if>

  ShowPrinters('&FIRE=1'+dop)
}

function OrdReload()
{
  var pord=POrd()
  if ( pord !== null && pord !== undefined )
  {
   pord.location.reload()
  }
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
     OrdReload()
     parent.bot.Back2Menu("POP")
     return
    </m:if>

    <m:if expr='$G(%ARG("SOPT"))="POPVW"' >
     var prm="w4opt.NoFire"
     var a=<m:serverExec expr='D SENDFIREVW^W4OPT(0) W 1' varName='PRM' varValue='prm' />
     MsgI("FIRECANCELED")
     Sleep(1)
     OrdReload()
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
 PutHrf("HRFOPT-S",self.location.href)

 //alert("ShowDiscount. it="+it)
 if ( typeof it == 'undefined' ) it=''

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4discount.jsp?JB="+GetJB()+"&VZ=ASK&FIRST=1"
 if ( it == '1' )
  { to=to+"&ITEM=1" }
 else if ( it.length > 0 ) { to=to+"&"+it+"=1" }
 
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="<m:out expr='$$^W4KF(210)' />px"
 fr.style.width="<m:out expr='$$^W4KF(350,1)' />px"
 if ( Small() ) fr.style.width="550px"

 fr.style.height="94%"

 if ( +TabletValue() == 2 ) { fr.style.height="60%"; fr.style.width="600px" ; fr.style.left="140px" }

 fr.style.top="<m:out expr='$$^W4KF(20)'/>px"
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
 var frord=POrd()
 if ( frord== null || frord == undefined ) wd=wd-10
 fr.style.left=((100-wd)/2)+"%"
 fr.style.width=wd+"%"
 if ( Small() ) fr.style.width="550px"
 fr.style.height="90%"
 if ( TabletValue() == '2' ) fr.style.height="700px"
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
 fr.style.width="<m:out expr='$$^W4KF(350,1)' />px"
 if ( Small() ) fr.style.width="550px"
 fr.style.height="<m:out expr='$$^W4KF(580,1)' />px"
 if ( Small() ) fr.style.height="700px"
 fr.style.top="<m:out expr='$$^W4KF(100)' />px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ErsCredWork()
{
  var prm="w4opt.ErsCredWork"
  var a=<m:serverExec expr='W $$ERSSHV^W4OPT' varName='PRM' varValue='prm' />
  if ( a !=='0' ) { MsgI("ERROR "+a) ; return }
  MsgI("DONE")
}

function RestEMV()
{
  var prm="w4opt.RestEMV"
  var a=<m:serverExec expr='W $$RESTEMV^W4OPT' varName='PRM' varValue='prm' />
  if ( a !=='0' ) { MsgI("ERROR "+a) ; return }
  MsgI("DONE")
}

function MvTbProtocol()
{
 var to="w4mvtbp.jsp?JB="+GetJB()+"&DT=<m:out expr='$$^W4DZ'/>&FIRST=1"
 CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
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
 PutHrf("HRFS-S",HrefWithoutFirst(self))
 var a="<br><br><br><p align='center' dir=<m:out expr='$$^%W1DIR'/> ><m:out expr='$$^%W1DICT("WAIT")' />"
 document.writeln(a)
 self.location.replace("w4crtrn.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&FIRST=1&ASKCOPY=1")
}

function ShvaReports()
{
 <m:if expr='($$EMV^W4PRM=4)=0'>
 PutHrf("HRFS-S",HrefWithoutFirst(self))
 self.location.replace("w4shv.jsp?JB="+GetJB()+"&FIRST=1")
 return
 </m:if>

 var to="https://reports.pelecard.biz/Account/Login?ReturnUrl=%2f%d7%90%d7%99%d7%aa%d7%95%d7%a8-%d7%a2%d7%a1%d7%a7%d7%90%d7%95%d7%aa"
 OpenWin(to)
}

function CloseMyCheckWaiterCalls()
{
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFMC-S",hrf)
  var to="w4mcclstb.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
}

function DelMyCheckOrder()
{
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFMC-S",hrf)
  var to="w4mcclo.jsp?JB="+GetJB()+"&DEL=1&FIRST=1"
  self.location.replace(to)
}

function CloseMyCheckOrder()
{
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFMC-S",hrf)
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
 PutHrf("HRFCLK-S",HrefWithoutFirst(self))
 //var to="w4hzgmlz.jsp?JB="+GetJB()
 //PutHrf("HRFB-S",to)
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
 var a=<m:serverExec expr='D ^W4RLD W 1' varName='PRM' varValue='prm' />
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
 PutHrf("HRFO-S",HrefWithoutFirst(self))
 <m:if expr='+$$TIPMZM^W4PRM=0!$$MGR^W4KOTMLZ'>
 self.location.replace("w4tipmz.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1")
 return
 </m:if>

 <m:if expr='+$$TIPMZM^W4PRM'>
 PutHrf("HRFM-S",HrefWithoutFirst(self))
 var to="w4tipmz3.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1&CSR=1"
 
 self.location.replace(to)
 </m:if>
}

function CashInvest2CSR()
{
  var hrf=HrefWithoutFirst(self)

  PutHrf("HRFC-S",hrf)
  var to="w4cash.jsp?JB="+GetJB()+"&FIRST=1&HFKD=1"
  self.location.replace(to)
}

function CashCounting()
{
  var hrf=HrefWithoutFirst(self)

  PutHrf("HRFC-S",hrf)
  var to="w4cash.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
}

var tmzsm=null 
var maxmzsm=60
var shmzsm=0

function RegMzSm()
{
     var sid='<m:out expr='$G(@$$^W4PRM@("MZSM","SID"))' />'
     var to='<m:out expr='$G(@$$^W4PRM@("MZSM","URLREG"))' />'
     if ( to=="" ) to="https://posapi.damkasys.co.il/api/v1/coc/add-webhook"

     to=to+"?showPanel=hide"
     to=to+"&secretKey="+sid
     //alert("w4opt.SmartCash1.to="+to)

     //CallIfr(to,"ifr",self,10,"1%","1%","1%","1%",'1')
     if ( FetchIfr(to) )
{
      MsgA("DONE")
     }
      parent.location.reload()
}

function SmartCash(opt)
{
     if ( typeof opt == "undefined" ) return

     var req=""; var method=""
     if ( opt == '2') req="refill"  
     if ( opt == '4' ) { req="collect" ; method="1" }
     if ( req == "" ) return

     var sid='<m:out expr='$G(@$$^W4PRM@("MZSM","SID"))' />'
     var to='<m:out expr='$G(@$$^W4PRM@("MZSM","URL"))' />'
     if ( to=="" ) to="https://posapi.damkasys.co.il/api/v1/coc/payment"

     to=to+"?orderId=~"+GetJB()
     to=to+"&amount=999&secretKey="+sid
     to=to+"&request="+req
     if ( method !=="" ) to=to+"&method="+method
     //alert("w4opt.SmartCash1.to="+to)

     CallIfr(to,"ifr",self,10,"1%","1%","1%","1%",'1')
     MsgA("DONE")
}

function RcnfgSmartCash()
{
 <m:if expr='$$PAPJ^W4PRM'>
  setCookie("PSW"+GetJB(),"RCNFG",1)
  ShowPsw('5')
  return
 </m:if>

 RcnfgSmartCash1()
}

function RcnfgSmartCash1()
{
  var hrf=HrefWithoutFirst(self)

  PutHrf("HRFC-S",hrf)
  var to="w4cash.jsp?JB="+GetJB()+"&FIRST=1&HFKD=2"
  self.location.replace(to)
}

function ArmCollect()
{
  var hrf=HrefWithoutFirst(self)

  PutHrf("HRFC-S",hrf)
  var to="w4cash.jsp?JB="+GetJB()+"&FIRST=1&HFKD=3"
  self.location.replace(to)
}

function OpenCashDoor()
{
 var prm="w4opt.OpenCashDoor"
 var a=<m:serverExec expr='W $$OPENDOOR^W4CASHC' varName='PRM' varValue='prm' />
 if ( a !== "200" )
 {
   alert("Error "+a)
   return
 }

 MsgA("DONE")
}

function CashLevels()
{
 /*
 var prm="w4opt.CashLevels"
 var yes=null
 while ( yes !== "1" && yes !=="2")
 {
  yes=prompt(Txt4Msg("SENDORREPORT"),"2")
 }

 if ( yes == "1" )
 {
  var a=<m:serverExec expr='W $$LEVELS^W4CASHC' varName='PRM' varValue='prm' />
  if ( a !== "200" )
  {
   alert("Error "+a)
   return
  }

  var to="w4cshlv2.jsp?JB="+GetJB()
  CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
 }

if ( yes == "2" )
{
*/
   var hrf=self.location.href
   PutHrf("HRFC-S",hrf)
   var to="w4cshlv1.jsp?JB="+GetJB()+"&DAT=<m:out expr='+$H' />"
   self.location.replace(to)
 //}
}

function UpdMzSm()
{
 var to="w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMZSM&HD=MZSMPARAMETERS&FIRST=1&VWPRM=1"
 CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
}

function SearchItemByName()
{
 if (Dis()) return
 PutHrf("HRFO-S",HrefWithoutFirst(self))
 self.location.replace("w4abc.jsp?JB="+GetJB()+"&SHID=SRCH&TXT=~~<TOFINDTYPEBEGNAME&ABC=1&FIRST=1")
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
 fr.style.width="<m:out expr='$$^W4KF(350,1)' />px"
 if ( Small() ) fr.style.width="550px"
 fr.style.height="<m:out expr='$$^W4KF(580,1)' />px"
 if ( TabletValue() == '2' ) fr.style.height="700px"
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
 PutHrf("HRFO-S",HrefWithoutFirst(self))
 var prm="w4opt.ItemZeroDetails"

 self.location.replace("w4abc.jsp?JB="+GetJB()+"&SHID=ZERO&TXT=~~<m:out expr='$$TV^%W1DICT($$^%W1LNG,"ZERONAME")' />&ABC=1&FIRST=1")
}

function ItemsRemainderTable()
{
 if (Dis()) return

 <m:if expr='$$MGR^W4HZGSH' >
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  self.location.replace("w4prtend.jsp?JB="+GetJB()+"&FIRST=1")
  return
 </m:if>

 <m:if expr='$G(@$$^W4PRM@("POPITEND"))'>
  ShowPsw("POPITEND")
  return
 </m:if>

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
 fr.style.width="<m:out expr='$$^W4KF(350,1)' />px"
 if ( Small() ) fr.style.width="550px"
 fr.style.height="<m:out expr='$$^W4KF(580,1)' />px"
 if ( TabletValue() == '2' ) fr.style.height="700px"
 fr.style.top="<m:out expr='$$^W4KF(60)' />px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ShowCSRFilm()
{
 var hrfm=self.location.href 
 PutHrf("HRFM-S",hrfm)
 self.location.replace("w4serkup.jsp?JB="+GetJB()+"&FIRST=1")
}

function ShowCSRFilmVw()
{
 var hrfm=parent.location.href 
 PutHrf("HRFM-S",hrfm)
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

function ValioRegistration()
{
 if (Dis()) return
 PutHrf("HRFWV-S",HrefWithoutFirst(parent))
 var to="w4vcreg.jsp?JB="+GetJB()+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"94%","94%","3%","3%")
}

function ValioCardMenu()
{
 if (Dis()) return
 PutHrf("HRFWV-S",HrefWithoutFirst(parent))
 parent.location.replace("w4opt.jsp?JB="+GetJB()+"&SOPT=WVPOP&FIRST=1")
}

function InitCardVC()
{
 PutHrf("HRFWVPOP-S",HrefWithoutFirst(self))
 var to="w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ=ACT&HD=INITCARD&FIRST=1"
 self.location.replace(to)
}

function CancelInitCardVC()
{
 PutHrf("HRFWVPOP-S",HrefWithoutFirst(self))
 var to="w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ=DEACT&HD=CANCELINITCARD&FIRST=1"
 self.location.replace(to)
}

function GetDetailsCardVC()
{
 PutHrf("HRFWVPOP-S",HrefWithoutFirst(self))
 var to="w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ=DETAILS&HD=GETDETAILSCARD&FIRST=1"
 self.location.replace(to)
}

function LoadBudget2CardVC()
{
 PutHrf("HRFWVPOP-S",HrefWithoutFirst(self))
 var to="w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ=LOADC&HD=LOADBUDGET2CARD&FIRST=1"
 self.location.replace(to)
}

function VCSite()
{
 PutHrf("HRFWVPOP-S",HrefWithoutFirst(self))
 //var to="http://www.valuecard.co.il/terminal/CustomerRedirector.asp?TerminalId=<m:out expr='$G(@$$^WVG@("POSID"))' />"
 var to="http://www.valuecard.co.il/Mimshakgold?JB="+GetJB()
 var wd=0.96*InnerWidth(self)
 var left=0.02*InnerWidth(self)
 var hg=0.96*InnerHeight(self)
 var top=0.02*InnerHeight(self)
 //CallIfr(to,"ifr",self,10,"90%","90%")
 msgwin=dhtmlwindow.open('msg', 'iframe', to,'ValueCard Site','width='+wd+',height='+hg+',left='+left+',top='+top+',resize=0,scrolling=1','recal');
}

function DeleteLoading()
{
 PutHrf("HRFWVPOP-S",HrefWithoutFirst(self))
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
 PutHrf("HRFWB-S",HrefWithoutFirst(parent))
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
 PutHrf("HRFWBPOP-S",HrefWithoutFirst(self))
 var prm="w4opt.BLLoadBudget2Card"
 var a=<m:serverExec expr='D ^WBINIT D SET^WBPARAM("LOADC",1) W 1' varName='PRM' varValue='prm' />
 var to="wbcard.jsp?JB="+GetJB()+"&HD=LOADBUDGET2CARD&FIRST=1"
 WbShowIfr(to)
}

function BLDeleteLoading()
{
 PutHrf("HRFWBPOP-S",HrefWithoutFirst(self))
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
 PutHrf("HRFWM-S",HrefWithoutFirst(parent))
 parent.location.replace("w4opt.jsp?JB="+GetJB()+"&SOPT=WMPOP&FIRST=1")
}

function MPInitCard()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFMP-S",hrf)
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
 PutHrf("HRFMP-S",HrefWithoutFirst(self))
 var prm="w4opt.MPLoadBudget2Card"
 var a=<m:serverExec expr='D ^WMINIT D SET^WMPARAM("LOADC",1) W 1' varName='PRM' varValue='prm' />
 var to="wmcard.jsp?JB="+GetJB()+"&HD=LOADBUDGET2CARD&FIRST=1"
 WmShowIfr(to)
}

function MPDeleteLoading()
{
 PutHrf("HRFMP-S",HrefWithoutFirst(self))
 var prm="w4opt.MPDeleteLoafing"
 var a=<m:serverExec expr='D ^WMINIT D SET^WMPARAM("DELLOAD",1) W 1' varName='PRM' varValue='prm' />

 var to="wmcard.jsp?JB="+GetJB()+"&HD=DELETELOADING&FIRST=1"

 WmShowIfr(to)
}

function MPInitDay()
{
 PutHrf("HRFMP-S",HrefWithoutFirst(self))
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
 PutHrf("HRFMP-S",HrefWithoutFirst(self))
 var to="wmrep.jsp?JB="+GetJB()+"&FIRST=1"
 self.location.replace(to)
}

function MPExit()
{
 var prm="w4opt.MPExit"
 var a=<m:serverExec expr='D RESTHZM^W4OPT W 1' varName='PRM' varValue='prm' />
 
 BackHref("HRFWM")
}

function DfltCoupon()
{
 var hrf=self.location.href
 PutHrf("HRFOPT-S",hrf)
 var prm="w4opt.DfltCoupon"
 var a=<m:serverExec expr='D PUT^%W1PRM("TLDFLT",1) W 1' varName='PRM' varValue='prm' />
 GiftCoupon()
}

function GiftCoupon()
{
  <m:if expr='$$GCOUPIT^W4PRM&$D(@$$^W4TMPORD@(1))'>
   MsgI("ORDERHASOTHERITEMS")
   return 
  </m:if>

  PutHrf("HRFOPT-S",self.location.href)
  var to="w4gcoup.jsp?JB="+GetJB()+"&VP=<m:out expr='$$VP^W4GCOUP' />&VZ=PAY&W4OPT=<m:out expr='$G(%ARG("SOPT"))' />&FIRST=1"
  <m:if expr='($G(%ARG("SOPT"))="POP")=0'>
   CallIfr(to,"ifrmsg",self,100,"50%","70%")
   return
  </m:if>

  self.location.replace(to)
}

function AdvancePayment()
{
  PutHrf("HRFOPT-S",self.location.href)
  var to="w4advpay.jsp?JB="+GetJB()+"&VP=ADVPAY&VZ=PAY&FIRST=1"
  CallIfr(to,"ifrmsg",self,"10%","60%","80%")
}

function CustomBalance()
{
 PutHrf("HRFOPT-S",self.location.href)
 var to="w4lkitra.jsp?JB="+GetJB()+"&VP=ITRA&VZ=ITRA&FIRST=1"
 var Top="5%"
 var Hg="<m:out expr='$$^W4KF(580,1)' />px"

 wd="<m:out expr='$$^W4KF(350,1)' />px"

 if ( TabletValue() == '1' )
 {
  Top="1%"
  Hg="98%"
 }

 Left="35%"
 if ( TabletValue() == '2' )
 {
  Hg="60%"
  <m:if expr='$G(%ARG("SOPT"))="POP"'>
  Left="5%" 
  </m:if>
 }

 CallIfr(to,"ifrmsg",self,10,wd,Hg,Left,Top)
 //CallIfr(to,idifr,win,zi,wd,hg,left,top,noscroll)

}

function PlaceOrder()
{
 <m:if expr='$$MGR^W4KOTMLZ'>
  var hrfm=self.location.href 
  PutHrf("HRFM-S",hrfm)
  self.location.replace("w4ordplc.jsp?JB="+GetJB()+"&FIRST=1")
  return
 </m:if>

 PutHrf("HRFOPT-S",self.location.href)
 var prm="w4opt.PlacOrder"
 var VIEW="" //"&VIEW=1"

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
 PutHrf("HRFSPV-S",HrefWithoutFirst(self))
 self.location.replace("w4spv.jsp?JB="+GetJB()+"&GLOB=TEL&FIRST=1")
}

function ClubCustCard()
{
 PutHrf("HRFLM",HrefWithoutFirst(self))
 var prm="w4opt.ClubCustCard"
 var a=<m:serverExec expr='D SET^WLMPARAM("PROC","") W 1' varName='PRM' varValue='prm' />
 self.location.replace("wlmcard.jsp?JB="+GetJB()+"&FIRST=1")
}

function HbMasAuth()
{
 PutHrf("HRFB-S",HrefWithoutFirst(self))
 self.location.replace("w4vvhbms.jsp?JB="+GetJB()+"&FIRST=1")
}

function HbMasVvod()
{
 PutHrf("HRFB-S",HrefWithoutFirst(self))
 self.location.replace("w4vvhbms.jsp?JB="+GetJB()+"&FIRST=1&VVOD=1")
}

function HbMasToken()
{
 /*
  var clid="<m:out expr='$G(@$$^W4PRM@("HBMAS","CLIENTID"))' />"
  var to="https://openapi.taxes.gov.il/shaam/tsandbox/longtimetoken/oauth2/"
  to=to+"authorize?response_type=code&client_id="+clid+"&scope=scope"
  to=to+"&redirect_uri=<m:out expr='$$SITE^W3MAIN' />/mumps-examples/jsp/w4hbmasauth.jsp"
  //to=to+"&redirect_uri=https://oauth.pstmn.io/v1/callback"
 */

 var to="http://api-service-prod.eba-dxg3f9ys.il-central-1.elasticbeanstalk.com/api/v1/ita/authorize"
 //alert("to="+to)
 OpenWindow(to)
 
}

function HbMasVvToken()
{
 var to="w4hbmasvvtk.jsp?JB="+GetJB()+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"80%","60%","10%","20%")
}

function MgrShift()
{
 var to="https://app.shiftorganizer.com/app/home/"
 OpenWindow(to)
}

function PresentWatchHuz()
{
 var to="https://app.shiftorganizer.com/clock/"
 OpenWindow(to)
}

function PCHBLast()
{
  var to="w4hblast.jsp?JB="+GetJB()
  CallIfr(to,"ifr",self,10,"30%","65%","35%","10%",'1')
}

function ShowWebOrder()
{
 var hzm='<m:out expr='+$$GETP^%W1PRM("HZM")' />'
 //alert("hzm="+hzm) 
 if ( +hzm == 0 ) return
 var to="w3orda.jsp?HZM="+hzm
 OpenWindow(to)
}

function OnLoad()
{
 <m:if expr='$G(%ARG("DLVPAY"))'>
  ChangeDlvPay()
  return
 </m:if>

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
 //return false // -- 13/04/22

 var ifr=GetId("ifr")
 
 if (ifr !== undefined && ifr !== null )
  { if (ifr.style.visibility == 'visible' ){ return true} } 

 var ifr=GetId("ifrmsg")
 
 if (ifr !== undefined && ifr !== null )
  { if (ifr.style.visibility == 'visible' ) { return true} }

 return false
}

function PresentWorkersReport()
{
 var prm="w4opt.PresentWorkersReport"
 var a=<m:serverExec expr='D KILL^%W1PRM("CURSORT") W 1' varName='PRM' varValue='prm' />
 PutHrf("REPBACK-S",HrefWithoutFirst(self))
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
 parent.location.replace(DlvOrdSite()+"&DISPATH=1&FROMCSR=1")
}

function TAWOrders()
{
 PutHrf("HREFDLV-S",parent.location.href)
 SaveTmpOrd()
 parent.location.replace(DlvOrdSite()+"&DISPATH=1&TAW=1&FROMCSR=1")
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
 PutHrf("HRB-S",HrefWithoutFirst(self))
 var to="w4slhfk.jsp?JB="+GetJB()+"&FIRST=1"
 self.location.replace(to)
}

function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if ( cd == 0 ) cd=ev.which

 //alert("cd="+cd)
 if ( cd == 76 || cd ==  108 || cd == 1044 || cd == 1076 || cd == 1498 )
 {
   setCookie("PSWOPT"+GetJB(),"1",1)
   return
 }

 if ( cd == 86 || cd ==  118 || cd == 1052 || cd == 1084 || cd == 1492 )
 {
   var a=getCookie("PSWOPT"+GetJB())
   setCookie("PSWOPT"+GetJB(),"",0)

   if ( a == "1" )
   {
     var prm="w4opt.OnKeyPress"
     var a=<m:serverExec expr='D PUT^%W1PRM("SISALL",1.5) W 1' varName='PRM' varValue='prm' />
     self.location.reload()
   } 

   return
 }

  setCookie("PSWOPT"+GetJB(),"",0)
}

function WorkTimeRepair()
{
 PutHrf("HRFB-S",HrefWithoutFirst(self))
 var to="w4rpr.jsp?JB="+GetJB()
 self.location.replace(to)
}

function BackOffice()
{
  var hrf=self.location.href
  PutHrf("HREFMAIN-S",hrf)
  var to="w4bo.jsp?JB="+GetJB()+"&FIRST=1&POPSH=1"
  self.location.replace(to)
}

function RstgProt()
{
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w4rstgprtcl.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
}

function TeavProt()
{
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w4tvprot.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
}

function MzSmProt()
{
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w4tvprot.jsp?JB="+GetJB()+"&MZSM=1&FIRST=1"
  self.location.replace(to)
}

function DAProt()
{
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w4daprot.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
}

function TrickerProt()
{
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w4trcprot.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
}

function ZicProt()
{
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w4zicprot.jsp?JB="+GetJB()+"&GLPROT=W4ZICPR&NMPROT=ZICPROT&FIRST=1"
  self.location.replace(to)
}

function StageProt()
{
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w4zicprot.jsp?JB="+GetJB()+"&GLPROT=W4STGPR&NMPROT=STAGEPROT&FIRST=1"
  self.location.replace(to)
}

function EmvnProt()
{
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w4emvnprot.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
}

function HbMasProt()
{
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w4hbmasprot.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
}

function RstgEmpProt()
{
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w4rstgpw.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
}

function PwrProt()
{
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w4pwrprot.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
}

function CurlProt()
{
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w4curlprot.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
}

function PrintExpiredDateStickers()
{
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w4mdbpgt.jsp?JB="+GetJB()+"&PRINTLABELS=1&FIRST=1"
  self.location.replace(to)
}

function OnUnload()
{
 setCookie("PSW"+GetJB(),"",0)
}

</script>

</head>

<body id="BodyId" class="bodybg" onLoad="OnLoad()" onUnload="OnUnload()" onKeyPress="OnKeyPress(event)" style="user-select:none" >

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

