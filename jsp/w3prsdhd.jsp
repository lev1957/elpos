<html>
<!-- ----------------------- W3PRSDHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS K ^[$$^W3MAIN]TMPLAST(+$G(JB))" /> 

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 BackBO()
}

var chn=0
function AddChn()
{ chn=chn+1; }


function AskSave(Z)
{
 if ( typeof Z == 'undefined' ) { Z= false }
 if (chn===0  && !Z ) return false
 chn=0
 var sv=confirm(Txt4Msg("SAVECHANGES"))
 if (sv) {Save(0)}
}
 
function Save(Ask)
{
 var prm="s"
 var a=<m:serverExec expr='D SAVEND^W3PRSDK(PRM) W 1' varName='PRM' varValue='prm' /> 
 var hrf=HrefWithoutFirst(parent.par,"&SWAP=1")
 hrf=hrf+"&FIRST=1"
 parent.par.location.replace(hrf)
 chn=0

 MsgA("SAVED")
}

function SaveAndBack()
{
 Save()
 Back()
}

function ShowKvp(VL)
{
  parent.par.location.replace("w3prsdk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&ADD=<m:out expr='$G(%ARG("ADD"))' />&CDKV="+VL+"&FIRST=1") 
}

function ShowPrt()
{
}

function OnLoad()
{
 ShowKvp('<m:out expr='$G(%ARG("CDKV"))' />')
}
</script>
</head>

<body onLoad="OnLoad()" >
<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
<td width="25%" >
  <b><m:out expr='$$^%W1DICT("GROUP")' /></b>&nbsp;
  <m:exec expr='N FIRSTGR,W4ABC S FIRSTGR="KVP",W4ABC("NOHIDE")="" D GROUP^W3KVPIDK K FIRSTGR' />
</td> 
<td style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT($$HD^W3PRSDK)' />
</td>
<td width="15%">&nbsp;</td>

<td><img src="w3save.jpg" style="cursor:pointer" name="save" id="saveid" alt="Save" onClick="Save()" /></td>

<m:if expr='$$^W4TABLET=2'>
 <td width="3%">&nbsp;</td>
</m:if>

<td><img src="w3close.jpg" style="cursor:pointer" name="back" id="backid" alt="Close" onClick="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




