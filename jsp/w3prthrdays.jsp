<html>
<!-- ----------------------- W3PRTHRDAYS.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 

<m:if expr='$G(%ARG("MSD"))' >
 <m:exec expr='D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
</m:if>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 parent.ifrHide("MUST")
}

function Submit()
{
  var prm=""
  for ( i=1 ; i<8 ; i++ )
  {
   prm=prm+GetVl("menu"+i)+"~"
  }
  //alert("prm="+prm)
  var a=<m:serverExec expr='W $$SAVE^W3PRTHRD(PRM)' varName='PRM' varValue='prm' /> 
  //alert("a="+a)

  MsgA("SAVED")
  Back()
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()" >
<m:exec expr='D ^W3PRTHRD' />
</m:session>
</body>
</html>




