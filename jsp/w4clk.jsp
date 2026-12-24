<html>
<!-- --------------------- W4CLK ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4CLK" D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CLK")' />
</m:if>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='D PUT^%W1PRM("VP","CLK") D KILL^%W1PRM("SETTM") D CLEAR^W4SCASK' />
</m:if>

<m:if expr='$L($G(%ARG("VZ")))&$L($G(%ARG("VP")))' >
 <m:exec expr='S EEFROM="W4CLK" D CREATE^W4ASK(%ARG("VP"),%ARG("VZ"))' />
</m:if>

<m:if expr='$$^%W1DIR="RTL"' >
  <m:if expr='+$$USBIO^W4PRM=0&(($$^W4TABLET=2)=0)'>
   <frameset cols = "67%, 33%" frameborder="0">
  </m:if>
  <m:if expr='+$$USBIO^W4PRM!($$^W4TABLET=2)'>
   <frameset cols = "48%, 52%" frameborder="0">
  </m:if>
      <frame noresize="noresize" src ="w4clkvw.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="vw" />
      <frame scrolling="no" noresize="noresize" src ="w4clkkb.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="kb" />
   </frameset>
</m:if>


<m:if expr='$$^%W1DIR="LTR"' >
  <m:if expr='+$$USBIO^W4PRM=0'>
   <frameset cols = "33%, 67%" frameborder="0">
  </m:if>
  <m:if expr='+$$USBIO^W4PRM'>
   <frameset cols = "52%, 48%" frameborder="0">
  </m:if>
      <frame noresize="noresize" src ="w4clkkb.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="kb" />
      <frame noresize="noresize" src ="w4clkvw.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="vw" />
   </frameset>
</m:if>

</m:session>
</html>







































































