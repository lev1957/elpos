<html>
<!-- --------------------- W6HZTFR ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='D INIT^W4MENU D:+$$ORD^W6=0 PUT^%W1PRM("W6","TFR")' />
  <frameset rows = "90%,120px" frameborder="0" framespacing="0" >

  <m:if expr='$$ORD^W6' > 
   <frame noresize="noresize" src ="w3hzord.jsp?JB=<m:out expr='+$G(JB)' />" name="tfr" id="idtfr"/>
  </m:if>

  <m:if expr='$$TFR^W6' > 
   <m:if expr='$G(ITEMSHOW)=""' >
      <m:if expr='(+$G(%ARG("CDKV"))=0!($G(%ARG("UR"))<2))&(+$$^W4AIN=0)' >
       <frame noresize="noresize" src ="w4hztfr.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1&W6=1" name="tfr" id="idtfr"/>
      </m:if>

      <m:if expr='+$G(%ARG("CDKV"))&($G(%ARG("UR"))>1)&(+$$^W4AIN=0)' >
       <frame noresize="noresize" src ="w5hzprt.jsp?JB=<m:out expr='+$G(JB)' />&CDKV=<m:out expr='$G(%ARG("CDKV"))' />&FIRST=1" name="tfr" id="idtfr"/>
      </m:if>

      <m:if expr='$$^W4AIN' >
       <frame noresize="noresize" src ="w4hzai.jsp?JB=<m:out expr='+$G(JB)' />&TXT1=<m:out expr='$$CLWEB^%L1FRM($$GETP^%W1PRM("TXT1"))' />&TXT2=<m:out expr='$$CLWEB^%L1FRM($$GETP^%W1PRM("TXT2"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="tfr" id="idtfr"/>
      </m:if>
   </m:if>
 </m:if>

  <frame noresize="noresize" src ="w4menubt.jsp?JB=<m:out expr='+$G(JB)' />" name="bot" id="idbot" />

 </frameset>
</m:session>
</html>







































































