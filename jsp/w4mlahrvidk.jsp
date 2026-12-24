<html>
<head>
<!-- ---------------- w4mlahrvidk --------------- -->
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

function SetAhRv(Id)
{
 var kv=ParseTxt(Id,"ahrv",2)
 var vl=GetVl(Id)
 var prm="w4mlahrv.SetAhRv;"+kv+";"+vl
 //alert("prm="+prm)
 setCookie("CHNAH"+GetJB(),"1",1)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETAHRV^W4MLAHRV(PRM)' varName='PRM' varValue='prm' />
}

function ShowPage()
{
 self.location.replace(self.location.href)
}
</script>
</head>

<body >
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<m:exec expr='D ^W4MLAHRV' />
</m:session>
</body>
</html>




