
<html>
<!--  ----------- w4prmpics.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">


<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

function OnClickBgColor(IdPreview)
{
 HideButtons()
 var to="w4clrpck.jsp?JB="+GetJB()+"&KIND=BG&IDPREVIEW="+IdPreview
 //alert("to="+to)
 CallIfr(to,"ifrcolor","","",'250','250')
}

function ClickTableNumberColor(stat)
{
 HideButtons()
 var toid 
 if ( stat == '0' ) { toid="tablenumbercolorfree"; idfg="tablebgcolor" }
 else { toid="tablenumbercolorbusy"; idfg="tablebgcolorbusy" }
 var to="w4prmpics.jsp?JB="+GetJB()+"&IDEXAMPLE="+toid+"&KIND=BG&IDFG="+idfg
 CallIfr(to,"ifrcolor","","",'250','250')
}

function HideButtons()
{
 GetId("divbut").style.visibility="hidden"
}

function ClickBorderColor(stat)
{
 HideButtons()
 var toid 
 if ( stat == '0' ) toid="bordercolorfree"
 else toid="bordercolorbusy"
 var to="w4clrpck.jsp?JB="+GetJB()+"&IDEXAMPLE="+toid+"&KIND=BG"
 CallIfr(to,"ifrcolor","","",'250','250')
}

function CloseColor()
{
 ifrHide('MUST','ifrcolor')
 GetId("divbut").style.visibility="visible"
}


function Save()
{
 var prm="w4prmpics.Submit"
 prm=prm+";"+GetId("topordbgcolor").style.backgroundColor
 prm=prm+";"+GetId("botordbgcolor").style.backgroundColor
 prm=prm+";"+GetId("hdbgcolor").style.backgroundColor
 prm=prm+";"+GetId("hdfgcolor").style.backgroundColor
 prm=prm+";"+GetId("botbgcolor").style.backgroundColor
 prm=prm+";"+GetId("botfgcolor").style.backgroundColor
 prm=prm+";"+GetId("picbgcolor").style.backgroundColor
 prm=prm+";"+GetVl("dopsz")
 prm=prm+";"+GetVl("colpic")
 prm=prm+";"+GetVl("wdord")
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUBMIT^W4PRMPIC(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a) 
 a=Trim(a)
 return a
}

function Submit()
{
 a=Save()
 if ( a !=='1') { MsgEr(a); return }
Back()
}

function Back()
{
 BackHref("HRFB")
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()">
 <%@ include file="w1toltip.jsp" %>

 <m:exec expr='D ^W4PRMPIC' /> 

 <iframe name="cwindow" id="ifrcolor" class="ifr"></iframe>
</body>

</m:session>
</html>











































































