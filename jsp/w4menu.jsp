<html>
<!-- --------------------- W4MENU ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG N HZM S HZM=$G(%ARG("ORD")) S:$L($G(%ARG("ITEMSHOW"))) ITEMSHOW=$$RPL^%L1FRM(%ARG("ITEMSHOW"),"%7E","~") I $$^W4ISORD(HZM),$$HZM^W4MSL(HZM) D KHM^W4DLVORD(HZM)' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='I +$$^W4AIN=0 D INIT^W4MENU' />

<m:if expr='$$^W4DLVCSR' >
 <frameset id="frrow" rows = "<m:out expr='$S($$^W4TABLET=1:80,1:$$^W4KF(100,1))'/>px,*,<m:out expr='$$^W4KF($S($$^W4TABLET=1:120,$$^W4TABLET=2:140,$$INPCODE^W4PRM:180,$$DOPOPT^W4PRM:140,1:120))' />px" frameborder="0" framespacing="0" >
</m:if>

<m:if expr='+$$^W4DLVCSR=0' >
 <frameset id="frrow" rows = "<m:out expr='$S($$^W4TABLET=1:80,1:$$^W4KF(100,1))'/>px,*,<m:out expr='$$^W4KF($S($$^W4TABLET=1:120,$$^W4TABLET=2:140,$$INPCODE^W4PRM:180,$$DOPOPT^W4PRM:140,1:120))' />px" frameborder="0" framespacing="0" >
</m:if>

  <frame scrolling="no" noresize="noresize" src ="w4menuhd.jsp?JB=<m:out expr='+$G(JB)' />&ORD=<m:out expr='$G(%ARG("ORD"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="hd" id="idhd" />

  <m:if expr='$G(ITEMSHOW)=""&(+$$^W4DLVNPR(JB)=0)&(+$$MM^W4PRM=0)' >
   <%@ include file="w4menubody.jsp" %>
  </m:if>

  <m:if expr='$L($G(ITEMSHOW))&(+$$^W4DLVNPR(JB)=0)&(+$$MM^W4PRM=0)' >
   <%@ include file="w4menutsf.jsp" %>
  </m:if>

  <m:if expr='$$^W4DLVNPR(JB)!$$MM^W4PRM' >
   <%@ include file="w4menuhzmh.jsp" %>
  </m:if>

  <frame noresize="noresize" scrolling="no" src ="w4menubt.jsp?JB=<m:out expr='+$G(JB)' />&W6=<m:out expr='$$^W6ARG' />" name="bot" id="idbot" />

 </frameset>

</m:session>
</html>







































































