<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<html>
<!-- --------------- W3MSD.JSP ----------- -->

<title>Restaurants list</title>

<m:exec expr='D IN^W3MSD' />

<script>
 var wd=screen.availWidth;
 var hg=screen.availHeight;
 self.moveTo(0,0)
 self.resizeTo(wd,hg)
</script>

  <m:if expr='$$^%L1ZOS(10,$$WEBL^W3MAIN_"w3msdlg"_$G(%ARG("MSDR"))_".jsp")>-1&(+$G(%ARG("BO"))=0)&(+$$MM^W4PRM=0)' >
   <frameset rows = "60px,70px,72%" frameborder="0">
   <frame scrolling="no" src ="w3msdlg<m:out expr='+$G(%ARG("MSDR"))' />.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&PR800=<m:out expr='+$G(%ARG("PR800"))' />" name="lg" id="idlg" />
  </m:if>

  <m:if expr='$$^%L1ZOS(10,$$WEBL^W3MAIN_"w3msdlg"_$G(%ARG("MSDR"))_".jsp")<0!$G(%ARG("BO"))!$$MM^W4PRM' >
   <frameset rows = "70px,85%" frameborder="0">
  </m:if>

  <frame scrolling="no" marginheight="0px" src ="w3msdhd.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&PR800=<m:out expr='+$G(%ARG("PR800"))' />" name="hd" id="idhd" />

  <frame src ="w3msdtbl.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SHOW=0"  name="tbl" id="idtbl" />

 </frameset>

</m:session>
</html>


































