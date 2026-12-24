
<html>
<!-- --------------- W4DLVRCV.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Order receive</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG" />

<m:exec expr='D ^W3CSS D CLR^W4KORD D PUT^%W1PRM("NMB","") K:$G(%ARG("FIRST")) ^[$$^W3MAIN]TMPORDB(JB) D:+$G(%ARG("FIRST"))=0 REST^W4TMPORD' />


 <frameset rows = "47%,53%" frameborder="1">

  <frame src ="w3orddet.jsp?JB=<m:out expr='+$G(JB)' />&W4LKH=1&FIRST=<m:out expr='$G(%ARG("FIRST"))' />&LKH=<m:out expr='$$GET^%W1PRM("NMB")' />" name="det" id="iddet" />

  <m:if expr='+$$DLVWEB^W4DLVCSR=0' >
  <frame src =DlvOrdSite()+"&VW=1&MKBL=<m:out expr='$$GET^%W1PRM("MLZR")' />&ORDKIND=NOSENDED" name="ord" id="idord" />
  </m:if>

  <m:if expr='$$DLVWEB^W4DLVCSR' >
  <frame src ="w3rcvord.jsp?JB=<m:out expr='+$G(JB)' />&PC=4&MEDAT=<m:out expr='+$H'/>&ADDAT=<m:out expr='+$H+60' />&REST=<m:out expr='$$GET^%W1PRM("MSD")' />&LKH=&SUGT=ALL&ORDER=&LKHR=&IR=ALL&MKR=99" />
  </m:if>

 </frameset>

</m:session>
</html>


































