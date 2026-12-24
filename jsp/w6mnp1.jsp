<html>
<!-- --------------------- W6MNP1 ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='D:$D(@$$^W4TMPORD)<10 INIT^W4MENU D:+$$ORD^W6=0 PUT^%W1PRM("W6","TFR")' />

  <m:if expr='$$ORD^W6' > 
  <frameset rows = "90%,10%" frameborder="0" framespacing="0" >
    <frame noresize="noresize" src ="w3hzord.jsp?JB=<m:out expr='+$G(JB)' />" name="ord" id="idord"/>
    <frame noresize="noresize" src ="w4menubt.jsp?JB=<m:out expr='+$G(JB)' />" scrolling="no" name="bot" id="idbot" />
   </frameset>
  </m:if>

  <m:if expr='$$TFR^W6' > 
   <frameset rows = "88%,12%" frameborder="0" framespacing="0" >
    <frameset cols = "77%,23%" frameborder="0" framespacing="0" >
     <frame noresize="noresize" src ="w5hzprt.jsp?JB=<m:out expr='+$G(JB)' />&CDKV=<m:out expr='$G(%ARG("CDKV"))' />&FIRST=1" name="prt" id="idprt"/>
     <frame noresize="noresize" src ="w3hztfr.jsp?JB=<m:out expr='+$G(JB)' />&NMB=<m:out expr='$$GETP^%W1PRM("NMB")' />&FIRST=1&W6=1" name="tfr" id="idtfr"/>
    </frameset>

   <frame noresize="noresize" scrolling="no" src ="w6bt.jsp?JB=<m:out expr='+$G(JB)' />" name="bot" id="idbot" />
  </frameset>
 </m:if>

</m:session>
</html>







































































