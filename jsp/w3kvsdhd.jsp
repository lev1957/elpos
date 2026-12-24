<html>
<!-- ----------------------- W3KVSDHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3KVSDHD" D ^%W1ARG,^W3CSS K ^[$$^W3MAIN]TMPLAST(+$G(JB))' /> 

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Select(ID)
{
 var el=document.getElementById(ID);
 el.select();
}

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
 var prm="S"
 var a=<m:serverExec expr='S SEFROM="W3KVSDHD" D SAVEND^W3KVSDK(PRM) W 1' varName='PRM' varValue='prm' /> 
 parent.kvz.location.replace("w3kvsdk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />")
 MsgA("DONE")
 chn=0;
}

function OnLoad()
{
}
</script>
</head>
<body onLoad="OnLoad()" >
<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="text-align:center;background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
<m:if expr='($$^W4TABLET=2)=0'>
 <td width="20%">&nbsp;</td>
</m:if>

<td style="font-size:<m:out expr='$$^W3FSZ(16)'/>;text-align:center" >
 <m:exec expr='S EEFROM="W3KVSDHD" W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("ITEMSGROUPORDERING")' />
</td>
<td width="20%">&nbsp;</td>
<td><img src="w3save.jpg" name="save" id="saveid" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="SaveAndBack()" /></td>

<m:if expr='$$^W4TABLET=2'>
 <td width="3%">&nbsp;</td>
</m:if>

<td><img src="w3close.jpg" name="back" id="backid" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




