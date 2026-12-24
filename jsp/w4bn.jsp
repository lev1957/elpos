<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='I +$G(%ARG("JB"))=0!$G(%ARG("NEW"))!$G(%ARG("MSD")) K JB,%ARG("JB")' /> 

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LKH")' />
</m:if>

<script>

<%@ include file="w1proc.jsp" %>

var noIfrHide

var win=new Array(1)
win[0]=null;

function OnLoad()
{
  self.width=10
  self.height=10
  OpenWindow("w4bon.jsp?JB="+GetJB(),0)
}

</script>

</head>

<body onLoad="OnLoad()" width="5px" height="5px">
</m:session>

</body> 
</html>


















































































