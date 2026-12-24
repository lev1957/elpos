<html>
<!-- --------------------- W4FND ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4FND" D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4ORD")' />
</m:if>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='S EEFROM="W4FND" D PUT^%W1PRM("VP","FNDORD") D CLEAR^W4SCASK' />
</m:if>

<m:if expr='$L($G(%ARG("VZ")))&$L($G(%ARG("VP")))' >
 <m:exec expr='S EEFROM="W4FND" D CREATE^W4ASK(%ARG("VP"),%ARG("VZ"))' />
</m:if>

<m:if expr='$$^%W1DIR="RTL"' >
   <frameset cols ="<m:out expr='$S($$^W4TABLET=2:"68%,32%",1:"72%,28%")' />" frameborder="0" framespacing="0">
      <frame noresize="noresize" src ="w4fndord.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="fo" />
      <frame noresize="noresize" src ="w4fndkb.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />&TABLE=<m:out expr='$G(%ARG("TABLE"))' />" name="kb" />
   </frameset>
</m:if>


<m:if expr='$$^%W1DIR="LTR"' >
   <frameset cols = "<m:out expr='$S($$^W4TABLET=2:"32%,68%",1:"28%, 72%")' />" frameborder="0" framespacing="0">
      <frame noresize="noresize" src ="w4fndkb.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />&TABLE=<m:out expr='$G(%ARG("TABLE"))' />" name="kb" />
      <frame noresize="noresize" src ="w4fndord.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="fo" />
   </frameset>
</m:if>

</m:session>
</html>







































































