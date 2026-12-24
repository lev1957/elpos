<html>
<head>
<!-- ---------------- W4PRTSNDIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />
<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>

function Change(par,mrk)
{
 var Id="p"+par+"m"+mrk
 var el=GetId("tr"+par)
 if ( el !== undefined && el !== null )
 {
  el.style.backgroundColor = "lightyellow"
 }

 var vl=GetVl(Id)
 //alert("vl="+vl)
 var prm="w4prtsndidk;"+par+";"+mrk+";"+vl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHANGE^W4PRTSND(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a== '0' ) { MsgA("ERROR"); return }
 setCookie("prtsnd"+GetJB(),1,1)
}


</script>
</head>

<body>
<m:exec expr='D ^W4PRTSND' />

</m:session>
</body>
</html>




