<html>
<!-- -------------------- w4hbmasvvtk.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<style>
 <m:exec expr='D PUT^%W1PRM("SIMUL",1) D ^W3CSM' />
</style>

<script>
<%@ include file="w1procg.jsp" %>

function Submit()
{
    var prm="w4hbmasvvtk.Submit;"+GetVl("token")+"<>"+GetVl("refresh")
    //alert("w4hbmasvvtk.Sbm;prm="+prm)
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4HBMSVT(PRM)' varName='PRM' varValue='prm' />
    //alert("w4hbmasvvtk.Sbm;a="+a)

    parent.ifrHide("MUST")

}

function Back()
{
 parent.ifrHide("MUST")
}

function OnLoad()
{
  GetId("token").focus()
}

</script>

</head>

<body onLoad="OnLoad()">

 <m:exec expr='D ^W4HBMSVT' />

</body>
</m:session>
</html>


















































































































































































