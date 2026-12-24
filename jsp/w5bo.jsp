<html>
<!--  ----------- w5bo.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Back office</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG K:$G(%ARG("NEW")) JB,%ARG("JB")' />
<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<m:exec expr='D INIT^W4BO' /> 

<style>

img {
 width:<m:out expr='$$^W4KF(16)'/>px;
 height:<m:out expr='$$^W4KF(16)'/>px;
}
</style>

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>

function FindAll()
{
 var prm="w4bo.FindAll;"+ClrVl("findtxt")
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PREPFINDALL^%W1WEBMN(PRM)' varName='PRM' varValue='prm' />
 var to="w4prsmnu.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to,1)
}
 
function OnClickPrsnlMenu(i,fl,proc)
{
 var hrf=HrefWithoutFirst(self)
 var prm=i
 var a=<m:serverExec expr='D PUT^%W1PRM("PRSNLMENU",1),PUT^%W1PRM("PRSNLCUR",PRM) W 1' varName='PRM' varValue='prm' />
 var to=fl+"?JB="+GetJB()+"&PRSNLPROC="+proc
 //alert("to="+to)
 self.location.replace(to)
}

function Exit()
{
 <m:if expr='+$$PRSNLSET^%W1WEBMN'>
  self.location.replace("w4service.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&PRSNLSET=0")
  return
 </m:if>

 if ( BackHref("HREFMAIN") ) return ;

 <m:if expr='+$$PRSNLSET^%W1WEBMN=0'>
  self.location.replace("w4main.jsp?MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&NEW=1")
  return
 </m:if>

}

function OnLoad()
{
 IfrUrClear()
 <%@ include file="w4prsmndo.jsp" %>

 hrf=HrefWithoutFirst(self) 
 PutHrf("HREFBO",hrf)

 <m:if expr='$$USPRSNL^W4BO'>
  PersonalArea()
  return
 </m:if>
 SetScrollY("MENUBO")
}

function OnUnload()
{
}
</script>

</head>

<body onLoad="OnLoad()" onUnload="OnUnload()" >

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

 <div align="center" id="divwork" style="position:absolute;top=0;visibility:hidden">
  <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
 </div>

 <m:exec expr='D ^%W1HD("MAINMENU")'/>

 <m:exec expr='D ^%W1WEBMN("BO")' />
</m:session>

</body> 
</html>


















































































