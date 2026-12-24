<html>
<meta http-equiv="pragma" content="no-cache" />
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Show bon 2 Kitchen</title>
<!-- ---------------- w4bon.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W4BON")' />
  <script>
   var wd=screen.availWidth
   var hg=screen.availHeight
   var prm="w4bonhd.OnLoad;"+wd+";"+hg
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("WDSCR",PRM) W JB' varName='PRM' varValue='prm' />
   var hrf=self.location.href
   hrf=hrf.split("?")[0]
   hrf=hrf+"?JB="+a+"&FIRST=1&SHORT=1"
   //alert("hrf="+hrf)
   self.location.replace(hrf)
  </script>
</m:if>

<m:exec expr='D INIT^W4BON' />

<m:if expr='+$$KVZRKZ^W4BONNEW'>
 <frameset rows = "<m:out expr='$$^W4KF($S($G(%ARG("SHORT")):40,1:97))'/>px,*,<m:out expr='$$^W4KF(60)' />px" frameborder="0">
</m:if>

<m:if expr='+$$KVZRKZ^W4BONNEW=0'>
 <frameset rows = "<m:out expr='$$^W4KF($S($G(%ARG("SHORT")):40,1:102))' />px,88%" frameborder="0">
</m:if>

  <frame scrolling="no" src ="w4bonhd.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SHORT=<m:out expr='$G(%ARG("SHORT"))' />&MENU=<m:out expr='$G(%ARG("MENU"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />"  name="hd" id="idhd" />
  <frame scrolling="no"
   <m:if expr='+$G(%ARG("MENU"))=0'>
    src ="w4bonvw.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=<m:out expr='+$G(%ARG("FIRST"))' />" name="vw" id="idvw" />
   </m:if>

   <m:if expr='+$G(%ARG("MENU"))'>
    src ="w4grit.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=<m:out expr='+$G(%ARG("FIRST"))' />&MENU=1" name="vw" id="idvw" />
   </m:if>

  <frame scrolling="no" src ="w4bonbt.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&MENU=<m:out expr='$G(%ARG("MENU"))' />"  name="bt" id="idbt" />
 </frameset>

</m:session>
</html>





