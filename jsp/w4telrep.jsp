<html>
<!-- ----------- w4telrep.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='N W3CSS S W3CSS("NOBODY")="" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>

function Back()
{
 BackHref("HRFTEL")
}

function OnLoad()
{
 var dop=GetId("dop")
 if ( dop !== null && dop !== undefined ) dop.focus()
} 

function OnUnload()
{ 
} 
</script>

</head>
<body style="background-color:white" onLoad='OnLoad()' onUnload="OnUnload()" >
<m:exec expr='S A=$$^W4TELREP($$REPORT^W4TELREP)' />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>



