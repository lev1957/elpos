<html>
<!-- -------------------- w4mcclord.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 <m:exec expr='D PUT^%W1PRM("SIMUL",1) D ^W3CSM'  />
</style>

<script>
<%@ include file="w1procg.jsp" %>

function ClickTbl(client)
{
  var prm="w4mcclord.ClickTbl;"+client
  //alert("ClickTbl.client="+client)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^WMCCLORD(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  var lb=GetId("lb"+client)
  if ( a == '1' )
  { 
   lb.innerHTML='<m:out expr='$$SHOWV^W3CSM' />'
  }
  if ( a == '-1' )
  { 
   lb.innerHTML='<m:out expr='$$SHOWO^W3CSM' />'
  }
}

function ShowOrd(ord)
{
  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1"
  CallIfr(to,"ifr",self,10,"96%","90%","2%","5%")
}

function Submit(flag)
{
   if ( typeof flag == 'undefined' ) flag='0'
   var prm="w4mcclord.Close;"+flag
   var a=<m:serverExec expr='W $$CLOSE^WMCCLORD(PRM)' varName='PRM' varValue='prm' />
   Back()
}


function Back()
{
 var prm="w4mcclord.Back"
 var a=<m:serverExec expr='D KILL^%W1PRM("DELMYCH") W 1' varName='PRM' varValue='prm' />

 BackHref("HRFMC")
}

</script>

</head>

<body>

 <m:exec expr='D ^W4MCCLO($G(%ARG("DEL")))' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































