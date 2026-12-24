
<html>
<!--  ----------- w1scrgnp.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">


<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4fonts.jsp" %>

function Submit(sug,nom)
{
  var gl=GetVl("GLOB")
  var dlm=GetVl("DLM")
  var prm="w1scrprm.Submit;"+gl+"<<>>"+dlm
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W1SCRGNP(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)

  if ( a == "1" )
  {
   var to=HrefWithoutFirst(parent)
   parent.location.replace(to)
   return
  }

  alert(a)
}

function Back()
{
}

function UnLoad()
{
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()" onUnload="UnLoad()" >
 <%@ include file="w1toltip.jsp" %>

 <m:exec expr='D ^W1SCRGNP' /> 

 <iframe name="cwindow" id="ifrcolor" class="ifr"></iframe>
</body>

</m:session>
</html>











































































