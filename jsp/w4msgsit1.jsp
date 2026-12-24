<html>
<!-- -------------------- w4msgsit1.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>

function Submit()
{
  var prm="<m:out expr='+$G(%ARG("IND"))' />~"+ClrVl("msg")+"~"+GetVl("medat:D")+"~"+GetVl("addat:D")+"~"+GetVl("meshaa:T")+"~"+GetVl("adshaa:T")
  prm=prm+"w4msgit1.Submit;"+prm
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4MSGSIT(PRM)' varName='PRM' varValue='prm' />
  if ( a !== '1' )
  {
    MsgA(a)
    return
  }

  Back()
} 

function Back()
{
 var ind='<m:out expr='+$G(%ARG("IND"))' />'
 var hrf=parent.location.href
 hrf=HrefWithoutPrmS(hrf,"&IND")
 hrf=hrf+"&IND="+ind
 parent.location.replace(hrf)
}


function OnLoad()
{
}

</script>
</head>

<body bgcolor="#fafad2" onLoad="OnLoad()" style="<m:out expr='$$FONTFM^W3CSS' />;padding-right:10px" >

 <m:exec expr='D M1^W4MSGSIT' />

</body>
</m:session>
</html>


















































































































































































