
<html>
<!-- --------------- W3ORDST.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Order receive</title>
<m:exec expr="D ^%W1ARG,^W3CSS" />

<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3RCV")' />
</m:if>


<m:if expr='$G(MSD)' > 
 <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<frameset rows = "65pt,88%">

  <frame src ="w3ordsthd.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='MSD' />&USER=<m:out expr='$G(USER)' />" name="hd" id="idhd" />

  <frame src ="w3rcvord.jsp?JB=<m:out expr='$G(%ARG("JB"))' />" name="ord" id="idord" />

 </frameset>

</m:session>
</html>







































