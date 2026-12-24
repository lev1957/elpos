<html>
<!-- --------------------- W4PARTBILL ------------------ -->
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />

 <frameset cols = "70%, 30%" frameborder="0" framespacing="0" >
   <frame noresize="noresize" src ="w4hzord.jsp?JB=<m:out expr='+$G(JB)' />&PART=1' />" name="ord" id="idord"/>
   <frame noresize="noresize" src ="w4partfn.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1" name="fn" id="idfn"/>
 </frameset>

 </frameset>
</m:session>
</html>







































































