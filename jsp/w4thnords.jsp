<html>
<!-- ----------- w4thnords.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<script>
<%@ include file="w1proc.jsp" %>

function ShowOrd(ord,el)
{
 CurrentBorder(el)
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&VIEW=2&FIRST=1&OPNWND=1"
 OpenWindow(to)
}

function Close()
{
 parent.ifrHide('MUST')
}

function OnLoad()
{
  //alert("w4prndocs.OnLoad")
}
</script>

</head>

<body onLoad='OnLoad()'>
<m:exec expr='D ORDLIST^W4THN($G(%ARG("DAT")),$G(%ARG("PAR")),$G(%ARG("MESHAA")),$G(%ARG("ADSHAA")),$G(%ARG("BIDS")),$G(%ARG("LATEHOUR")))' />

</m:session>
</body>
</html>






