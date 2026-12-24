<html>
<head>
<title>Create & update "set-items" table</title>
<!-- ---------------- W4SETMTIK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG" />

<m:exec expr="D ^W3CSS" />
<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>
<%@ include file="w1swapline.jsp" %>

var chn=0
function AddChn()
{ chn=chn+1; }

function Vsv()
{
 self.location.replace("w4setmtik.jsp?JB=<m:out expr="$G(JB)" />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SHMV="+AddChn())
 AddChn()
}

function OnUnload()
{
}
</script>
</head>

<body onUnload='OnUnload()' >

<m:exec expr='D ^W4SETMIK' />

<m:if expr='$D(@$$^W4GL("PAR"))=0' >
 <script>
  MsgA("NOITEMS");
  //parent.close();
 </script>
</m:if>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>

<div id="divbrd"
 style="position:absolute;border:solid 2px brown;visibility:hidden"
>

</m:session>
</body>
</html>



















