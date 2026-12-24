<!-- --------------------- W4MENUBODY ------------------ -->
 <m:if expr='+$$HZMSKONL^W4MENU=0'>
    <frameset cols = "40%,60%"  frameborder="0" framespacing="0" >
 </m:if>
 <m:if expr='$$HZMSKONL^W4MENU'>
    <frameset cols = "60%,40%"  frameborder="0" framespacing="0" >
 </m:if>

      <frame noresize="noresize" src ="w4hzord.jsp?JB=<m:out expr='+$G(JB)' />&SCRY=<m:out expr='$G(%ARG("SCRY"))' />" name="ord" id="idord"/>
      <%@ include file="w4bodytfr.jsp" %>
    </frameset>




