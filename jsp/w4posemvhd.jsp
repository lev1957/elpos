<html>
<!-- ----------------------- w4posemvhd.jsp ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^W3CSS,^W4CSS'  />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3procbo.jsp" %>

var chn=0
function AddChn()
{ chn=chn+1; }

function Back()
{
 BackBO()
}

function AskSave()
{
 if (chn===0) return;
 var sv=confirm(Txt4Msg("SAVECHANGES"))
 if (sv) {Save()}
}
 
function Save()
{
 parent.bd.Submit()
}

function OnLoad()
{
}
</script>
</head>

<body onLoad="OnLoad()" >
 <m:exec expr='D ^%W1HD("POSEMVTABLE","",1)' />
</body>
</m:session>
</html>




