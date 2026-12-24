<html>
<head>
<!-- ---------------- W4KVZSNDIDK --------------- -->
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

function Change(kvz,mrk)
{
 var Id="g"+kvz+"m"+mrk
 var el=GetId("tr"+kvz)
 if ( el !== undefined && el !== null )
 {
  el.style.backgroundColor = "lightyellow"
 }

 var vl=GetVl(Id)
 //alert("vl="+vl)
 var prm="w4kvzsndidk;"+kvz+";"+mrk+";"+vl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHANGE^W4KVZSND(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a== '0' ) { MsgA("ERROR"); return }
 setCookie("kvzsnd"+GetJB(),1,1)
}


</script>
</head>

<body>
<m:exec expr='D ^W4KVZSND' />

</m:session>
</body>
</html>




