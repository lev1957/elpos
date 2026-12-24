<html>
<!--  ----------- w5bomenu.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Back office</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^W4CSS' />
<style>

img {
 width:<m:out expr='$$^W4KF(16)'/>px;
 height:<m:out expr='$$^W4KF(16)'/>px;
}
</style>

<script>

<%@ include file="w1proc.jsp" %>
var elmenuold=null

function SubMenu(to)
{
  elmenuold=FindElOld()
  if ( elmenuold !== null && elmenuold !=="" && elmenuold !== undefined ) elmenuold.style.textDecoration=""

  if (event) {
   var el=event.target
   if (el) {
    el.style.textDecoration="underline"
    elmenuold=el
   }
  }

  var prm="w5bomenu.Submenu;"+to
  var ifr=GetId("ifr2",parent)
  //alert("to="+to)
  ifr.style.visibility="visible"
  ifr.src=to
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("BOTO2",PRM) W $$CLEARMENU^W4BO(2)' varName='PRM' varValue='prm' /> 

  var ifr=GetId("ifr3",parent)
  ifr.style.visibility="visible"
  ifr.src=""

  var ifr=GetId("ifr4",parent)
  ifr.style.visibility="visible"
  ifr.src=""
}

function CSRStatus()
{
 SaveBackHref("HREFSH")
 DoJspLink("w4hzgsh.jsp?JB="+GetJB()+"&MLZR=<m:out expr='$G(@$$^W4PRM@("PSW"))' />&NEW=1",1)
}

function CloseDay()
{
 var hrfm=parent.location.href 
 //PutHrf("HRFM",hrfm)
 setCookie("CLSDY"+GetJB(),escape(hrfm),2)
 DoJspLink("w4clsd.jsp?JB="+GetJB()+"&FIRST=1",1)
}

function CopyZReport()
{
 SaveBackHref("HRFM")
 DoJspLink("w4copyz.jsp?JB="+GetJB()+"&FIRST=1",1)
}

function GapZReport()
{
 SaveBackHref("HRFM")
 DoJspLink("w4gapz.jsp?JB="+GetJB()+"&FIRST=1",1)
}

function SendZMail()
{
 SaveBackHref("HRFM")
 DoJspLink("w4mailz.jsp?JB="+GetJB()+"&FIRST=1",1)
}

function ShowCSRFilm()
{
 SaveBackHref("HRFM")
 DoJspLink("w4serkup.jsp?JB="+GetJB()+"&FIRST=1",1)
}

function ShowOrder()
{
 SaveBackHref("HREFLS")
 DoJspLink("w4fndhzm.jsp?JB="+GetJB()+"&FIRST=1",1)
}

function FindingDocuments()
{
 SaveBackHref("REFBACK")
 DoJspLink("w4repscr.jsp?JB="+GetJB()+"&REPN=W4HIPUS&FIRST=1",1)
}

function PswLvl(lvl,proc)
{
  var lvlbo='<m:out expr='$G(@$$^W4GL("W4OPT")@("BO",0,"PSWLVL"))' />'
  if ( !isNaN(lvl)  )
  {
   if ( !(+lvl > +lvlbo) )
   {
     if ( proc == "" ) return
     if ( proc.indexOf("(") == -1 ) return
     eval(proc)
     return
   }
  }

  setCookie("LVLPROC"+GetJB(),proc,1)
  ShowPsw(lvl)
}

function ShowPsw(lvl)
{
 if ( typeof lvl == 'undefined' ) lvl='2'
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("src="+fr.src)

 fr.style.top="<m:out expr='$$^W4KF(120)'/>px"
 <m:if expr='+$$1024^W4WDSCR=0'>
 fr.style.left="12%"
 fr.style.width="72%"
 </m:if>

 <m:if expr='+$$1024^W4WDSCR'>
 fr.style.left="3%"
 fr.style.top="5%"
 fr.style.width="90%"
 </m:if>

 <m:if expr='+$$^W4TABLET=1'>
 fr.style.top=(GetScrollY(self)+10)+"px"
 fr.style.left="3%"
 fr.style.width="90%"
 </m:if>

 fr.style.height="<m:out expr='$$^W4KF(570+$S($$^W4TABLET=1:10,1:0),1)' />px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOk()
{
 var proc=getCookie("LVLPROC"+GetJB())
 if ( proc == null || proc == undefined ) return
 setCookie("LVLPROC"+GetJB(),"",0)
 if ( proc == "" ) return
 if ( proc.indexOf("(") == -1 ) return

 eval(proc) 
}

function OrderPlace()
{
 SaveBackHref("HRFM")
 DoJspLink("w4ordplc.jsp?JB="+GetJB()+"&FIRST=1",1)
}

function OptClick(opt)
{
 var ifr=GetId("ifr")
 
 if (ifr !== undefined && ifr !== null )
  { if (ifr.style.visibility == 'visible' ) return ;}

}

function Exit()
{
 <m:if expr='+$$PRSNLSET^%W1WEBMN'>
  parebt.location.replace("w4service.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&PRSNLSET=0")
  return
 </m:if>

 if ( BackHref("HREFMAIN") ) return ;

 <m:if expr='+$$PRSNLSET^%W1WEBMN=0'>
  DoJspLink("w4main.jsp?MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&NEW=1",1)
  return
 </m:if>

}

function QueriesAndReports()
{
 SubMenu("w4reports.jsp?JB="+GetJB()+"&FIRST=1",1)
}

function Diagramms()
{
 SubMenu("w4graph.jsp?JB="+GetJB()+"&FIRST=1",1)
}

function Items()
{
 SubMenu("w4mitems.jsp?JB="+GetJB()+"&FIRST=1",1)
}

function Customers()
{
 SubMenu("w4cust.jsp?JB="+GetJB()+"&FIRST=1",1)
}

function SupplSystem()
{
 SubMenu("w4suppl.jsp?JB="+GetJB()+"&FIRST=1&OPENMENU=ALL",1)
}

function CheckSystem()
{
 SubMenu("w4checks.jsp?JB="+GetJB()+"&FIRST=1",1)
}

function WorkersClockSystem()
{
 SaveBackHref("HRFM")
 SubMenu("w4shaon.jsp?JB="+GetJB()+"&FIRST=1",1)
}

function Tables()
{
 SubMenu("w4tables.jsp?JB="+GetJB()+"&FIRST=1",1)
}

function Send2Shva()
{
 SaveBackHref("HRFB")
 DoJspLink("w4crtrm.jsp?JB="+GetJB()+"&FIRST=1&ASKCOPY=1",1)
}

function ShvaReports()
{
  DoJspLink("w4shv.jsp?JB="+GetJB()+"&FIRST=1",1)
  return
}

function ShvaSiteReports()
{
 var to="https://reports.pelecard.biz/Account/Login?ReturnUrl=%2f%d7%90%d7%99%d7%aa%d7%95%d7%a8-%d7%a2%d7%a1%d7%a7%d7%90%d7%95%d7%aa"
 OpenWindow(to)
}

function Memshakim()
{
 SubMenu("w4memshakim.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1",1)
}

function ServiceProgramms()
{
 SubMenu("w4service.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1",1)
}

function Protocols()
{
 SubMenu("w4prot.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1",1)
}

function DatabaseSaving()
{
 DoJspLink("w4backupn.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1",1)
}

function OnLoad()
{
 /*
 var i,el
 var t=GetId("TblMenu") 
 if ( !t ) return
 for ( i=1 ; i < t.rows.length ; i++ ) {
  el=t.rows[i].cells[2]
  if (el) { 
   if ( el.style.textDecoration == "underline" ) elmenuold=el
  } 
 } 
 */
}

</script>

</head>

<body onLoad="OnLoad()" >

 <m:exec expr='D MAINMENU^%W2WEBMN("BO")' />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>

</body> 
</html>


















































































