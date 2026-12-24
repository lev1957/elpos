<html>
<!-- -------------------- w4mmtime.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function Submit(ord)
{
  var hra=GetVl("hra")
  var prm="w4mmtime.Submit;<m:out expr='$G(%ARG("KIND"))' />~"+ord+"~"+GetVl("TOSHAAhrid")+":"+GetVl("TOSHAAmnid")+"~"+hra
  //alert("prm="+prm) 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4MMTIME(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a) 
  var el=GetId("<m:out expr='$G(%ARG("ID"))' />",parent)
  //alert("w4mmtime.Submit.a="+a+"  el="+el) 
  if ( el !== null && el !== undefined ) el.innerHTML=a
  Close()
}

function Clear(ord)
{
  var Id="<m:out expr='$G(%ARG("ID"))' />"
  var prm="w4mmtime.Clear;<m:out expr='$G(%ARG("KIND"))' />~"+ord+"~"+Id
  //alert("prm="+prm) 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$KILL^W4MMTIME(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  var el=GetId(Id,parent)
  //alert("a="+a+"  el="+el)
  if ( el !== null && el !== undefined ) el.innerHTML=a
  Close()
}

function Close()
{
 parent.ifrHide("MUST")
}

</script>

</head>

<body>

 <m:exec expr='D ^W4MMTIME($G(%ARG("ORD")))' />

</body>
</m:session>
</html>


















































































































































































