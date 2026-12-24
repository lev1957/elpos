
<html>
<!--  ----------- w4cust.jsp ------------- -->      
<head>
<title>Customers menu</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4CUST" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CUST")' />
</m:if>

<m:exec expr='D INIT^W4CUST'/> 

<script>

<%@ include file="w1procg.jsp" %>

var noIfrHide

function Back(opt)
{
 if ( BackHref("HRFB") ) return
 DoJspLink("w4bo.jsp?JB="+GetJB())
}


function CustomersReports()
{
 SaveBack()
 SubMenu3("w4custrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function CustomerGroupsTable()
{
 SaveBackHref("HRFBACK")
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=SUGL&FIRST=1")
}

function CustomTable()
{
 //SaveBackHref("HRFHB")
 SaveBackHref("HRFB")
 DoJspLink("w4custtb.jsp?JB="+GetJB()+"&FIRST=1")
}

function EditCustFields()
{
 SaveBack()
 var to="w4lkhed.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to)
}

function SetPrKup(prkup)
{
 if ( typeof prkup == 'undefined' ) prkup='0'
 var prm="w4cust.SetPrKup;"+prkup
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("PRKUP",PRM) W 1' varName='PRM' varValue='prm' />
}

function CustOrder(prkup)
{
 if ( typeof prkup == 'undefined' ) prkup='0'
 SetPrKup(prkup)
 SaveBack()
 DoJspLink("w4hsby.jsp?JB="+GetJB()+"&VD=HZ&DOC=HZ&FIRST=1")
}

function ItemsInvoiceIssue(prkup)
{
 if ( typeof prkup == 'undefined' ) prkup=0
 SetPrKup(prkup)
 SaveBack()
 DoJspLink("w4hsby.jsp?JB="+GetJB()+"&DOC=HBW&FIRST=1")
}

function ShippingRecords(prkup)
{
 if ( typeof prkup == 'undefined' ) prkup=0
 SetPrKup(prkup)

 SaveBack()
 DoJspLink("w4hsby.jsp?JB="+GetJB()+"&VD=TM&FIRST=1")
}

function DebetItemsInvoice(prkup)
{
 if ( typeof prkup == 'undefined' ) prkup=0
 SetPrKup(prkup)
 SaveBack()
 DoJspLink("w4hsby.jsp?JB="+GetJB()+"&DOC=HBW&VD=HBZ&FIRST=1")
}

function SingleInvoiceIssue()
{
 MsgIfr(self,"ifrmsg","WAIT")
 setTimeout("SingleInvoiceIssue1()",500)
}

function SingleInvoiceIssue1()
{
 SaveBack()
 var to="w4lhb.jsp?JB="+GetJB()+"&FIRST=1"
 <m:if expr='$G(@$$^W4PRM@("OPNINV"))' >
  to=to+"&OPNINV=1"
 </m:if>
 DoJspLink(to)
}

function SingleInvoiceArmIssue()
{
 SaveBack()
 DoJspLink("w4hsby.jsp?JB="+GetJB()+"&FIRST=1")
}

function DebetInvoice()
{
 SaveBack()
 DoJspLink("w4hsby.jsp?JB="+GetJB()+"&FIRST=1&VD=HBZ")
}

function GroupInvoicesIssue()
{
 SaveBack()
 DoJspLink("w4lhbg.jsp?JB="+GetJB()+"&FIRST=1")
}

function ShippingBackRecords()
{
 SaveBack()
 Replace("w4hsby","&VD=TMZ")
}

function ConcentratedBackInvoiceIssue()
{
 SaveBack()
 Replace("w4lhb","&VD=HBZ")
}

function Receiptes()
{
 SaveBack()
 DoJspLink("w4lhb.jsp?JB="+GetJB()+"&FIRST=1&CB=1&COLMAX=100")
}

function ItemsInvoiceReceipt()
{
 SaveBack()
 DoJspLink("w4hsby.jsp?JB="+GetJB()+"&DOC=HBW&FIRST=1&VD=HMKI")
}

function CustomList()
{
 MsgIfr(self,"ifrmsg","WAIT")
 setTimeout("CustomList1()",500)
}

function CustomList1()
{
 SaveBackHref("HRFHB")
 DoJspLink("w3hzglkh.jsp?JB="+GetJB()+"&FIRST=1")
}

function CreditAndServisTable()
{
 SaveBack()
 DoJspLink("w3lksed.jsp?JB="+GetJB()+"&FIRST=1")
}

function DmSpecTable()
{
 SaveBack()
 DoJspLink("w4dmspec.jsp?JB="+GetJB()+"&FIRST=1")
}

function CustWeekTable()
{
 SaveBack()
 DoJspLink("w4lkweek.jsp?JB="+GetJB()+"&FIRST=1")
}

function CustomUnion()
{
 SaveBack()
 DoJspLink("w4ezl.jsp?JB="+GetJB()+"&FIRST=1")
}

function SendMail2Cust()
{
 SaveBack()
 DoJspLink("w4lkmsnd.jsp?JB="+GetJB()+"&FIRST=1")
}

function SendMailProtocol()
{
 SaveBack()
 DoJspLink("w4mailprtcl.jsp?JB="+GetJB()+"&FIRST=1")
}

function SystemOpening()
{
 SaveBack()
 DoJspLink("w4pticha.jsp?JB="+GetJB()+"&FIRST=1")
}

function SaveBack()
{
 SaveBackHref("HRFB")
}

function Replace(jsp,dop)
{
 if ( typeof dop == 'undefined' ) dop = "" 
 var to=jsp+".jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&FIRST=1"+dop
 DoJspLink(to)
}

function InvoicesPowerClosing()
{
 var lvl=3
 <m:if expr='$$DELIS^W4PRM'>
 lvl=4 
 </m:if>
 ShowPsw(lvl,"POWER")
}

function ShowPsw(lvl,vl)
{
 setCookie("PSW"+GetJB(),vl,1)

 var wd,hg
 wd=InnerWidth(self)
 hg=InnerHeight(self)

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to

 <m:if expr='+$$1024^W4WDSCR=0!($$NEWMENU^W4PRM=0)'>
 fr.style.left="30%"
 fr.style.width="40%"
 </m:if>

 <m:if expr='+$$1024^W4WDSCR&$$NEWMENU^W4PRM'>
 fr.style.left="1%"
 fr.style.width="98%"
 </m:if>

 fr.style.height="<m:out expr='$$^W4KF(500)' />px"
 fr.style.top="8%"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOk()
{
 var opt=getCookie("PSW"+GetJB())
 setCookie("PSW"+GetJB(),"",0)
 
 if ( opt == "POWER")
 {
  SaveBack()
  Replace("w4sgmhb")
 }
}

function InvoicesClosingList()
{
 SaveBack()
 Replace("w4lsmhb")
}

function OnLoad()
{
 <%@ include file="w4prsmndo.jsp" %>
}


</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <m:if expr='+$$NEWMENU^W4PRM=0'>
  <m:exec expr='D ^%W1HD("CUSTMENU")' />
  <m:exec expr='D ^%W1WEBMN("CUST")' />
 </m:if>

  <m:if expr='+$$NEWMENU^W4PRM'>
   <m:exec expr='D ^%W1WEBMN("CUST^CUSTMENU")' />
  </m:if>
</m:session>

</body> 
</html>


















































































