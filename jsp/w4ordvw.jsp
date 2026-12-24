<html>
<!-- --------------------- W4ORDVW ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4ORDVW")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D INIT^W4ORDVW D:$G(%ARG("DLVWEB")) INIT^W4MYDVN' />

 <m:if expr='$$HZM^W4MSL($G(%ARG("ORD")))'>
  <frameset rows = "<m:out expr='$$^W4KF(120)'/>px,65%,<m:out expr='$$^W4KF(70)'/>px" frameborder="0" framespacing="0">
 </m:if>

 <m:if expr='+$$HZM^W4MSL($G(%ARG("ORD")))=0'>
  <m:if expr='+$$^W4TABLET=0'  >
   <frameset rows = "100px,68%,70px" frameborder="0" framespacing="0">
  </m:if>
  <m:if expr='+$$^W4TABLET=1'  >
   <frameset rows = "60px,80%,70px" frameborder="0" framespacing="0">
  </m:if>
  <m:if expr='+$$^W4TABLET=2'  >
   <frameset rows = "160px,70%,170px" frameborder="0" framespacing="0">
  </m:if>
 </m:if>

  <frame scrolling="no" noresize="noresize" src ="w4ordvwhd.jsp?JB=<m:out expr='$G(JB)' />&ORD=<m:out expr='$G(%ARG("ORD"))' />"  name="hd" id="idhd" />

  <m:if expr='$$^%W1DIR="RTL"' >
    <m:if expr='($$^W4TABLET=2)=0'>
     <frameset cols = "76%, 24%" framespacing="0" >
</m:if>
    <m:if expr='($$^W4TABLET=2)'>
     <frameset cols = "74%, 26%" framespacing="0" >
    </m:if>
      <frame noresize="noresize" scrolling="no"
       src ="w4ordvwbda.jsp?JB=<m:out expr='$G(JB)' />&ORD=<m:out expr='$G(%ARG("ORD"))' />&COMPRADD=<m:out expr='$G(%ARG("COMPRADD"))' />&COMPRDEL=<m:out expr='$G(%ARG("COMPRDEL"))' />&VIEW=<m:out expr='$G(%ARG("VIEW"))' />" name="ord" id="idord"
      />
      <frame noresize="noresize"
       src ="<m:out expr='$$SRCFN^W4ORDVW' />"
       name="fn" id="idfn" />
      />
    </frameset>
  </m:if>

  <m:if expr='$$^%W1DIR="LTR"' >
    <frameset cols = "24% ,76%" framespacing="0" >

      <frame noresize="noresize"
        src ="<m:out expr='$$SRCFN^W4ORDVW' />"
        name="fn" id="idfn" />

      <frame noresize="noresize" scrolling="no"
       src ="w4ordvwbda.jsp?JB=<m:out expr='$G(JB)' />&ORD=<m:out expr='$G(%ARG("ORD"))' />&COMPRADD=<m:out expr='$G(%ARG("COMPRADD"))' />&COMPRDEL=<m:out expr='$G(%ARG("COMPRDEL"))' />&VIEW=<m:out expr='$G(%ARG("VIEW"))' />"
       name="ord" id="idord" />
    </frameset>
  </m:if>

  <frame noresize="noresize" scrolling="no" src ="w4ordvwbt.jsp?JB=<m:out expr='$G(JB)' />&ORD=<m:out expr='$G(%ARG("ORD"))' />" name="bot" id="idbot" />

 </frameset>
</m:session>
</html>







































































