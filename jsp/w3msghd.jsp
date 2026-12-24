<html>
<!-- ----------------------- W3MSGHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3MSGHD" D ^%W1ARG,^W3CSS K ^[$$^W3MAIN]TMPLAST(+$G(JB))' /> 

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 BackBO()
}

function AskSave(Show)
{
 var sv=confirm(Txt4Msg("SAVECHANGES"))
 if (sv) {Save(Show)}
}

function Save(Show)
{
 //--- 915
 SaveScrollY(parent.msg)
 var prm="w3msghd.Save"
 a=<m:serverExec expr='D SAVE^W3MSGIDK W 1' varName='PRM' varValue='prm' /> 
 MsgA("DONE")
 parent.msg.location.replace(parent.msg.location.href)
}

function OnLoad()
{
}
</script>
</head>
<!--
<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="OnLoad()" >
-->
<body onLoad="OnLoad()" >
<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
<th width="25%">&nbsp;</th>
<th width="50%" style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
 <m:exec expr='S EEFROM="W3MSGHD" W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("MESSAGESTABLE")' />
</th>
<th width="12%"></th>
<th><img src="w3save.jpg" name="save" id="saveid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("SAVE")' />" onClick="Save(true)" /></th>
<th><img src="w3close.jpg" name="back" id="backid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("BACK")' />" onClick="Back()" /></th>
</tr></table>
</m:session>
</body>
</html>




