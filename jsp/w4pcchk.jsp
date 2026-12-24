<html>
<!-- -------------------- w4pcchk.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^W3CSS,^W4CSS'  />

<script>
<%@ include file="w1prcg.jsp" %>

function Reload(nom)
{
  //alert("Reload.nom="+nom)
  var to="w4pcchk.jsp?JB="+GetJB()+"&NOM="+nom
  self.location.replace(to)
}

function Back()
{
 //alert("w4pcchk.BACK")
 BackHref("HRFSPPY")
}

function OnLoad()
{
  <m:if expr='$G(%ARG("PRM"))="<PUSTO>"'>
   Back()
   return
  </m:if>

  self.print()

  var nom="<m:out expr='$G(%ARG("NOM"))' />"
  var prm="w4pcchk.OnLoad;"+nom
  //alert("w4pcchk.OnLoad.prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$NEXTCHK^W4PCCHK(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  
  //alert("w4pcchk.OnLoad.a="+a)
  if ( a=="" || a== "<PUSTO>" )
  {
   setTimeout("Back()",PRINTDELAY)
   return
  }

  setTimeout("Reload('"+nom+"')",PRINTDELAY)
  return
}
</script>
</head>
<body onLoad="OnLoad()" >

 <m:exec expr='D ^W4PCCHK' />

</body>
</m:session>
</html>


















































































































































































