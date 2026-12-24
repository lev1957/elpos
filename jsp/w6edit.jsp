<html>
<!-- --------------------- W6EDIT ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />

  <frameset cols = "65%,35%" frameborder="1" framespacing="1" border="1" id="w3mnpfrit" >

     <frame noresize="noresize" src ="w3hztsf.jsp?JB=<m:out expr='+$G(JB)' />&W6=1&TXT=<m:out expr='$$^W4CLWTXT($G(%ARG("STPAR")))' />&SHID=<m:out expr='$G(%ARG("SHID"))' />&FIRST=1" name="tsf" id="idtsf"/>

     <frame noresize="noresize" src ="w6hzprt.jsp?JB=<m:out expr='+$G(JB)' />&W6=1&ITEMSHOW=<m:out expr='$$ITSHOW^W6HZPRT($G(%ARG("STPAR")))'/>&SHID=<m:out expr='$G(%ARG("SHID"))' />" name="prt" id="idprt"/>

 </frameset>
</m:session>
</html>







































































