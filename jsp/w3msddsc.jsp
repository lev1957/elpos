<html>
<head>
<title>About our restaurant</title>
<!-- ---------------- W3MSDDSC.JSP ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
<m:setSessionId expr='$$^%W1SsID("W3MSD")' />
</m:if>

<style>
.hd {   /* page header */
  <m:if expr='$G(MSDR)' >
      background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3MSDR(MSDR))' />;
      color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3MSDR(MSDR))' />;
  </m:if>

     <m:out expr='$$FONTFM^W3CSS' />;
     font-size:<m:out expr='$$^W3FSZ(24)' />;
     text-align:center
    }

</style>

<%@ include file="w800.jsp" %>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3tomenu.jsp" %>

function ToDemo()
{
 ToMenu(99999)
}

function OnUnload()
 {
 }

function OnLoad()
 {
 }
</script>
</head>

<body style="<m:out expr='$$BGBODY^W3MSD(+$G(%ARG("MSDR")))' />" >
<div align="center">
<m:exec expr='D ^W3MSDDSC($G(MSD),$G(MSDR))' />
</div>
</m:session>
</body>
</html>


