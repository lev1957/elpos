<html>
<head>
<!-- ---------------- W4THUMIDK --------------- -->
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

function Click(sug,ind,par)
{
 var Id=sug+par
 var vl=GetVl(Id)
 //alert("Id="+Id+"  vl="+vl)
 var prm="w4thumidk;"+par+";"+vl+";"+ind
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHANGE^W4THUM(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a== '0' ) { MsgA("ERROR"); return }
 setCookie("thum"+GetJB(),'1',1)
}


</script>
</head>

<body>
<m:exec expr='D ^W4THUM' />

</m:session>
</body>
</html>




