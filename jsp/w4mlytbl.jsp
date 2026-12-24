
<%@ include file="w4mltree.jsp" %>

function SaveBackMl()
{
 SaveBackHref("HRFBMLT")
}

function SupplTable()
{
 SaveBackMl()
 DoJspLink("w4spktb.jsp?JB="+GetJB()+"&FIRST=1")
}

function SupplList()
{
 SaveBackMl()
 DoJspLink("w4hzgspk.jsp?JB="+GetJB()+"&FIRST=1")
}

function ItemsGroupTable()
{
 SaveBack("HRFB")
 /*
 <m:if expr='$$ONEGLPAR^W4MLPRT'>
  DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=PARSUG&FIRST=1&SEARCH=1")
  return
 </m:if>
*/

 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=MLSUGP&FIRST=1")
}

function DepartmentsTable()
{
 SaveBack("HRFB")

 <m:if expr='+$$ONEGLPAR^W3PRM'>
  var to="w4sp.jsp?JB="+GetJB()+"&GLOB=DEP&FIRST=1"
  DoJspLink(to)
 </m:if>

 <m:if expr='+$$ONEGLPAR^W3PRM=0'>
  DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=MLDEP&FIRST=1")
 </m:if>
}

function ItemCard()
{
 SaveBackMl()
 DoJspLink("w4mlprt.jsp?JB="+GetJB()+"&FIRST=1")
}

function ItemsTable()
{
 SaveBackMl()
 //DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=MLPAR&FIRST=1")
 DoJspLink("w4mlprttb.jsp?JB="+GetJB()+"&FIRST=1")
}

function MeasureTable()
{
 SaveBack("HRFB")
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=MLMIDA&FIRST=1")
}

function CoefficientsTable()
{
 SaveBackMl()
 DoJspLink("w4mlmkdm.jsp?JB="+GetJB()+"&FIRST=1")
}

function SupplierPricesList()
{
 SaveBack("HRFB")
 DoJspLink("w4spkmh.jsp?JB="+GetJB()+"&FIRST=1")
}

function UserAccountsTable()
{
 SaveBack("HRFB")
 var to="w4sp.jsp?JB="+GetJB()+"&SCR=W4ACNT&GLOB=W4ACNT&TMP=TMP&FIRST=1"
 DoJspLink(to)
}

function ItemTreeTable()
{
 SaveBack("HRFB")
 var prm="ItemTreeTable"
 var a=<m:serverExec expr='K @$$TMP^W4EZM D KILL^%W1PRM("MAIN") W 1' varName='PRM' varValue='prm' />
 var to="w4ezmed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&PRKUP=1&NEW=1"
 DoJspLink(to)
}

function StockItemTreeTable()
{
 SaveBack("HRFB")
 var prm="StockItemTreeTable"
 var a=<m:serverExec expr='K @$$TMP^W4EZM D KILL^%W1PRM("MAIN") W 1' varName='PRM' varValue='prm' />
 var to="w4ezmed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&PRKUP=0&NEW=1"
 DoJspLink(to)
}
















































































