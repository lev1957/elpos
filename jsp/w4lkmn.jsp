<html>
<!--  ----------- w4lkmn.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Main menu</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4LKH" I +$G(%ARG("JB"))=0!$G(%ARG("NEW")) K JB,%ARG("JB") S %ARG("NEW")=1' /> 

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LKH")' />
</m:if>

<m:if expr='$G(%ARG("NEW"))&$G(%ARG("MSD"))' >
 <m:exec expr='S EEFROM="W4LKH" D PUT^%W1PRM("MSD",$G(%ARG("MSD")))' /> 
</m:if>

<m:exec expr='S EEFROM="W4LKH" D ^%W1ARG D INIT^W4LKH' /> 

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4askpsw.jsp" %>
<%@ include file="w4mlytbl.jsp" %>
<%@ include file="w4lkhhot.jsp" %>

var noIfrHide

function SaveBack()
{
 SaveScrollY(self,"W4LKH")
 PutHrf("HRFB-S",HrefWithoutFirst(self))
 PutHrf("REFBACK-S",HrefWithoutFirst(self))
}

function Replace(jsp,dop)
{
 if ( typeof dop == 'undefined' ) dop = "" 
 var to=jsp+".jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&FIRST=1"+dop
 self.location.replace(to)
}

function Back()
{
 self.close()
}

function ReportX()
{
 <m:if expr='+$$DOCCSR^W4LKHCSR=0' >
  PutHrf("HRFZ",HrefWithoutFirst(self))
  self.location.replace("w4zbig.jsp?JB="+GetJB()+"&DOCH=X")
  return
 </m:if>

 var fr=document.getElementById("ifrmenu")
 PrmIfr(fr,50,<m:out expr='$$^W4KF(600)' />)
 fr.src="w4xmenu.jsp?JB="+GetJB()+"&VZ=ASK&FIRST=1"
}

function ReportZ()
{
 var prm="w4lkmn.ReportZ"
 var fr=document.getElementById("ifrmenu")
 PrmIfr(fr,<m:out expr='$$^W4KF(200)' />,<m:out expr='$$^W4KF(300)' />)
 fr.src="w4yesno.jsp?JB="+GetJB()+"&YES=parent.SgZ()&NO=parent.ifrHide(\'MUST\','\ifrmenu\')"
}

function CopyZReport()
{
 var hrfm=self.location.href 
 PutHrf("HRFM",hrfm)
 self.location.replace("w4copyz.jsp?JB="+GetJB()+"&FIRST=1")
}

function SetSgCookie(vl)
{
 setCookie ("SG"+GetJB(),vl,2)
}

function KillSgCookie()
{
 setCookie ("SG"+GetJB(),"",0)
}

function SgZ()
{
 <m:if expr='+$$DOCCSR^W4LKHCSR=0' >
  PutHrf("HRFZ",HrefWithoutFirst(self))
  self.location.replace("w4zbig.jsp?JB="+GetJB()+"&DOCH=Z")
  return
 </m:if>

 //alert("w4clsd.SgZ")
 ifrHide('MUST','ifrmenu')
 var prm="w4clsd.SgZ"
 var a=<m:serverExec expr='N A S A=$$^W4SGYOM("Z") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( a== '<PUSTO>' ) a=" "
 //alert(a)
 if ( +ParseTxt(a,";",1,1) < 0 )
  {
    ShowMsg(a)
    return
  }

 //alert("a="+a)
 SetSgCookie('Z')
 MsgI("DONE")
}

function ZReport()
{
 SaveBack()
 self.location.replace("w4zrep.jsp?JB="+GetJB()+"&FIRST=1")
 //self.location.replace("w4maaz.jsp?JB="+GetJB()+"&FIRST=1")
}

function ShowMsg(a)
{
  var tbl=""
  if ( a.indexOf(";") > -1 )
   {
     tbl=ParseTxt(a,";",2,2)
     a=ParseTxt(a,";",1,1)
   }
  //alert("a="+a+" tbl="+tbl)

  if ( +a == -2 ) { MsgI("MAKINGCLOSINGDAYFROMOTHERTERMINAL",tbl);return }
  if ( +a == -3 ) { MsgI("LISTOFOPENORDERS",tbl);return }

  MsgI("Error "+a)
  KillSgCookie()
}

function CustomersReports()
{
 SaveBack()
 self.location.replace("w4custrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function ManyReport()
{
 SaveBack()
 self.location.replace("w4manyrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function ItemsReport()
{
 SaveBack()
 self.location.replace("w3dparc.jsp?JB="+GetJB()+"&FIRST=1")
}

function MlTnQReport()
{
 SaveBack()
 //self.location.replace("w4repscr.jsp?JB="+GetJB()+"&REPN=W4MLTNQ&FIRST=1")
 self.location.replace("w4mltnq.jsp?JB="+GetJB()+"&FIRST=1")
}

function ParTnReport()
{
 SaveBack()
 self.location.replace("w4partnask.jsp?JB="+GetJB()+"&FIRST=1")
}

function ProfitAndRateReport()
{
 SaveBack()
 self.location.replace("w4dprate.jsp?JB="+GetJB()+"&FIRST=1")
}

function CashReport()
{
 SaveBack()
 self.location.replace("w4cashrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function SendMail2Cust()
{
 SaveBack()
 self.location.replace("w4lkmsnd.jsp?JB="+GetJB()+"&FIRST=1")
}

function ShowCSRFilm()
{
 var hrfm=self.location.href 
 PutHrf("HRFM",hrfm)
 self.location.replace("w4serkup.jsp?JB="+GetJB()+"&FIRST=1")
}

function DeparmentsTable()
{
 SaveBack()
 self.location.replace("w4sp.jsp?JB="+GetJB()+"&GLOB=MLDEP&FIRST=1")
}

function ItemsGroupTable()
{
 SaveBack()
 self.location.replace("w4sp.jsp?JB="+GetJB()+"&GLOB=MLSUGP&FIRST=1")
}

function ItemsTable()
{
 SaveBack()
 self.location.replace("w3prted.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&NOPICTURES=1")
}

function CustomerGroupsTable()
{
 SaveBack()
 self.location.replace("w4sp.jsp?JB="+GetJB()+"&GLOB=SUGL&FIRST=1")
}

function CustomTable()
{
 SaveBack()
 self.location.replace("w4custtb.jsp?JB="+GetJB()+"&FIRST=1")
}

function CustomList()
{
 SaveBack()
 self.location.replace("w3hzglkh.jsp?JB="+GetJB()+"&FIRST=1")
}

function SupplTable()
{
 SaveBack()
 self.location.replace("w4spktb.jsp?JB="+GetJB()+"&FIRST=1")
}

function SupplList()
{
 SaveBack()
 self.location.replace("w4hzgspk.jsp?JB="+GetJB()+"&FIRST=1")
}

function UserAccountsTable()
{
 SaveBack()
 var to="w4sp.jsp?JB="+GetJB()+"&SCR=W4ACNT&GLOB=W4ACNT&TMP=TMP&FIRST=1"
 self.location.replace(to)
}

function ColorTable()
{
 SaveBack()
 var to="w4sp.jsp?JB="+GetJB()+"&GLOB=W4COLOR&FIRST=1"
 self.location.replace(to)
}

function SizeTable()
{
 SaveBack()
 var to="w4sp.jsp?JB="+GetJB()+"&GLOB=W4SIZE&FIRST=1"
 self.location.replace(to)
}

function CurrencyTable()
{
 SaveBack()
 var to="w4sp.jsp?JB="+GetJB()+"&GLOB=W4MTB&FIRST=1"
 self.location.replace(to)
}

function CustOrder()
{
 SaveBack()
 Replace("w4hsby","&VD=HZ&DOC=HZ")
}


function SingleInvoiceArmIssue()
{
 SaveBack()
 Replace("w4hsby")
}

function ItemsInvoiceIssue()
{
 SaveBack()
 Replace("w4hsby","&DOC=HBW")
}

function DealArmInvoice()
{
 SaveBack()
 Replace("w4hsby","&VD=HI")
}

function ShippingRecords()
{
 SaveBack()
 Replace("w4hsby","&VD=TM")
}

function ShippingBackRecords()
{
 SaveBack()
 Replace("w4hsby","&VD=TMZ")
}

function PriceOffer()
{
 SaveBack()
 Replace("w4hsby","&VD=HZMH")
}

function ConcentratedInvoiceIssue()
{
 SaveBack()
 Replace("w4lhb")
}

function ConcentratedBackInvoiceIssue()
{
 SaveBack()
 Replace("w4lhb","&VD=HBZ")
}


function DebetInvoice()
{
 SaveBack()
 Replace("w4hsby","&VD=HBZ")
}

function DebetItemsInvoice()
{
 SaveBack()
 Replace("w4hsby","&DOC=HBW&VD=HBZ&FIRST=1")
}

function Receiptes()
{
 SaveBack()
 Replace("w4lhb","&CB=1&OPNINV=1")
}

function ArmInvoiceReceipt()
{
 SaveBack()
 PutHrf("HRFHB-S",HrefWithoutFirst(self))
 Replace("w4hsby","&VD=HMK")
}

function ItemsInvoiceReceipt()
{
 SaveBack()
 Replace("w4hsby","&DOC=HBW&VD=HMKI")
}

function CompPriceOffer()
{
 SaveBack()
 Replace("w4lhb","&VD=HZMHC")
}

function Order2Supplier()
{
 SaveBack()
 Replace("w4spdoc","&VD=IHZ")
}

function IncomeInvoices(arm)
{
 SaveBack()
 var dop=""
 if ( arm=='0' ) dop='&ARM=1'
 Replace("w4spdoc","&VD=IHB"+dop)
}

function IncomeDlvDoc()
{
 SaveBack()
 Replace("w4spdoc","&VD=ITM") 
}

function IncomeDlvBackDoc()
{
 SaveBack()
 Replace("w4spdoc","&VD=ITZ") 
}

function IncomeDebetInvoices(arm)
{
 var dop=""
 if ( arm=='0' ) dop='&ARM=1'
 SaveBack()
 Replace("w4spdoc","&VD=IHBZ&INVC=8"+dop)
}

function TkDocs()
{
 SaveBack()
 Replace("w4tkdoc","&HOW=2")
}

function Payments()
{
 SaveBack()
 Replace("w4spdoc","&VD=IPY")
}

function UserAccountsTable()
{
 SaveBack()
 var to="w4sp.jsp?JB="+GetJB()+"&SCR=W4ACNT&GLOB=W4ACNT&TMP=TMP&FIRST=1"
 self.location.replace(to)
}

function DepositionPreparation()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFCHECKS",hrf)

 Replace("w4hfkls")
}

function InventoryBalancesRepairing()
{
 AskPsw()
}

function PswOk()
{
 var prm="w4suppl.PswOk"
 var a=<m:serverExec expr='D PUT^%W1PRM("MLMLREST",0) J MLJ^W4MLREST(JB) W 1' varName='PRM' varValue='prm' />
 GetId("divwork").style.top="360px"
 GetId("divwork").style.visibility="visible"
 CompReport("MLMLREST")
}

function ChangePasswordShva()
{
 SaveBack()
 Replace("w4shvpsw")
}

function Send2Shva()
{
 SaveScrollY(self,"W4LKH")
 PutHrf("HRFB-S",HrefWithoutFirst(self) )
 Replace("w4crtrm")
}

function ShvaReports()
{
 SaveScrollY(self,"W4LKH")
 PutHrf("HRFS",HrefWithoutFirst(self) )
 Replace("w4shv")
}

function ServiceCard()
{
 SaveBack()
 Replace("w4lhb","&SRVC=1")
}

function FileForTaxes()
{
 SaveBack()
 Replace("w4opf")
}

function FileForHashavshevet()
{
 SaveBack()
 Replace("w4hsv")
}

function Parameters()
{
 SaveBack()
 Replace("w4lkhprm")
}

function SysPrm()
{
 SaveBack()
 Replace("w4lkhsys")
}

function MgrPrm()
{
 SaveBack()
 Replace("w4lkhmgr")
}

function SystemOpening()
{
 SaveBack()
 Replace("w4pticha")
}

function InvoicesPowerClosing()
{
 SaveBack()
 Replace("w4sgmhb")
}

function InvoicesClosingList()
{
 SaveBack()
 Replace("w4lsmhb")
}

function CheckPowerClosing(VIEW)
{
 if ( typeof VIEW == 'undefined' ) VIEW=0
 SaveScrollY(self,"W4LKH")
 PutHrf("HRFCLS",HrefWithoutFirst(self))

 self.location.replace("w4hfk.jsp?JB="+GetJB()+"&FIRST=1&NOMHFK=-1&VIEW="+VIEW)
}

function DatabaseSaving()
{
 SaveBack()
 Replace("w4backupn")
}

function DeletePrintFile()
{
 SaveScrollY(self,"W4LKH")
 var prm="w4lkmn.DeletePrintFile"
 var a=<m:serverExec expr='D DELPRNFL^W4SERV W 1' varName='PRM' varValue='prm' />
 MsgA("DONE")
 self.location.reload()
}

function LoadPrintProgramms()
{
 SaveScrollY(self,"W4LKH")
 var prm="w4lkmn.LoadPrintProgramms"
 var a=<m:serverExec expr='D ^W4RLD W 1' varName='PRM' varValue='prm' />
 MsgA("DONE")
 self.location.reload()
}

function CheckPrinters()
{
 SaveScrollY(self,"W4LKH")
 var prm="w4lkmn.CheckPrinters"
 var a=<m:serverExec expr='D CHECKPRN^W4SERV W 1' varName='PRM' varValue='prm' />
 MsgA("DONE")
 self.location.reload()
}

function OnLoad()
{
 var psw=getCookie("PSW"+GetJB())

 if ( psw == null || psw == undefined ) { self.location.replace("w3stam.jsp") ; return }
 if ( psw !== '1' ) { self.location.replace("w3stam.jsp"); return }

 IfrUrClear()
 SetScrollY("W4LKMN")

 setCookie("SCRY"+GetJB(),"",0)

 <m:if expr='$G(%ARG("PRINT"))' >
  self.print()
  setTimeout(function(){BackHref("HRFHB")},PRINTDELAY)
  return
 </m:if>
}

</script>

</head>

<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST','ifrmenu')" 
> 

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmenu" class="ifr"></iframe>

 <div align="center" id="divwork" style="position:absolute;top=0;visibility:hidden">
  <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
 </div>

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : </span>
    <m:out expr='$$^%W1DICT("CUSTMENU")' />
   </td>
  </tr> 
 </table>

 <m:exec expr='S:$G(%ARG("OPENMENU"))="" %ARG("OPENMENU")=1 D ^%W1WEBMN("LKH")' />

</m:session>

</body> 
</html>


















































































