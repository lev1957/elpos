<html>
<!-- -------------------- w4mzsmvv.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4MZSMVV")' />
</m:if>

<m:exec expr='S EEFROM="W4HZORD" D ^%W1ARG,^W3CSS,^W4CSS'  />

<head>
<script>
<%@ include file="w1prcg.jsp" %>
<%@ include file="w4digit.jsp" %>

function Sbm()
{
 var vl=GetVl("rkvid")
 if ( isNaN(vl) )
{
   MsgA("NUMBERONLY")
   return
 }

 vl=vl*100
 var opt='<m:out expr='$G(%ARG("OPT"))' />'
 //alert("opt="+opt+" vl="+vl)

 if ( typeof parent.SmartCash1 == "function" )
 {
   parent.ifrHide("MUST")
   parent.SmartCash1(opt,vl)
 }
}

function Cnc()
{
}

function OnLoad()
{
}
</script>
</head>

<body onLoad="OnLoad()">

 <m:exec expr='D ^W4MZSMVV' />

</body>
</m:session>
</html>


















































































































































































