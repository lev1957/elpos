
<html>
<!--  ----------- w4tables.jsp ------------- -->      
<head>
<title>Tables</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4TABLES" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4TABLES")' />
</m:if>
<m:exec expr='S EEFROM="W4TABLES" D ^W3CSS' /> 
<m:exec expr='S EEFROM="W4TABLES" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='S EEFROM="W4TABLES" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>

var noIfrHide

function ShowPsw(lvl)
{
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("src="+fr.src)
 var wd=self.innerWidth
 var Left=Kf(400)
 if ( wd < 1000 ) Left=Kf(10)
 fr.style.left=Left
 fr.style.width=Kf(320)+"px"
 fr.style.height=Kf(550)+"px"
 fr.style.top="60px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function SalaryTable()
{
 ShowPsw(3)
}

function PswOk(lvl)
{
 if ( lvl == 5 )
 {
   ExpiredDateStickersTable()
   return
 }

 SaveBack()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&SCR=W4TBSLR&FIRST=1")
}

function SaveBack()
{
 SaveBackHref("HRFB")
}

function WorkersTable()
{
 SaveBack()
 DoJspLink("w4spv.jsp?JB="+GetJB()+"&SCR=W4LEVPR&GLOB=NAME&NODEL=1&FIRST=1")
}

function WorkersGroupTable()
{
 SaveBackHref("HRFSPV")
 DoJspLink("w4spv.jsp?JB="+GetJB()+"&SCR=W4LEVKVZ&GLOB=LEVKVZ&NODEL=1&FIRST=1")
}

function GroupWorkersTable()
{
 SaveBackHref("HRFEMP")
 DoJspLink("w4gremp.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1")
}

function WorkersAndTipTable()
{
 SaveBack()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&SCR=W4LEVTB&GLOB=NAME&NODEL=1&FIRST=1")
}

function ZagTable()
{
 SaveBack()

 DoJspLink("w4tbzag.jsp?JB="+GetJB()+"&FIRST=1")
}

function CouriersTable()
{
 SaveBack()
 <m:if expr='$$SLAU^W4PRM'>
  var to="w4tbpsl.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
  return
 </m:if>

 var to="w4sp.jsp?JB="+GetJB()+"&GLOB=P1SL&FIRST=1"
 <m:if expr='$$SLCEVA^W4PRM'>
 to=to+"&SCR=P1SLCV"
 </m:if>

 DoJspLink(to)
}

function CommentsTable()
{
 SaveBack()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=P1CODH&FIRST=1")
}

function TipsTable()
{
 SaveBack()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=W4TIPAH&FIRST=1")
}

function DiscountsTable()
{
 SaveBack()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=P1HNH&FIRST=1")
}


function DiscountCauses()
{
 SaveBack()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=P1SHNH&FIRST=1")
}

function DeletingCauses()
{
 SaveBack()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=P1SBIT&FIRST=1")
}

function CreateGroupTables()
{
 SaveBack()
 DoJspLink("w4crtabl.jsp?JB="+GetJB()+"&FIRST=1")
}

function TablesTable()
{
 SaveBack()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=LKH&SCR=SHULHAN&FIRST=1")
}

function KindsOfTables()
{
 SaveBack()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=SUGS&FIRST=1")
}

function WeightPosTable()
{
 SaveBack()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=TMPMSK&SCR=W4POSMSK&NODEL=1&FIRST=1")
}

function AbbrevTable()
{
 SaveBack()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=word&FIRST=1")
}

function PosUlmTable()
{
 SaveBackHref("HRFTB")
 DoJspLink("w4posulm.jsp?JB="+GetJB())
}

function AtrTable()
{
 SaveBack()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=W4ATAR&FIRST=1")
}

function PosAtrTable()
{
 SaveBackHref("HRFTB")
 DoJspLink("w4posulm.jsp?JB="+GetJB()+"&ATAR=1")
}

function PosGrtTable()
{
 SaveBackHref("HRFTB")
 DoJspLink("w4posgrt.jsp?JB="+GetJB())
}

function PosEmvTable()
{
 SaveBackHref("HRFB")
 DoJspLink("w4posemv.jsp?JB="+GetJB())
}

function PosBioTable()
{
 SaveBackHref("HRFTB")
 DoJspLink("w4posbio.jsp?JB="+GetJB())
}

function HappyHouer()
{
 SaveBackHref("HRFMVCHR")
 DoJspLink("w4mvchr.jsp?JB="+GetJB()+"&FIRST=1")
}

function WebCentersTable()
{
 SaveBackHref("HRFBACK")
 DoJspLink("w4spx.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&SCR=W4MRK&GLOB=[W4MAIN]TMP&FIRST=1")
}

function RestaurantsTable()
{
 SaveBack()
 var to="w3msdrg.jsp?JB="+GetJB()+"&FIRST=1"
 <m:if expr='$$MSDR^W4PRM'>
  to=to+"&MSDR=<m:out expr='$$MSDR^W4PRM' />"
 </m:if>

 DoJspLink(to)
}

function RestList()
{
 SaveBack()
 var to="w3msdlst.jsp?JB="+GetJB()+"&FIRST=1"
 <m:if expr='$$MSDR^W4PRM'>
  to=to+"&MSDR=<m:out expr='$$MSDR^W4PRM' />"
 </m:if>

 DoJspLink(to)
}

function TblMakor()
{
 SaveBack()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=W3MKR&FIRST=1")
}

function TBLoc()
{
 SaveBack()
 SubMenu3("w4tbloc.jsp?JB="+GetJB()+"&FIRST=1")
}

function Msg2Site()
{
 SaveBack()
 var to="w4msgsit.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to)
}

function MgrDepTable()
{
 SaveBack()
 var to="w4tbmnl.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to)
}

function CurrencyTable()
{
 SaveBack()
 var to="w4currency.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to)
}

function CarsTable()
{
 SaveBack()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=W4CAR&FIRST=1")
}

function AbroadWorkersTable()
{
 SaveBack()
 DoJspLink("w4wrkeng.jsp?JB="+GetJB()+"&FIRST=1")
}

function ExpiredDateStickersTable()
{
 SaveBack()
 var to="w4mdbpgt.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to)
}

function Back(opt)
{
 if ( BackHref("HRFB2M") ) return
 DoJspLink("w4bo.jsp?JB="+GetJB())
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
   <m:exec expr='D ^%W1HD("TABLES")' />
   <m:exec expr='D ^%W1WEBMN("TBL")' />
  </m:if>

  <m:if expr='+$$NEWMENU^W4PRM'>
   <m:exec expr='D ^%W1WEBMN("TBL^TABLES")' />
  </m:if>

</m:session>

</body> 
</html>


















































































