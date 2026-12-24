<html>
<!-- ----------- w4tlmlst.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function ClickMtn(tl)
{
 var el=parent.parent.fn.GetId("rkvid")
 if ( el == null || el == undefined ) return 
 el.value=tl 
 Close() 
 var prm="w4tlmlst.ClickMtn;"+tl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUTDFLT^W4TMPPAY(11,"SUM",$$SUM^W4TLMTN(PRM)) W 1' varName='PRM' varValue='prm' />
}

function Close()
{
 parent.ifrHide('MUST') 
}

function OnLoad()
{
}
</script>

</head>

<body onLoad='OnLoad()'>
<m:exec expr='D ^W4TLMLST' />

</m:session>
</body>
</html>






