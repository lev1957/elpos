<html>
<!-- -------------------- w1gled1.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W1DICT")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

function Change(i)
{
  var vl1=GetVl("ind"+i)
  var vl2=ClrVl("cont"+i)
  var prm="w1gled1.Change;"+i+"<>"+vl1+"<>"+vl2
  //alert("prm="+prm)
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHN^W1GLED1(PRM)' varName='PRM' varValue='prm' />
  //alert("w1gled1.Change.a="+a)
  if ( a !== "1" )
  {
    MsgA(a)
  }
}

function ChangeTd(i,j,dlm)
{
  var vl1=GetVl("ind"+i)
  var vl2=ClrVl("cont"+i+"_"+j)
  var prm="w1gled1.Change;"+i+"<>"+j+"<>"+dlm+"<>"+vl1+"<>"+vl2
  //alert("prm="+prm)
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHNTD^W1GLED1(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("w1gled1.Change.a="+a)
  if ( a !== "1" )
  {
    MsgA(a)
  }
}

function OnLoad()
{
  var scrollTop = sessionStorage.getItem('iframeScrollTop');
  //console.log("scrollTop="+scrollTop)
  if (scrollTop !== null ) {
    scrollTop=+scrollTop+100
    scrollTo(0, scrollTop);
  }
}

</script>
</head>

<body onLoad="OnLoad()">

 <m:exec expr='D ^W1GLED1' />

</body>
</m:session>
</html>


















































































































































































