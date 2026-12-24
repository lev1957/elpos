<html>
<!-- --------------------- W4TIPMZ2 ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4TIPMZ2" D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4TIPMZ2")' />
</m:if>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='S EEFROM="W4TIPMZ2" D PUT^%W1PRM("VP","TIPMZ") D CLEAR^W4SCASK' />
</m:if>

<m:if expr='$L($G(%ARG("VZ")))&$L($G(%ARG("VP")))' >
 <m:exec expr='S EEFROM="W4TIPMZ2" D CREATE^W4ASK(%ARG("VP"),%ARG("VZ"))' />
</m:if>

<m:if expr='$$^%W1DIR="RTL"' >
   <frameset cols = "70%, 30%" frameborder="0">
      <frame noresize="noresize" src ="w4tipmz2vw.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="vw" />
      <frame noresize="noresize" src ="w4tipmz2kb.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&VL=<m:out expr='$G(%ARG("VL"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="kb" />
   </frameset>
</m:if>


<m:if expr='$$^%W1DIR="LTR"' >
   <frameset cols = "24%, 76%" frameborder="0" >
      <frame noresize="noresize" src ="w4tipmz2kb.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="kb" />
      <frame noresize="noresize" src ="w4tipmz2vw.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="vw" />
   </frameset>
</m:if>

</m:session>
</html>







































































